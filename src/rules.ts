export const STAGES = ['lead','evaluating','offer_made','negotiation','under_contract','closed','lost'] as const
export type Stage = typeof STAGES[number]
export type Deal = { id: string; address: string; seller: string; phone: string; value: number; stage: Stage
  next_step: string | null; next_due: string | null; closing_date: string | null; last_activity_at: string }
export const label = (s: string) => (s[0].toUpperCase() + s.slice(1)).replace('_', ' ')
// Days of silence before a deal is stale: live negotiations cool fastest.
export const STALE_DAYS: Partial<Record<Stage, number>> = { lead: 3, evaluating: 5, offer_made: 4, negotiation: 3, under_contract: 7 }
// Keep in sync with check_deal() in supabase/schema.sql
export const MOVES: Record<Stage, Stage[]> = {
  lead: ['evaluating','lost'], evaluating: ['offer_made','lead','lost'],
  offer_made: ['negotiation','under_contract','evaluating','lost'], negotiation: ['under_contract','offer_made','lost'],
  under_contract: ['closed','negotiation','lost'], closed: [], lost: ['lead'] }
export const isOpen = (d: Deal) => d.stage !== 'closed' && d.stage !== 'lost'
export const today = (now = new Date()) => now.toLocaleDateString('en-CA')
const dayDiff = (from: string, to: string) => Math.round((Date.parse(to) - Date.parse(from)) / 864e5)
export function flags(d: Deal, now = new Date()) {
  const out: { text: string; rank: number }[] = []
  if (!isOpen(d)) return out
  const t = today(now)
  if (!d.next_step || !d.next_due) out.push({ text: 'No next step', rank: 3 })
  else if (d.next_due < t) out.push({ text: `Overdue ${dayDiff(d.next_due, t)}d`, rank: 5 })
  else if (d.next_due === t) out.push({ text: 'Due today', rank: 4 })
  if (d.closing_date) { const n = dayDiff(t, d.closing_date)
    if (n < 0) out.push({ text: 'Closing date passed', rank: 6 })
    else if (n <= 7) out.push({ text: `Closes in ${n}d`, rank: 4 }) }
  const quiet = dayDiff(today(new Date(d.last_activity_at)), t)
  if (quiet >= STALE_DAYS[d.stage]!) out.push({ text: `Quiet ${quiet}d`, rank: 2 })
  return out.sort((a, b) => b.rank - a.rank)
}
export const attention = (deals: Deal[], now = new Date()) => deals.filter(d => flags(d, now).length)
  .sort((a, b) => flags(b, now)[0].rank - flags(a, now)[0].rank || b.value - a.value)
export const byStage = (deals: Deal[], now = new Date()) => STAGES.map(stage => {
  const list = deals.filter(d => d.stage === stage)
  return { stage, count: list.length, value: list.reduce((s, d) => s + d.value, 0), stuck: attention(list, now).length } })
