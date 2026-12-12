# PRD: "Kantong Hijau", a green savings pocket for a digital bank

| | |
|---|---|
| Author | Chusen Kamaludin |
| Product | Savings pockets in a mobile-first Indonesian digital bank (hypothetical, for a portfolio case study) |
| Status | Concept PRD, written as a product exercise |
| Last updated | 12 Dec 2026 |

> This is a self-initiated case study, not work for any bank. Market facts are cited; everything about user behaviour is a hypothesis to validate.

## 1. Summary

Young Indonesians are already buying government green retail sukuk, and banks now have an official taxonomy that says what "green" means. But saving *toward* a green investment is clumsy: offering windows are short, minimums feel large to a first-time saver, and people do not see what their money funds.

**Kantong Hijau** is a savings pocket that (1) collects small round-ups and scheduled top-ups, (2) reminds and helps the user buy the next green retail sukuk when its offering window opens, and (3) shows in plain language what the money is used for.

## 2. Why now: evidence

| Signal | Source |
|---|---|
| Financial inclusion 80.5% vs literacy 66.5% (sustainability method). For ages 18-25: inclusion 90.0%, literacy 73.2%. Many young people have accounts but less understanding of products. | OJK & BPS, SNLIK 2025 (2 May 2025) |
| The ST014 retail sukuk (with a green tranche, ST014T4) sold Rp23.35 trillion to 84,175 investors; 53% of investors were millennials, and 19,871 were new to retail government bonds. | Bareksa, 22 Apr 2025 |
| OJK launched the Indonesian Taxonomy for Sustainable Finance (TKBI) in February 2024 and version 2 in February 2025, giving banks a reference for what counts as green or transition. | OJK |
| Indonesia's JETP plan needs a large build-out of renewables by 2030 (renewables at 18% of power in 2024 vs a 44% target). | My analysis in [`indonesia-energy-transition-analysis`](../indonesia-energy-transition-analysis) |

## 3. Problem

**User problem (hypothesis).** "I want my savings to do something good and grow a bit more than a normal savings account, but I miss the sukuk offering dates, I am not sure I have enough, and I don't really know what 'green' means."

**Business problem.** Digital banks compete on pockets and interest rates that are easy to copy. A green-savings feature can (a) grow low-cost deposits, (b) bring users into the bank's investment / SBN distribution flow, and (c) feed the bank's sustainable finance reporting.

## 4. Target users

| Persona | Description | Job to be done |
|---|---|---|
| **Rina, 24, first job in Jakarta** | Salary account in the app, saves irregularly, follows climate content on social media | "Help me save small amounts automatically for something I believe in." |
| **Dimas, 29, already invests in mutual funds** | Bought a retail sukuk before, wants diversification | "Remind me in time and make buying the green one one tap." |

Out of scope: high-net-worth clients, corporate green loans.

## 5. Solution

### 5.1 Core flow
1. **Create pocket:** pick a goal (default "Next green sukuk", with the minimum purchase as the target) and a funding rule: round-up per card transaction (Rp1,000 / Rp5,000 / Rp10,000) and/or a weekly auto-transfer.
2. **Grow:** the pocket earns the normal savings rate. A progress ring shows "Rp640,000 of Rp1,000,000".
3. **Offering window opens:** push notification + in-app card. If the pocket has reached the minimum, the user can order the green tranche in two taps through the bank's SBN distribution flow (same KYC, same account).
4. **See impact:** a "What your money funds" card that quotes the government's published use of proceeds for that series (for example renewable energy, sustainable transport, waste management), not made-up personal carbon numbers.

### 5.2 Requirements

| ID | Requirement | Priority |
|---|---|---|
| R1 | Create, rename and close a Kantong Hijau pocket; money can be withdrawn anytime | P0 |
| R2 | Round-up rules on debit card and QRIS payments; weekly auto-transfer | P0 |
| R3 | Calendar of upcoming green retail sukuk windows, maintained by the investment team | P0 |
| R4 | Notification at window open and 2 days before close, only for users with the pocket | P0 |
| R5 | Order flow pre-filled from the pocket, using the existing SBN distribution partnership | P1 |
| R6 | "What your money funds" card using official allocation / impact reports, with source links | P1 |
| R7 | Share card ("I funded clean energy this year") without amounts | P2 |

### 5.3 Non-goals
- No personal carbon footprint scoring in v1 (data quality and greenwashing risk).
- No new investment product; the bank only distributes the existing government series.

## 6. Success metrics

| Type | Metric | Target (first 6 months, to validate) |
|---|---|---|
| North star | Monthly active Kantong Hijau pockets with at least one top-up | 50k |
| Adoption | Users who create a pocket ÷ users who see the entry point | 8% |
| Deposits | Average pocket balance after 90 days | Rp750k |
| Conversion | Pockets at minimum that place a sukuk order during a window | 25% |
| New-to-investing | Share of orders from users with no prior SBN purchase | 40% |
| Guardrail | Complaints mentioning "greenwashing" or misleading claims | ~0; every claim links to a source |
| Guardrail | Main savings balance of pocket users vs matched non-users | no drop (money should be new, not moved) |

## 7. Experiment plan
- **A/B test the entry point:** a card on the home screen vs inside the Pockets tab. Primary metric: pocket creation within 14 days; guardrail: home-screen engagement with other products.
- **Round-up default test:** Rp1,000 vs Rp5,000 default. Primary metric: balance at day 60; guardrail: round-up turned off within 30 days.

## 8. Risks

| Risk | Mitigation |
|---|---|
| Greenwashing: claims the bank cannot back | Only quote official use-of-proceeds and impact reports; legal / compliance review of all copy |
| Regulation on SBN distribution and marketing | Run order flow only through the existing licensed distribution channel; compliance sign-off |
| Low interest from users who don't care about climate | Position as "save automatically, invest safely"; green is the reason to start, not the only benefit |
| Window timing: few green series per year | Pocket keeps growing between windows; offer the general retail sukuk if no green series is open |
| Sharia sensitivity | Sukuk is sharia-compliant; pocket wording reviewed for sharia and conventional variants |

## 9. Launch plan
1. **Discovery (4 weeks):** 10-12 interviews with users aged 20-30; survey of 300 existing customers on interest and minimum amounts.
2. **MVP (8 weeks):** R1-R4 to 5% of users before the next green series window.
3. **Scale:** R5-R6, then decide on R7 from the data.

## 10. Open questions
- What is the minimum purchase for the next green series, and does the bank's SBN partnership already support pre-filled orders?
- Can pocket balances count toward the bank's sustainable finance reporting, or only the sukuk distributed?

## Sources
- OJK & BPS, [SNLIK 2025 press release](https://ojk.go.id/id/berita-dan-kegiatan/siaran-pers/Pages/OJK-dan-BPS-Umumkan-Hasil-Survei-Nasional-Literasi-dan-Inklusi-Keuangan-SNLIK-Tahun-2025.aspx)
- Bareksa, [ST014 sales and investors](https://www.bareksa.com/berita/sbn/2025-04-22/st014-catat-penjualan-rp2335-triliun-jaring-84-ribu-investor-siap-siap-beli-sr022)
- OJK, [TKBI launch](https://keuanganberkelanjutan.ojk.go.id/keuanganberkelanjutan/en/newsmedia/detailpressconference/3373/indonesian-taxonomy-for-sustainable-finance) and [TKBI version 2](https://ojk.go.id/id/berita-dan-kegiatan/siaran-pers/Pages/Taksonomi-untuk-Keuangan-Berkelanjutan-Indonesia-TKBI-Versi-2.aspx)
