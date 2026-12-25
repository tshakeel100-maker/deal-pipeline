import { useCallback, useEffect, useState, type FormEvent } from 'react'
import { createRoot } from 'react-dom/client'
import { createClient } from '@supabase/supabase-js'
import { attention, byStage, flags, isOpen, label, MOVES, STAGES, type Deal, type Stage } from './rules'
import './style.css'

const db = createClient(import.meta.env.VITE_SUPABASE_URL, import.meta.env.VITE_SUPABASE_ANON_KEY)
const usd = (n: number) => '$' + Number(n).toLocaleString('en-US')
const form = (e: FormEvent<HTMLFormElement>) => { e.preventDefault(); return Object.fromEntries(new FormData(e.currentTarget)) as Record<string, string> }
type Act = { id: number; body: string; created_at: string }

function App() {
  const [user, setUser] = useState<{ id: string; role: string; name: string }>()
  const [deals, setDeals] = useState<Deal[]>()
  const [view, setView] = useState('Today')
  const [openId, setOpen] = useState('')
  const [q, setQ] = useState('')
  const [msg, setMsg] = useState('')
  const load = useCallback(async () => {
    const { data, error } = await db.from('deals').select('*')
    if (error) setMsg(error.message); else setDeals(data as Deal[])
  }, [])
  useEffect(() => {
    const { data } = db.auth.onAuthStateChange((_, s) => {
      if (!s) { setUser(undefined); setDeals(undefined); return }
      setTimeout(async () => {
        const { data: p, error } = await db.from('profiles').select('*').eq('id', s.user.id).single()
        if (error) return setMsg(error.message)
        setUser(p); setView(p.role === 'manager' ? 'Overview' : 'Today'); load()
      })
    })
    return () => data.subscription.unsubscribe()
  }, [load])

  if (!user) return <form className="box login" onSubmit={async e => {
    const f = form(e); const { error } = await db.auth.signInWithPassword({ email: f.email, password: f.password })
    setMsg(error?.message ?? '') }}>
    <h1>Deal Pipeline</h1>
    <input name="email" type="email" placeholder="Email" required /><input name="password" type="password" placeholder="Password" required />
    <button>Sign in</button><p role="status">{msg}</p></form>
  if (!deals) return <p className="box">{msg || 'Loading deals…'}</p>

  const mine = user.role === 'agent'
  const shown = deals.filter(d => (d.address + d.seller).toLowerCase().includes(q.toLowerCase()))
  const urgent = attention(shown)
  const row = (d: Deal) => <button key={d.id} className={'deal' + (flags(d).length ? ' hot' : '')} onClick={() => { setOpen(d.id); setMsg('') }}>
    <b>{d.address}</b><span>{d.seller}, {usd(d.value)}</span>
    {d.next_step && isOpen(d) && <span>{d.next_step} ({d.next_due})</span>}
    <em>{flags(d).map(f => f.text).join(', ')}</em></button>
  const current = deals.find(d => d.id === openId)

  return <>
    <nav>{(mine ? ['Today', 'Pipeline'] : ['Overview', 'Pipeline']).map(v =>
      <button key={v} aria-current={v === view} onClick={() => { setView(v); setOpen('') }}>{v}</button>)}
      <button onClick={() => db.auth.signOut()}>Sign out {user.name}</button></nav>
    <main>
      <p role="status">{msg}</p>
      {current ? <Detail key={current.id} d={current} canEdit={mine} msg={setMsg} reload={load} close={() => setOpen('')} /> : <>
        <input aria-label="Search" placeholder="Search address or seller" value={q} onChange={e => setQ(e.target.value)} />
        {view === 'Today' && <><h1>{urgent.length} deals need you</h1>{urgent.map(row)}{!urgent.length && <p>Nothing needs attention.</p>}</>}
        {view === 'Overview' && <>
          <h1>{usd(shown.filter(isOpen).reduce((s, d) => s + d.value, 0))} in open deals</h1>
          <table><thead><tr><th>Stage</th><th>Deals</th><th>Value</th><th>Need attention</th></tr></thead>
            <tbody>{byStage(shown).map(s => <tr key={s.stage}><td>{label(s.stage)}</td><td>{s.count}</td><td>{usd(s.value)}</td><td>{s.stuck}</td></tr>)}</tbody></table>
          <h2>Where deals are stuck</h2>{urgent.map(row)}</>}
        {view === 'Pipeline' && <>
          {mine && <details><summary>Add a deal</summary><form onSubmit={async e => {
            const el = e.currentTarget, f = form(e)
            const { error } = await db.from('deals').insert({ ...f, value: Number(f.value) })
            setMsg(error?.message ?? 'Deal added'); if (!error) { el.reset(); load() } }}>
            <input name="address" placeholder="Address" required /><input name="seller" placeholder="Seller" required />
            <input name="phone" placeholder="Phone" /><input name="value" type="number" min="0" placeholder="Value" required />
            <button>Add deal</button></form></details>}
          <div className="board">{STAGES.map(s => <section key={s}><h2>{label(s)} ({shown.filter(d => d.stage === s).length})</h2>
            {shown.filter(d => d.stage === s).map(row)}</section>)}</div></>}
      </>}
    </main></>
}

function Detail({ d, canEdit, msg, reload, close }: { d: Deal; canEdit: boolean; msg: (m: string) => void; reload: () => void; close: () => void }) {
  const [acts, setActs] = useState<Act[]>([])
  const history = useCallback(async () => {
    const { data, error } = await db.from('activities').select('*').eq('deal_id', d.id).order('id', { ascending: false })
    if (error) msg(error.message); else setActs(data)
  }, [d.id, msg])
  useEffect(() => { history() }, [history])
  const done = (error: { message: string } | null) => { msg(error?.message ?? 'Saved'); if (!error) { reload(); history() } return !error }
  const update = async (v: object) => done((await db.from('deals').update(v).eq('id', d.id).select().single()).error)
  return <div className="box">
    <button onClick={close}>Back</button>
    <h1>{d.address}</h1><p>{d.seller} <a href={'tel:' + d.phone}>{d.phone}</a>, {usd(d.value)}, {label(d.stage)}</p>
    <p><em>{flags(d).map(f => f.text).join(', ')}</em></p>
    {canEdit && <>
      {MOVES[d.stage].map(s => <button key={s} onClick={() => confirm(`Move to ${label(s)}?`) && update({ stage: s as Stage })}>Move to {label(s)}</button>)}
      <form onSubmit={e => { const f = form(e); update({ next_step: f.next_step, next_due: f.next_due, closing_date: f.closing_date || null }) }}>
        <label>Next step<input name="next_step" defaultValue={d.next_step ?? ''} required /></label>
        <label>Due<input name="next_due" type="date" defaultValue={d.next_due ?? ''} required /></label>
        <label>Closing date<input name="closing_date" type="date" defaultValue={d.closing_date ?? ''} /></label>
        <button>Save next step</button></form>
      <form onSubmit={async e => { const el = e.currentTarget, f = form(e)
        if (done((await db.from('activities').insert({ deal_id: d.id, body: f.body })).error)) el.reset() }}>
        <label>Note<textarea name="body" required /></label><button>Add note</button></form></>}
    <h2>History</h2>{acts.map(a => <p key={a.id}><small>{new Date(a.created_at).toLocaleString()}</small><br />{a.body}</p>)}
  </div>
}
createRoot(document.getElementById('root')!).render(<App />)
