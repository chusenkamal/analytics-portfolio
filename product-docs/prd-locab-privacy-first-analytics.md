# PRD: Privacy-first product analytics for Locab

| | |
|---|---|
| Author | Chusen Kamaludin |
| Product | Locab (iOS, live on the App Store since 23 Nov 2026) |
| Status | Draft for review |
| Last updated | 12 Dec 2026 |

## 1. Summary

Locab blocks distracting apps during a daily focus block; opening one early costs English vocabulary. It already counts urges resisted, words reviewed and unlocks **on the device** (`StatsHistory`), but the team sees none of it. We cannot tell whether the product keeps its two promises (people open blocked apps less, and they remember more words), and we cannot run the unlock-price experiment we planned.

This PRD adds **opt-in, aggregated, anonymous** measurement that never reveals which apps a person uses, plus the plumbing to assign A/B variants.

## 2. Problem

- **No outcome data.** App Store Connect shows downloads and crashes, not whether the focus block works. Product decisions (price table, credit rules, session size) are tuned by feel.
- **No way to experiment.** The price table in `Shared/UnlockPricing.swift` is a constant; there is no variant assignment or readout.
- **Privacy is the product's promise.** Onboarding says *"Locab cannot see what you do in other apps, and nothing leaves your phone."* Any analytics must keep the first half true, and must ask before changing the second half.

## 3. Goals and non-goals

**Goals**
1. Measure the two product outcomes weekly: resist rate and word recall.
2. Measure activation and retention (day 1, 7, 30).
3. Support one A/B test at a time, with assignment shared by the app and the three extensions.

**Non-goals**
- No per-event tracking of what a user taps, no session replay, no advertising identifiers, no third-party SDKs that profile users.
- Never send app names, app tokens, words typed, or anything from Screen Time beyond counts.
- No dashboards for individual users.

## 4. Users and stakeholders

| Who | Need |
|---|---|
| Locab user (TOEFL / IELTS learner in Indonesia) | Trusts that the app is not watching them; can say no without losing any feature |
| Product owner (me) | Weekly outcome numbers; a fair readout for experiments |
| App Review | Accurate App Privacy "nutrition label"; consent before collection |

## 5. Proposed solution

### 5.1 Consent
- A new, skippable onboarding page after "Notifications explained": *"Help improve Locab? Share anonymous daily totals (like how many words you reviewed). Never which apps you use."* Buttons: **Share totals** / **Not now**. Default is off.
- A toggle in Settings › Privacy, with a "See exactly what is sent" screen that shows the last payload in plain text.

### 5.2 What is sent: one daily summary, nothing else

Built from data the app already keeps. Sent once per day, at the first app launch after midnight, only if consent is on.

| Field | Source in code | Example |
|---|---|---|
| `install_cohort_week` | first launch date, rounded to ISO week | `2026-W48` |
| `day_index` | days since install | `6` |
| `variant` | experiment assignment (5.3) | `price_B` |
| `shield_views` | ShieldAction extension counter (new, see 5.4) | `9` |
| `urges_resisted` | `StatsHistory.resisted` | `6` |
| `unlocks` | `StatsHistory.unlocks` | `3` |
| `words_reviewed` | `StatsHistory.reviewed` | `24` |
| `recall_correct_mature` | correct answers on words with 2+ successful reviews (from `Scheduler`) | `11` |
| `recall_attempts_mature` | attempts on those words | `14` |
| `goal`, `level` | `UserProfile` (TOEFL / IELTS / Daily; Beginner / Intermediate / Advanced) | `IELTS`, `Intermediate` |
| `app_version` | bundle | `1.3` |

A random installation ID, regenerated if the user turns sharing off and on again, ties days together. No Apple ID, device ID or IP address is stored on the server.

### 5.3 Experiment assignment
- On first launch, the app draws a random number and stores the variant in the shared App Group (`SharedStore`), so `ShieldConfig` shows the same price the app charges.
- Assignment happens for everyone; only users who opted in are measured. The variant table is shipped in the app, so no remote config is needed for v1.

### 5.4 Small code changes
- `ShieldActionExtension`: add a `shieldViews` daily counter next to the existing "urge resisted" counter.
- `UnlockPricing`: accept a variant (`standard`, `firstUnlockPlus50`) instead of a single static table.
- New `AnalyticsReporter` in the app target: builds the payload from `StatsHistory`, posts it, and keeps the last payload for the "see what is sent" screen.
- Backend: a privacy-focused analytics service or a minimal serverless endpoint that stores rows; analysis in SQL.

## 6. Success metrics

| Metric | Definition | Target for v1 |
|---|---|---|
| Opt-in rate | users who chose **Share totals** ÷ users who saw the page | ≥ 35% (to validate) |
| Data completeness | days with a summary ÷ days the app was opened, among opted-in users | ≥ 90% |
| Trust guardrail | 1-star reviews mentioning privacy or tracking | 0 |
| Outcome visibility | resist rate and mature-word recall reported weekly | live within 2 weeks of release |

**North-star (measured with this data):** weekly urges resisted per active user. **Learning outcome:** recall rate on mature words, which should stay above 80% if spaced repetition works.

## 7. Analysis plan (first questions to answer)
1. Activation: what share of installs finish onboarding, pick apps and complete a first focus block?
2. Retention curve by `goal` and `level` cohorts.
3. Does resist rate rise over the first 14 days (habit forming) or fall (users find workarounds)?
4. Unlock-price A/B test, following the plan in [`mobile-ab-test-retention/docs/locab-experiment-plan.md`](../mobile-ab-test-retention/docs/locab-experiment-plan.md).

## 8. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Opt-in too low to learn anything | Clear benefit copy; show what is sent; test two wordings of the consent page |
| Breaks the onboarding promise | Copy updated to "nothing leaves your phone unless you choose to share totals"; default off |
| App Privacy label wrong | Declare "Usage data, not linked to identity, not used for tracking" before release |
| Extensions use too much memory | Extensions only add to a counter; all building and sending happens in the app |
| Small numbers re-identify someone | Server keeps only daily totals; reports show cohorts of 20+ users only |

## 9. Release plan
1. Ship consent + daily summary behind a build flag to TestFlight; check payloads by hand.
2. Release to the App Store with no experiment (variant = `standard` for all) for two weeks to get a baseline.
3. Turn on the price experiment.

## 10. Open questions
- Which backend fits best for cost and privacy, given the small user base?
- Should opted-in users get something visible back (for example, "Locab learners resisted 1,240 urges this week")?
