# Dificultate adaptivă pentru fișele zilnice — Jocul Carlei (copii 3–6 ani, offline, Dart + SQLite)

Scope: a concrete on-device adaptive-difficulty model for daily-generated worksheets, per child profile (name + age), multiple profiles per device. Notes are organised by key question. Every cited claim has a source; things that come from my own reasoning or from background knowledge I could not re-verify in this session are kept in "Inferences" or "Gaps" and labelled as such.

---

## 1. Evidence-based adaptive models (ZPD, target success rate, staircase, Elo with response time, BKT, spaced repetition)

### Takeaway
The best-documented model for children's adaptive practice that runs well offline is the **Elo rating system** (Math Garden/Rekentuin; Pelánek). It updates a child ability θ and an item difficulty d after every answer, picks items for a **target success probability of about 75%**, and needs only one SQLite row per child×skill and per item. For 3–6-year-olds, aim a little higher (about 80%). Do **not** use the timed "high speed, high stakes" scoring unless the UI shows a timer. Add a simple uncertainty-decaying K and a Leitner-style review schedule for spaced retrieval.

### Cited Findings
- Klinkenberg, Straatemeier & van der Maas (2011), *Computers & Education* 57:1813–1824, "Computer adaptive practice of Maths ability using a new item response model for on the fly ability and difficulty estimation". It is an Elo-based item response model in which ability and difficulty are updated after every answered item, and the scoring uses both accuracy and response time. — [UvA DARE record](https://dare.uva.nl/id/de65bb65-d198-4dbc-ac7b-bc25ca23e627); [Frontiers/PMC follow-up](https://pmc.ncbi.nlm.nih.gov/articles/PMC6450197)
- In Math Garden the target probability P_t for each item is drawn from N(0.75, SD 0.1), restricted to 0.5 < P_t < 1.0, "so that the player can maintain an average success rate of 75%". This is described as a balance between keeping the player motivated and keeping measurement quality. — [IJSG paper (Serious Games Society)](https://journal.seriousgamessociety.org/index.php/IJSG/article/download/219/pdf_107/989)
- Jansen et al. (2013, *Learning and Individual Differences* 24:190–197) manipulated the preset success rate in Math Garden. Math performance improved only in the experimental conditions. Per a summary of the paper, **the higher the preset success rate, the more problems children attempted and the larger the improvement in math performance**. Math anxiety improved equally in all conditions. — [UvA DARE record](https://dare.uva.nl/id/789fc422-4935-49ca-bcba-803239522951) (full text not retrieved; exact condition values unverified)
- Basic Elo for education: P(correct) = 1/(1+e^-(θ−d)). Update θ := θ + K(correct − P) and d := d − K(correct − P). — [Pelánek 2016, *Computers & Education*, accepted manuscript](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf); [PMC article, eq. 5](https://pmc.ncbi.nlm.nih.gov/articles/PMC6450197)
- **Guessing correction** for multiple-choice items with k options: P = 1/k + (1 − 1/k)/(1+e^-(θ−d)). — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- **K / uncertainty:**
  - A constant K = 0.4 has been used (Antal 2013; Wauters et al. 2012).
  - An uncertainty function U(n) = a/(1+b·n), where n is the number of answers, with a = 1 and b = 0.05, is recommended as "a good starting point". It "provides both fast coarse estimates after few answers and stability in the long run".
  - Separate uncertainty functions can be used for items and for students.
  - Klinkenberg et al. (2011) initialise U = 1 and update it after each answer as U := U − 1/40 + D/30, where D is the number of days since the previous attempt, so uncertainty grows again after a pause.
  - Source: [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- One simulation decreased K linearly from 0.4 to 0.1. — [PMC article](https://pmc.ncbi.nlm.nih.gov/articles/PMC6450197)
- **Response time:** Math Garden's "high speed, high stakes" rule is S = (2·correct − 1)(a·d − a·t), where d is the time limit and t the response time. Pelánek notes it "may be appropriate for systems showing the timing information and deadlines in the user interface". Where response time is measured without telling users, "a different scoring rule needs to be applied". Problem-solving times are log-normally distributed, so use log(time). — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- **Multivariate Elo** (related skills): after an answer on knowledge component i, update every skill j with s_j := s_j + c_ij·K·(correct − P), where c_ij is the correlation between components. This is usually combined with a global skill. — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- **Learning asymmetry (PFAE):** because children learn just by being exposed to an item, use different constants for correct and wrong answers. On a correct answer s += γ(1 − P); on a wrong answer s −= δ·P. If skill is expected to change quickly, "K should stay large". — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- With adaptive item selection, simple proportion-correct difficulty estimates fail, while Elo reaches about the same accuracy as IRT at much lower computational cost. — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- A 2025 critique ("Keeping Elo alive") finds that Elo ratings are generally not unbiased and that their variances depend on context. A 2025 Bolsinova et al. paper proposes a dynamic K for Math Garden. — [PMC 2025](https://pmc.ncbi.nlm.nih.gov/articles/PMC12784335); [Tilburg record](https://research.tilburguniversity.edu/en/publications/balancing-stability-and-flexibility-investigating-a-dynamic-k-val/)
- A later Math Garden scoring-rule study (Vermeiren et al., 2025) balances response time and accuracy. — [UvA pure PDF](https://pure.uva.nl/ws/files/271920922/1-s2.0-S2666920X25000165-main.pdf)
- **Spaced retrieval in preschoolers:**
  - Typically developing preschoolers (n = 20) recalled more labels and semantic features under repeated spaced retrieval than under immediate retrieval.
  - Children with developmental language disorder showed the same benefit compared with study-only.
  - Expanding and equal spacing converged to similar final accuracy.
  - The number of retrievals during training predicted retention in preschool and kindergarten children.
  - Samples are small and come mostly from one research group (Leonard/Haebig).
  - Sources: [Haebig et al. 2021 JSLHR](https://learninglab.psych.purdue.edu/downloads/2021/2021_Haebig_et_al_JSLHR.pdf); [Leonard et al. 2024 JSLHR](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11087082/); [Cambridge J. Child Language](https://resolve.cambridge.org/core/services/aop-cambridge-core/content/view/CAD724BCD77EB45BE82D698F6B832E6C/S0305000923000752a.pdf/fostering-retention-of-word-learning-the-number-of-training-sessions-children-retrieve-words-positively-relates-to-post-training-retention.pdf)

### Inferences
- **Recommended core model: per-skill Elo plus a global θ, with PFAE asymmetry and an uncertainty-decaying K.** It is fully on-device, O(1) per answer, and needs no training data. Starting parameters:
  - `P = c + (1−c)·σ(θ_skill − d_item)`, where c = 1/k for a k-choice item and c = 0 for tracing or free tasks.
  - `K_child(n) = max(0.2, 1.0/(1 + 0.05·n))`. The floor of 0.2 keeps K large because preschool skill changes fast. Add `+ min(0.3, days_since_last/30)` to re-open uncertainty after breaks, following the D/30 idea from Klinkenberg.
  - `K_item(n) = 0.4/(1 + 0.05·n_item)`. Because the app is offline with only a few children per device, item difficulties will barely learn. **Ship hand-calibrated d per item** (from the generator parameters) and either freeze them or update them very slowly.
  - Correct answers: θ += K·γ·(y − P) with γ = 1.0. Wrong answers: θ += K·δ·(y − P) with δ = 0.6, so errors are softer than successes, because exposure itself teaches.
  - Global skill: θ_global += 0.3·K·(y − P). Related-skill spill-over: θ_j += c_ij·K·(y − P), with hand-set c_ij in the 0.2–0.5 range for direct prerequisite neighbours.
- **Graded outcome y ∈ [0,1] instead of binary.** This is an inference that adapts Math Garden's idea of a continuous score.
  - y = 1.0: correct on the first try, no hint.
  - y = 0.7: correct after one wrong attempt or one hint.
  - y = 0.4: correct after two hints or attempts.
  - y = 0.0: solution had to be shown (errorless completion).
  - Tracing: y = coverage × accuracy score, in [0,1].
  - Time: no visible timer (see the Pelánek caveat). Use time only as a small fluency bonus. If the answer is correct and log(t) is below the child's running median log-time for that skill, add 0.1, capped at 1.0. Never penalise slowness.
- **Target success rate:** draw P_t ~ N(0.80, 0.07), clipped to [0.65, 0.95]. This is slightly above Math Garden's 0.75, given Jansen 2013 (higher preset success rate → more items attempted and bigger gains) and the age group. Pick the candidate item that minimises |P − P_t|, with a random tie-break among the top 3 for variety.
- **Staircase as a safety net, not the main model.** The arithmetic is that a 1-up/2-down rule converges where p² = 0.5, so p ≈ 70.7%, and a 1-up/3-down rule converges where p³ = 0.5, so p ≈ 79.4% (classic Levitt-style derivation, not re-verified from a source this session). As a within-session guard rule:
  - After 2 consecutive items with y ≤ 0.4 on the same skill, immediately serve one "confidence" item at P ≈ 0.95 and lower the next target to 0.85.
  - After 3 consecutive y = 1.0 answers that are also fast, allow a stretch item at P ≈ 0.65.
  - This approximates the 3-down/1-up ~79% equilibrium and reacts faster than Elo with K ≈ 0.2.
- **BKT:** Bayesian Knowledge Tracing per skill (p(L0), p(T), p(G), p(S)) is an alternative for binary mastery flags. It needs per-skill parameter fitting that an offline app without data cannot do. Elo with an "Elo-implied mastery" threshold is simpler. My recommendation: use Elo for selection, and a derived mastery rule (section 4) for unlocking and reporting.

### Gaps
- I could not retrieve the full text of Jansen et al. 2013 to confirm the exact success-rate conditions (possibly ~60/75/90%) or the quitting data.
- No published Elo parameters were found specifically for children aged 3–5. Math Garden users are mostly primary-school age, and the "Number Sense" platform cited in the PMC paper targets ages 6–8.
- I did not fetch BKT reference parameters (Corbett & Anderson 1995) in this session.

---

## 2. What commercial kids' apps publicly say about adaptivity and daily sessions

### Takeaway
Publicly documented adaptivity in commercial preschool apps is shallow. Khan Academy Kids uses a grade-based starting point, adjusts level and amount of practice from scores, rotates subjects, and lets parents override the level. Duolingo ABC publishes almost nothing about its algorithm. Math Garden/Oefenweb is the only product with a published, peer-reviewed algorithm.

### Cited Findings
- Khan Academy Kids Learning Path:
  - "The student's grade level determines the starting point for each subject, but then Learning Path tailors the progression for each student depending on their skill level and performance on each lesson."
  - It cycles through math, language arts, logic and social-emotional content.
  - Children "progress quickly if they've already mastered a topic".
  - "Based on student scores, the app will adjust the level and amount of practice students receive."
  - Parents can adjust the learning level manually from the "For Parents" section, per child avatar.
  - Source: [Khan Kids help center](https://khankids.zendesk.com/hc/en-us/articles/360041615571) (page returned 403 to the fetcher; quotes come via search snippets); [Khan Kids teacher guide](https://khankids.zendesk.com/hc/en-us/articles/360014856151-Teacher-Guide-Using-Khan-Academy-Kids-in-the-Classroom)
- An open parent forum question asks whether Khan Kids adapts only *within* the set grade level. No official answer was found. — [Khan support community](https://support.khanacademy.org/hc/da/community/posts/19708598827021-Khan-Kids-how-to-adjust-for-different-reading-math-levels)
- Duolingo ABC:
  - Targets preschool to 2nd grade.
  - Has 700+ short lessons with multi-sensory activities (tracing, drag-and-drop), stories read aloud with word highlighting, and mini-games/rewards.
  - Content is designed by literacy experts; no ads or in-app purchases.
  - No public description of its adaptivity.
  - Source: [App Store listing](https://apps.apple.com/us/app/learn-to-read-duolingo-abc/id1440502568?l=en)
- Math Garden: about 40 games with more than 50,000 items, using Elo with response time and a 75% target. — [Jansen record / review summary](https://dare.uva.nl/id/789fc422-4935-49ca-bcba-803239522951); [IJSG](https://journal.seriousgamessociety.org/index.php/IJSG/article/download/219/pdf_107/989)

### Inferences
- Two features worth copying for Jocul Carlei:
  - Khan Kids' design of an age-based start, a per-lesson performance adjustment and a **parent override of level per child**.
  - Its **rotation across domains** in each daily set.
- Nothing proprietary is needed. The Elo/Math Garden approach is more rigorous than anything the commercial preschool apps publicly disclose.

### Gaps
- I found no public technical information on adaptivity in Lingokids, Endless Alphabet (which I believe is non-adaptive, but did not verify), Teach Your Monster to Read, Kiddopia, ABCmouse, Math Kids or Prodigy in the searches I ran. Prodigy targets older children (grades 1–8) and is less relevant. This needs a dedicated search if the report requires it.

---

## 3. Which signals are reliable at 3–6 years, and the pitfalls

### Takeaway
Use **first-try correctness plus the number of hints and retries** as the primary signal, tracing accuracy as a continuous signal, and log response time only as a weak fluency bonus. Treat abandonment as a frustration or affect signal, not as an error. Detect random tapping and possible parent help, and down-weight them instead of counting them.

### Cited Findings
- Response time is informative for basic arithmetic, but scoring rules that punish slowness are only appropriate when the UI shows deadlines. Times are log-normal. — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- For multiple-choice items, guessing gives a 1/k floor that should be modelled explicitly. — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- Young children's early number performance is "often inconsistent", so single answers are noisy evidence. — [IES REL "Teaching Math to Young Children", counting progression](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod2_Meaningful_Counting_Developmental_Progression.pdf)

### Inferences (my design, not from a source)
| Signal | Use | Weight / rule |
|---|---|---|
| First-try correct | Primary | y = 1.0 |
| Retries / hints used | Primary, graded | y = 0.7 / 0.4 / 0.0 (see section 1) |
| Response time (log) | Fluency bonus only; per-child median per skill | +0.1 if correct and faster than median; never negative |
| Tracing accuracy | Continuous y for grafisme/letters | y = 0.5·coverage + 0.5·(1 − mean deviation/tolerance), clipped [0,1] |
| Colouring completion | Engagement only, not skill | Do not update θ |
| Abandon item / quit session | Affect signal | No θ update. Set `frustration_flag`. Next session starts with 2 extra easy items and target P_t + 0.05 |
| Random tapping | Noise | Mark the attempt `noise` and skip the θ update if: any answer < 400–600 ms after the prompt audio ends; or ≥ 3 taps/s; or alternating wrong taps across all options. Pause and re-prompt with audio |
| Parent helping | Bias upward | Flag if the child solves ≥ 3 items in a row with P < 0.35 and very fast. Apply half weight (K × 0.5), and optionally a "Am ajutat" toggle in the parent area that sets the weight to 0 for that session |
| Time of day / fatigue | Context | If accuracy over the last 4 items drops by more than 0.3 versus session start, end the session early with a positive wrap-up |

- Answers must not be possible before the audio instruction finishes. Most preschoolers cannot read the prompt, so early taps are almost certainly random. Start the response timer at audio end.
- Children learn from every exposure, so even "noise" items count toward the Leitner exposure count, just not toward θ.

### Gaps
- I found no peer-reviewed data on random-tapping rates or parent-assistance prevalence in preschool apps. The thresholds above are engineering guesses to tune with the app's own logs.

---

## 4. Skill graph and prerequisite structure (numeracy, literacy, grafisme)

### Takeaway
Use the Clements & Sarama learning trajectories as the backbone. Each trajectory has a goal, a developmental progression of levels and teaching activities. Encode them as a DAG of skills, where each skill is a node with ordered difficulty levels (generator parameters) and a mastery rule that unlocks children nodes. Only skills whose prerequisites are mastered (or nearly) are "frontier" candidates.

### Cited Findings
- A learning trajectory has three parts: (1) a mathematical goal, (2) a developmental progression of levels of thinking, (3) teaching practices. — [AMTE / Clements & Sarama](https://amte.net/node/2301); [Springer chapter](https://link.springer.com/doi/10.1007/978-3-030-00491-0_2)
- Subitizing:
  - It is "the direct perceptual apprehension and identification of the numerosity of a small group of items".
  - It builds toward unitizing, cardinality and arithmetic.
  - IES/REL progression bands cover ages 2–6. "Instantly labels sets up to 4 (perceptual)" falls roughly in the age 3–4 band.
  - Conceptual subitizing (e.g. seeing 7 as 4 + 3 without counting) appears in some children.
  - Source: [IES REL Subitizing progression](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod1_Subitizing_Developmental_Progression.pdf)
- Counting: some children as young as 2 show early counting skills, but "the majority of children will demonstrate the skill before they turn 5". — [IES REL counting progression](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod2_Meaningful_Counting_Developmental_Progression.pdf)
- IES REL also publishes developmental progressions for comparing and labelling magnitudes and for solving basic (addition/subtraction) problems. Use them as the source of level orderings. — [Comparing magnitudes](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod3_Comparing_Labeling_Magnitudes_Developmental_Progression.pdf); [Solving basic problems](https://ies.ed.gov/ncee/rel/math-young-children/pdf/TMYC_Mod4_Solving_Basic_Problems_Developmental_Progression.pdf)
- An efficacy study compares a learning-trajectory approach with a "teach-to-target" approach. — [ERIC ED619220](https://files.eric.ed.gov/fulltext/ED619220.pdf) (not read in full)

### Inferences — proposed skill DAG
These are my proposal. Age columns give the typical *start* age for the initial level, and they are to be validated with the IES/LT² bands.

**Numeracy (Numere)**
1. `subitize_1_3` (3y) → `subitize_4_5` (4y) → `subitize_conceptual_6_10` (5–6y)
2. `count_verbal_5` (3y) → `count_objects_5` (one-to-one, 3–4y) → `cardinality_5` ("how many?" = last word, 4y) → `count_objects_10` (4–5y) → `count_produce_n` ("give me 7", 5y)
3. `numeral_recog_1_5` (4y, needs `cardinality_5`) → `numeral_match_qty_5` → `numeral_recog_6_10` (5y) → `numeral_match_qty_10`
4. `compare_more_less_visual` (3–4y) → `compare_by_counting_10` (5y, needs `count_objects_10`) → `order_numerals_1_10` (5–6y)
5. `add_join_within_5_objects` (5y, needs `cardinality_5`, `subitize_4_5`) → `sub_take_away_within_5` → `add_within_10_objects` (6y) → `add_within_10_symbolic` (6y)
6. Side branch: `shapes_basic` (3y), `patterns_AB` (4y) → `patterns_ABB_ABC` (5y), `sorting_by_attribute` (3–4y)

**Grafisme / pre-writing (Grafisme)**
- `lines_vertical_horizontal` (3y) → `lines_oblique_zigzag` (4y) → `curves_waves_loops` (4–5y) → `circles_spirals` → `letter_strokes` (5y) → `trace_letters_uppercase` (5–6y) → `trace_letters_lowercase` (6y)
- Tracing difficulty levels: path width (wide → narrow), guidance (dotted + arrow + start dot → dotted only → start dot only), path length/complexity.

**Literacy / Romanian phonological awareness (Comunicare)**
- `listen_same_different_words` (3y) → `rhyme_recognition` (4y) → `syllable_clap_2` (4y) → `syllable_count_3_4` (5y) → `first_sound_identify` (5y) → `first_sound_match_picture` (5–6y) → `last_sound` (6y)
- `letter_recog_name_vowels` (5y: A, E, I, O, U, then Ă, Â/Î) → `letter_recog_frequent_consonants` (5–6y) → `letter_sound_link` (6y, needs `first_sound_identify` and `letter_recog_*`)
- Romanian is close to fully phonemic and syllable-timed. Syllable work (despărțirea în silabe) is a natural early anchor and comes before phoneme work. This is an inference; verify it with the Romanian preschool curriculum (Curriculum pentru educația timpurie 2019) and the other researchers' notes.

**Mastery and unlock rule (inference)**
- A skill level is *mastered* when all of the following hold:
  - P(correct) on its hardest level is ≥ 0.85 (i.e. θ_skill − d_max ≥ about 1.7 logits, adjusted for guessing c);
  - there are ≥ 6 graded attempts;
  - the attempts span **≥ 2 distinct days**;
  - the mean y over the last 5 attempts is ≥ 0.8.
- A child node becomes a frontier candidate when all its prerequisites reach "near mastery" (P ≥ 0.7). It need not wait for full mastery. This keeps the frontier wide enough for variety.
- Demotion: if the mean y on a mastered skill falls below 0.5 over 4 review items, reopen it (state = "learning", Leitner box back to 1).

### Gaps
- I did not retrieve the exact level-by-age tables from Clements & Sarama's LT² (learningtrajectories.org); the ages above are approximate.
- Romanian-specific literacy progression and Romanian kindergarten curriculum (MEN 2019) expectations need to come from another researcher's notes.

---

## 5. Initial level from age, moving up/down, review vs new, generating the daily set

### Takeaway
Seed θ per skill from age (age → expected trajectory position) with high uncertainty. Then let Elo plus the within-session staircase guard converge quickly. In the first 1–2 sessions use a short "placement" that probes skills both easier and harder than expected. Each daily set mixes roughly 60% frontier (new or learning), 25% spaced review and 15% easy warm-up/closing items, and rotates domains.

### Cited Findings
- Khan Academy Kids uses grade level only as the starting point and then adapts on performance. — [Khan Kids help center](https://khankids.zendesk.com/hc/en-us/articles/360041615571)
- An uncertainty function gives "fast coarse estimates after few answers" and is then fine-tuned. Uncertainty can be re-inflated with the time since the last attempt (Klinkenberg: +D/30 per day). — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- Spaced retrieval beats immediate retrieval or study-only for preschoolers' word learning. Expanding and equal spacing perform similarly by the final test. More retrievals predict retention. — [Haebig et al. 2021](https://learninglab.psych.purdue.edu/downloads/2021/2021_Haebig_et_al_JSLHR.pdf); [Leonard et al. 2024](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11087082/)

### Inferences — the algorithm (Dart-implementable, offline)

**A. Cold start from age** (age in months, `a = ageMonths/12`)
- Each skill node has `typicalStartAge` (from the DAG) and a level ladder with difficulties d_0 < d_1 < … in logits (e.g. step 0.6 logits per level).
- Initial value: `θ_skill = d_level0 + 1.2·(a − typicalStartAge)`, clipped to [d_0 − 1.5, d_max + 0.5]. Skills with typicalStartAge > a + 0.75 start *locked*. Set `n = 0` so K is high (≈ 1.0), which means 4–6 answers move θ a lot.
- Placement during sessions 1–2: for each of the 3 domains, serve items at P ≈ 0.9, 0.75, 0.6 (bisection). Stop early after 2 low scores (y ≤ 0.4) in a row and go back to an easy item, so the child never fails repeatedly.
- Optional: the parent can set a "nivel" per domain (mai ușor / potrivit / mai greu) in the parent area. This shifts the initial θ by −1 / 0 / +1 logit, following Khan Kids' override.

**B. Update after each graded attempt**
```
P   = c + (1-c) * sigmoid(theta_s - d_item)
K   = max(0.2, 1/(1+0.05*n_s)) + min(0.3, daysSinceLast_s/30)
w   = noise ? 0 : (parentSuspect ? 0.5 : 1)
g   = (y >= P) ? 1.0 : 0.6            // PFAE-style asymmetry
dθ  = w * K * g * (y - P)
theta_s      += dθ
theta_global += 0.3 * dθ
for j in related(s): theta_j += c_sj * dθ   // c_sj ~0.2–0.5, hand-set
n_s += 1 (if w>0); lastSeen_s = now
d_item -= 0.05 * w * (y - P)        // very slow item drift; or freeze
```

**C. Leitner review scheduler per skill (and optionally per item family, e.g. per letter)**
- Boxes 1–5 with intervals of 1, 2, 4, 7 and 14 days.
- On a review item: y ≥ 0.7 → box + 1; y ≤ 0.4 → box = 1; otherwise stay.
- `due = lastReview + interval[box]`.
- "Mastered" skills keep getting reviews from box 4–5, so knowledge does not decay unseen.
- Equal and expanding spacing converged in the preschool data, so the exact intervals are not critical. Prioritise frequent, short retrievals.

**D. Daily set generation** (deterministic seed = hash(childId, date), so the "fișa zilei" stays stable all day)
1. `N` = daily set size by age (section 6): 3y → 5, 4y → 6, 5y → 8, 6y → 8–10.
2. Slots:
   - **Warm-up (1 item):** a mastered skill the child likes (highest historical y), at P ≈ 0.95.
   - **Review (~25%, at least 1):** skills with `due ≤ today`, most overdue first, at P_t ≈ 0.85.
   - **Frontier (~60%):** skills in the learning state or newly unlocked, at P_t ~ N(0.80, 0.07) clipped to [0.65, 0.95]. At most 1 *brand-new* skill per day for ages 3–4, at most 2 for ages 5–6. Introduce a new skill with its easiest level and a demo/hint (errorless first exposure).
   - **Closing (1 item):** an easy, rewarding item (P ≈ 0.95), ideally a creative or colouring/tracing fișă, so the session ends on success.
3. **Domain rotation:** never more than 2 consecutive items from the same domain. Across the set cover Numere, Comunicare and Grafisme (plus optional logic/shapes). Weight domains toward those with lower relative θ, but never 0% for any domain.
4. **Variety constraints:** don't repeat the same item template twice in a day; avoid repeating yesterday's exact item (seeded generator with exclusion).
5. **Adaptive within the day:** the set is planned in the morning, but the difficulty *parameters* of each remaining slot are re-computed live from the current θ, and the staircase guard can insert a confidence item.
6. **If the child wants more:** after the daily set, offer "free play" from mastered or easy skills only. No new material, so play does not turn into pressure. Respect the daily cap (section 6).

**E. Moving up and down (summary)**
- Up: θ crosses the next level's d by enough that P(next level) ≥ P_t, or the staircase sees 3 fast y = 1.0 answers.
- Down: 2 consecutive y ≤ 0.4 → confidence item, and target relaxed by +0.05 for the rest of the session. θ itself drops only via Elo, softened by δ = 0.6.
- Skill-level unlocks follow the mastery rule (section 4).

### Gaps
- The 60/25/15 mix, Leitner intervals and K floor are not empirically validated for 3–6-year-olds. They are reasonable defaults to log and tune. No source was found giving an optimal review/new ratio for preschoolers.

---

## 6. Session length and daily quantity per age; ending sessions positively

### Takeaway
WHO (2019) caps sedentary screen time at **≤ 1 hour/day for ages 2–4 ("less is better")**, and the app is one part of that hour. A daily worksheet set should take about 5–15 minutes depending on age, with an enforced soft stop and a positive closing ritual.

### Cited Findings
- WHO 2019 Guidelines on Physical Activity, Sedentary Behaviour and Sleep for Children under 5:
  - For ages 2–4, sedentary screen time should be no more than 1 hour, and less is better. Screen time is not recommended for infants under 1.
  - Quality sedentary time such as reading, storytelling, singing and puzzles with a caregiver is encouraged.
  - Recommends 10–13 h of sleep for 3–4-year-olds and 11–14 h for 1–2-year-olds.
  - The sedentary recommendations were strong but based on very low-quality evidence.
  - Sources: [WHO news release 24-04-2019](https://www.who.int/news/item/24-04-2019-to-grow-up-healthy-children-need-to-sit-less-and-play-more); [WHO guideline, NCBI Bookshelf](https://www.ncbi.nlm.nih.gov/books/NBK541170); [UN News](https://news.un.org/en/node/1037201)

### Inferences
- Suggested daily budget for the worksheet set (my proposal, which keeps well under the WHO hour so the app is not the child's whole screen allowance):

| Age | Items in the daily set | Target active minutes | Hard cap incl. free play |
|---|---|---|---|
| 3 | 4–5 | 5–8 | 15 min |
| 4 | 5–6 | 8–10 | 20 min |
| 5 | 6–8 | 10–12 | 20–25 min |
| 6 | 8–10 | 12–15 | 25–30 min |

- Make the caps parent-configurable, stored per child in SQLite. Show a gentle "Carla obosește / ne vedem mâine" ending rather than an abrupt lockout.
- **Ending positively:**
  - The last item is always easy (P ≈ 0.95).
  - Then comes a celebration screen: a sticker or star for the day, with the child's name spoken.
  - Then a preview teaser ("mâine avem…").
  - The app never ends right after an error; if the cap hits mid-error-streak, insert a confidence item first.
- The fatigue rule from section 3 ends the session early on a positive note when accuracy drops sharply.

### Gaps
- AAP guidance (2016, "Media and Young Minds": about 1 h/day of high-quality programming for ages 2–5, with co-viewing) was not re-fetched in this session. Cite it from the primary AAP source if it is needed.
- No study-backed figure was found for the optimal number of items per session at ages 3–6. Attention-span "rules of thumb" (e.g. 2–3 min × age) are popular but I found no primary source, so they are not used here.

---

## 7. Never-failure design: no negative feedback, scaffolding, errorless learning; Hirsh-Pasek pillars

### Takeaway
Use the four "pillars" (active, engaged, meaningful, socially interactive, around a learning goal) as design criteria. Implement never-failure through high target success, graded scaffolding that ends with the app guiding the child to the answer, and Elo grading that counts the outcome instead of punishing it.

### Cited Findings
- Hirsh-Pasek, Zosh, Golinkoff, Gray, Robb & Kaufman (2015), *Psychological Science in the Public Interest* 16(1):3–34:
  - Apps are "educational" when they promote active, engaged, meaningful and socially interactive learning within the context of a supported learning goal.
  - Not every app needs all four pillars, but those that have them are more likely to lead to significant learning.
  - Without a learning goal, such an app is entertaining rather than educational.
  - Sources: [APS summary](https://www.psychologicalscience.org/publications/educational-apps.html); [Penn State record](https://pure.psu.edu/en/publications/putting-education-in-educational-apps-lessons-from-the-science-of/)
- A content analysis of 100 top children's educational apps found that free apps scored significantly lower on Pillar 2 (engagement in the learning process) because of distracting enhancements. — [PMC 8916741](https://pmc.ncbi.nlm.nih.gov/articles/PMC8916741)
- In Math Garden, keeping success high via adaptive difficulty was tested as a way to reduce math anxiety and raise perceived competence. Anxiety improved equally across conditions, while performance gains appeared in the adaptive conditions. — [Jansen et al. 2013 record](https://dare.uva.nl/id/789fc422-4935-49ca-bcba-803239522951)

### Inferences — scaffolding ladder (per item)
0. Instruction audio plus a visual demo the first time a skill is seen (errorless first exposure).
1. First wrong tap: neutral sound (no buzzer, no red X). The wrong option gently wobbles back, Carla says "Mai încearcă!", and the instruction audio is replayed.
2. Second wrong tap: hint level 1, which highlights the relevant feature (e.g. objects light up one by one while counting; the first-sound phoneme is emphasised).
3. Third wrong tap: hint level 2, which reduces the options (fade out half the distractors).
4. Fourth wrong tap: errorless completion. The correct answer pulses and the child taps it (or the finger is guided along the tracing path). Praise is for *effort* ("Ai lucrat frumos!") rather than "correct".
- The model records y = 0.7 / 0.4 / 0.0 accordingly (section 1). The child always finishes every fișă.
- Rewards are tied to *completion and effort*, never to accuracy. No lives, no fail states, no countdown timers (this also matches Pelánek's caveat on time-based scoring).
- Avoid distracting enhancements during the task (pillar 2): animations and rewards come *between* items, not during them.
- Social pillar: the parent report suggests an offline follow-up activity ("Numărați împreună farfuriile la cină").

### Gaps
- No primary source was fetched on errorless learning in typically developing preschoolers. The literature is mostly from clinical populations. Treat errorless completion as a UX choice rather than an evidence-backed learning intervention.

---

## 8. Parent-facing progress reporting

### Takeaway
Report progress in plain Romanian on the skill DAG (mastered / learning / next), plus time spent and streaks. Hide raw scores and the Elo numbers. Each skill should come with a concrete, offline suggestion for joint play.

### Cited Findings
- Khan Academy Kids exposes a parent/teacher area where the level can be adjusted per child. — [Khan Kids help center](https://khankids.zendesk.com/hc/en-us/articles/360041615571)
- The Outline Maps system (Pelánek) lets students view their knowledge through an "open learner model" visualisation, e.g. a map coloured by estimated knowledge. — [Pelánek 2016](https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf)
- The social-interaction pillar: learning is stronger when socially interactive (Hirsh-Pasek et al. 2015). — [APS summary](https://www.psychologicalscience.org/publications/educational-apps.html)

### Inferences
- Parent screen per child, behind a simple parental gate (e.g. "apasă și ține 3 secunde" or a simple arithmetic question):
  - **Hartă de abilități:** the DAG shown as a garden or path in 3 colours: stăpânit (green), în lucru (yellow), urmează (grey). This is an open learner model derived from P on each skill's top level.
  - **Săptămâna aceasta:** minutes per day versus the cap, number of fișe, and new skills mastered.
  - **Puncte forte / De exersat:** the top 2 skills by θ − expected-for-age, and the bottom 2.
  - **Idei de joacă împreună:** one offline activity per "în lucru" skill.
  - **Semnale:** e.g. "Pare că a fost ajutat azi" (parent-help detector), "S-a oprit devreme de 3 ori — am făcut fișele mai ușoare".
  - **Controls:** a level shift per domain, the daily cap, an "am ajutat" toggle, and reset of a skill.
- Never show percentages or "failed" counts to the child. To parents, show a qualitative status plus "exersat de N ori".

### Gaps
- I found no published evaluation of which parent-report formats improve outcomes for preschool apps.

---

## Appendix — suggested SQLite schema (inference)
```sql
CREATE TABLE child (id INTEGER PRIMARY KEY, name TEXT, birth_date TEXT, created_at TEXT,
  daily_cap_min INTEGER, level_shift_num REAL DEFAULT 0, level_shift_lit REAL DEFAULT 0, level_shift_graf REAL DEFAULT 0,
  theta_global REAL DEFAULT 0);
CREATE TABLE skill (id TEXT PRIMARY KEY, domain TEXT, typical_start_age REAL, d0 REAL, level_step REAL, max_level INTEGER);
CREATE TABLE skill_prereq (skill_id TEXT, prereq_id TEXT, corr REAL, PRIMARY KEY(skill_id, prereq_id));
CREATE TABLE child_skill (child_id INTEGER, skill_id TEXT, theta REAL, n INTEGER DEFAULT 0, state TEXT, -- locked|learning|mastered
  leitner_box INTEGER DEFAULT 1, due_date TEXT, last_seen TEXT, distinct_days INTEGER DEFAULT 0,
  PRIMARY KEY(child_id, skill_id));
CREATE TABLE item_template (id TEXT PRIMARY KEY, skill_id TEXT, level INTEGER, difficulty REAL, n_choices INTEGER, n_seen INTEGER DEFAULT 0);
CREATE TABLE attempt (id INTEGER PRIMARY KEY, child_id INTEGER, item_id TEXT, skill_id TEXT, ts TEXT,
  y REAL, first_try INTEGER, hints INTEGER, wrong_taps INTEGER, rt_ms INTEGER, tracing_score REAL,
  p_pred REAL, weight REAL, flags TEXT); -- noise|parent_suspect|abandoned
CREATE TABLE daily_set (child_id INTEGER, date TEXT, seed INTEGER, plan_json TEXT, completed INTEGER, minutes REAL,
  PRIMARY KEY(child_id, date));
```
