import { expect, test } from 'vitest'
import { attention, byStage, flags, MOVES, type Deal } from './rules'
const now = new Date(2026, 11, 23, 12)
const d = (o: Partial<Deal> = {}): Deal => ({ id: '1', address: 'a', seller: 's', phone: '', value: 100, stage: 'negotiation',
  next_step: 'Call', next_due: '2026-12-30', closing_date: null, last_activity_at: now.toISOString(), ...o })
const text = (o: Partial<Deal>) => flags(d(o), now).map(f => f.text)
test('healthy deal has no flags', () => expect(text({})).toEqual([]))
test('dates', () => {
  expect(text({ next_due: '2026-12-20' })).toEqual(['Overdue 3d'])
  expect(text({ next_due: '2026-12-23' })).toEqual(['Due today'])
  expect(text({ closing_date: '2026-12-24' })).toEqual(['Closes in 1d'])
  expect(text({ next_step: null })).toEqual(['No next step'])
})
test('staleness depends on stage', () => {
  const last_activity_at = new Date(2026, 11, 19, 12).toISOString()
  expect(text({ last_activity_at })).toEqual(['Quiet 4d'])
  expect(text({ last_activity_at, stage: 'under_contract' })).toEqual([])
})
test('finished deals are never flagged', () => expect(text({ stage: 'closed', next_step: null })).toEqual([]))
test('transitions', () => { expect(MOVES.lead).not.toContain('closed'); expect(MOVES.closed).toEqual([]) })
test('order and totals', () => {
  const list = [d({ id: 'q', next_step: null }), d({ id: 'late', next_due: '2026-12-01' })]
  expect(attention(list, now)[0].id).toBe('late')
  expect(byStage(list, now)[3]).toMatchObject({ count: 2, value: 200, stuck: 2 })
})
