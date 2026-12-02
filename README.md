# Press and Sip: Sales Analysis

Analysis of real point-of-sale (POS) bills from **Press and Sip Beverages**, a cold-pressed juice and cafe outlet in Ghaziabad, India. I intern there and helped build the POS billing system this data comes from.

![Dashboard](images/dashboard.png)

> **Privacy note:** customer names and phone numbers were removed. All rupee amounts are multiplied by a fixed confidential factor, so the real revenue is not disclosed. Trends, ratios and timing patterns are unchanged.

## Questions answered
1. How have sales moved month to month?
2. When during the day and week do customers buy?
3. What does a typical bill look like?
4. How do customers pay (cash vs UPI)?
5. How clean are billing operations (voided bills, online orders)?

## Dataset
`data/press_and_sip_bills.csv`, 631 rows, 29 May to 1 Dec 2026.

| Column | Meaning |
|---|---|
| bill_id | Anonymised bill number |
| datetime | Bill date and time |
| subtotal, discount, total | Amounts (scaled) |
| payment_mode | cash or upi |
| channel | counter or online |
| status | completed, void or rejected |
| entry_type | `daily_summary` (one entry per day, before 1 Aug) or `per_bill` (one entry per customer, from 1 Aug) |

**Data quality finding:** until 31 Jul the outlet recorded one summary entry per day at a fixed time. Per-customer billing began on 1 Aug. Monthly trends use all completed entries; time-of-day, bill-size and payment analysis use only per-bill data.

## Key findings
- **77% of bills come between 5 PM and 10 PM**, peaking at 7 PM.
- **July and August were the peak months.** Sales fell 35-40% in September and October, then picked up in November.
- **Saturday is the best day and Tuesday the weakest** (average sales per open day).
- **Median bill is about half the size of the top-quartile bill.** Small and medium bills make up about 63% of bills but only about 37% of sales.
- **Cash and UPI are split roughly 50/50.**
- **About 5.6% of bills are voided**, often re-billed for the same amount within minutes.
- **All 7 website orders were rejected**, so online ordering is not converting yet.

## Recommendations
1. Focus staff, fresh prep and promotions on 5-10 PM. Try an afternoon offer to lift quiet hours.
2. Plan stock and a subscription push for the April-August season; promote warm items or combos in winter.
3. Run a mid-week offer (e.g. a Tuesday combo) to even out the week.
4. Use combos or "second juice at a discount" to move customers into higher bill bands.
5. Add an "edit bill" option to the POS and train staff to cut voids.
6. Find out why online orders are rejected before spending on online marketing.

## Files
- `analysis.ipynb`: full Python analysis (pandas, matplotlib, seaborn)
- `sql/analysis_queries.sql`: the same analysis in SQL (aggregations, window functions, self-join)
- `images/dashboard.png`: one-page dashboard

## Tools
Python (pandas, NumPy, matplotlib, seaborn), SQL, Jupyter.
