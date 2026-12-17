# UX guidelines for pre-readers (3-6) on tablets + privacy/compliance for "Jocul Carlei"

Research date: 2026-12-16. Notes cover tablet UX for ages 3-6 and the legal/store rules for a free, offline, no-ads, no-analytics Flutter Android app with local child profiles (name + age) and a female TTS "doamna educatoare".

## 1. Touch targets and gestures for 3-6 year olds

### Takeaway
Use touch targets of at least 2 cm x 2 cm (about 4x the adult 1 cm minimum). Keep interaction to single tap plus forgiving drag, with tap-to-place as an alternative to drag. Keep targets away from screen edges, and give strong visual feedback the moment a touch is accepted. Avoid double-tap, pinch, multi-finger and multi-gestures for under-5s.

### Cited Findings
- NN/g (research with children aged 3-12) recommends touch targets of "at least 2cm x 2cm" for young children, about four times the adult recommendation. A 5 mm close button was hard even for 7-year-olds to hit. — [NN/g, Physical Development and Children's UX](https://www.nngroup.com/articles/children-ux-physical-development/)
- NN/g's general adult minimum is about 1 cm x 1 cm, and many elements should be larger. — [NN/g, Touch Target Size](https://www.nngroup.com/articles/touch-target-size/)
- NN/g says to favour tap, swipe and drag (large arm/hand movements) and to make dragging forgiving. A slight miss that made a dragged item vanish frustrated a 5-year-old. It recommends letting kids tap a destination as an alternative to dragging. — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)
- NN/g: for children under 5, avoid designs that need two hands or fast reactions to visual cues. For under-8s, keep coordination demands low. A single large button was easy for 5-year-olds. — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)
- NN/g on accidental touches: a child's hand crossing the screen accidentally changed the game view, so gesture zones should not overlap control areas. Kids who missed a small ad close button ended up in the app store. — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)
- Google "Designing engaging apps" (Building for Kids): "Avoid multi-finger, double-tap, pinch gestures, and multi-gestures unless the app is designed for older kids". Use draw, swipe and drag. Make touch targets big because kids "may hold devices unexpectedly". No numeric size is given. — [Google for Developers, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- Vatavu, Cramariuc & Schipor (2015, IJHCS 74:54-76) studied 89 children aged 3-6 and 30 young adults. Touch accuracy improved significantly from age 3 to 6. Completion time and target acquisition accuracy correlated with finger dexterity, graphomotor and visuospatial skills. — [Children Touch Input Dataset (Vatavu)](https://raduvatavu.usv.ro/projects/ChildrenTouchInput); [dblp record](https://dblp.org/rec/journals/ijmms/VatavuCS15.html)
- The MTAGIC project (Anthony et al., IJHCS 2019) pooled 6 studies with 116 children into 24 design recommendations:
  - Miss rate is affected by age and target size.
  - In one study the miss rate doubled on edge-padded targets, and 99% of misses fell in the "gutter" near the edge. The recommendation is to align targets with the screen edge rather than leave a small gap, and to avoid small targets near edges.
  - "Holdovers" (the finger stays down after hitting the target) came almost entirely from children: 96% of holdovers were by children, and 81% were on the smallest targets. The recommendation is salient visual feedback that the input was accepted.
  - Kids' gestures were recognized less accurately than adults' (34% vs 64%, early 2012 figure).
  — [INIT lab, MTAGIC retrospective](https://init.cise.ufl.edu/2019/03/01/retrospective-on-the-mtagic-projects-5-years-of-studies-of-childrens-touchscreen-interactions-now-published-at-ijhcs/); [Woodward et al. CHI 2016](https://init.cise.ufl.edu/wp-content/uploads/sites/378/2017/05/Woodward-et-al-CHI2016_0.pdf); [MTAGIC CHI presentation](https://init.cise.ufl.edu/2016/05/31/mtagic-chi-presentation)
- Gesture ability by age (secondary summaries of Aziz et al. and Nacher et al.):
  - 2-year-olds can tap and drag. 3-year-olds can also rotate and flick. 4-year-olds can do 7 common gestures without difficulty.
  - Nacher et al. found 2-3-year-olds can do tap, drag, scale and one-finger rotate. Double tap and long press only reached high success with "assisted strategies".
  - Most preschool educational apps only use tap and drag.
  — [Nacher et al., IJHCS (UPV repository)](https://riunet.upv.es/bitstream/handle/10251/64752/IJHCS-Nacher.pdf?sequence=2)
- Hourcade et al. (2003) studied 4-year-olds, 5-year-olds and adults with a mouse. Age significantly affected accuracy, target re-entry and Fitts' index of performance. This is mouse data, not touch. — [UMD DRUM](https://drum.lib.umd.edu/handle/1903/535)
- UX Magazine (practitioner) advises toddler apps to use very few buttons (3-4 at most) with tappable areas as large as possible. — [UX Magazine](https://uxmag.com/?p=1027)

### Inferences
- Concrete rules:
  - The minimum hit area is 20 mm x 20 mm. On a ~10" tablet (about 160 dpi logical, 1 dp ≈ 0.159 mm), that is about 126 dp, so round up to 128-160 dp for primary buttons.
  - The visual can be smaller than the hit area, but at least 96 dp.
  - Leave at least 8-16 dp of non-active space between targets, or make the hit areas meet so there are no dead gaps.
  - Prefer one large primary action per region.
- Put no targets in the 0-24 dp strip along any edge unless they are flush with the edge. Edge-swipe zones also trigger Android system gestures (back/home) on gesture-nav devices.
- Ignore touches from a second simultaneous pointer, or use the first pointer only. Ignore touches whose contact area is very large (likely a palm). On every touch-down, show immediate visual feedback (press scale/colour) to counter holdovers.
- Allowed gestures are single tap and drag with generous drop zones (snap if within ~1.5x target radius), with tap-source then tap-destination as an alternative. Do not require double-tap, long-press, pinch or multi-finger.
- Use landscape on tablets. It matches typical two-hand holding and the published kids apps observed, but I found no study giving numbers on orientation (see Gaps).

### Gaps
- I could not open the full Vatavu 2015 and Anthony 2019 PDFs (HTTP 500). Exact per-age miss rates, per-size results in mm, and the full list of 24 MTAGIC recommendations were not retrieved.
- I found no reliable source with numeric spacing between targets for children, palm-rejection thresholds, or portrait vs landscape preference for ages 3-6.
- Apple HIG has no child-specific target size that I could find. Its general minimum (44 pt) is for adults.

## 2. The "tap once = hear name, tap again within 3-5 s = activate" pattern

### Takeaway
I found no research that tests this exact pattern with preschoolers. The closest analogue is screen-reader explore-by-touch: touch to hear, then double-tap to activate. Research and Google guidance warn that double-tap is hard for under-5s. So the second tap must be a separate, slow, forgiving tap (no quick double-tap needed). The armed state must be strongly visible, with a countdown ring.

### Cited Findings
- Google advises avoiding double-tap for young kids. — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- Nacher et al.: pre-kindergarten children could only do double tap and long press with high success when assisted strategies were used. — [Nacher et al.](https://riunet.upv.es/bitstream/handle/10251/64752/IJHCS-Nacher.pdf?sequence=2)
- MTAGIC: children produce "holdovers", and salient visual feedback of accepted input is recommended. — [INIT lab MTAGIC](https://init.cise.ufl.edu/2019/03/01/retrospective-on-the-mtagic-projects-5-years-of-studies-of-childrens-touchscreen-interactions-now-published-at-ijhcs/)
- Google: kids under 5 can't read and may not know how to turn the sound on. Use sound, visuals and text together for feedback. — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)

### Inferences (design proposal, not research-validated)
- The pattern helps pre-readers learn what an icon means, and it acts as an accidental-tap guard. Its risks:
  - Fast tappers hit twice within less than 300 ms, which activates the button before the name has been heard.
  - Children may not notice that the button is waiting for a second tap.
  - Silent devices break the pattern.
- Proposed rules:
  1. On the first tap, highlight the button with an enlarge + glow + pulse effect and speak the name ("Joacă!").
  2. Draw a shrinking ring around the button for the armed window. The default is 4 s, configurable to 3/4/5/off in the parent area.
  3. Ignore second taps arriving less than ~400-500 ms after the first, or before the TTS has spoken at least the label. This prevents an accidental double-tap from activating the button.
  4. A tap on a different button disarms the first one and arms the new one (moving the "focus"), like TalkBack focus moving.
  5. When the window expires, return quietly to normal with no penalty sound.
  6. Have the voice explicitly teach the gesture in the first sessions ("Mai apasă o dată ca să intri").
  7. Exempt in-game answer choices. During a game, single-tap answers keep the flow; the "name first" pattern suits menus and navigation.
  8. Offer a parent setting to switch to single-tap activation for older or experienced children.
  9. If the media volume is 0, show a visual hint (a speaker icon pulses).
- Analogy: TalkBack's "explore by touch" (touch announces the element, double-tap anywhere activates it) is the well-known precedent. I did not retrieve a citable Android doc in this session, so treat it as background knowledge.

### Gaps
- I found no study on preschoolers using a two-step "preview then confirm" tap, and no data on the best confirmation window length.

## 3. Navigation for non-readers and parental gates

### Takeaway
Use icon + voice navigation with a persistent, always-visible Home button and only 3-4 choices per screen. Add no dead ends. Return quickly to the activity after feedback. Put settings, exits, links and anything that changes data behind an adult-level gate. Apple and Google both describe math or adult-knowledge questions as acceptable. A voice prompt can tell the child to call a parent.

### Cited Findings
- Google: keep navigation visible at all times, use familiar icons (home, back arrow), and avoid text-only buttons. — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- NN/g: reduce navigation steps (e.g., recommend related content so kids don't need to go back to the home page). — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)
- UX Magazine: 3-4 buttons maximum for toddlers. — [UX Magazine](https://uxmag.com/?p=1027)
- Google: use "a challenge that only an adult would know, such as a question" to protect important settings like content and purchasing controls. — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- Apple: a parental gate is an "adult-level task" required before purchases and link-outs. Examples are solving a math problem or answering an adult-knowledge question. For pre-literate kids, consider a voiceover prompt telling them to involve a parent. — [Apple, Parental gates](https://developer.apple.com/app-store/parental-gates/)
- Apple (2014 WWDC slide, as summarized): a parental gate "is not verifiable parental consent". Kids Category apps must keep link-outs, purchases and other distractions behind a parental gate. — [Apple Kids](https://developer.apple.com/kids/); [Mac Observer on 1.3](https://www.macobserver.com/news/app-restrictions-march-3/)
- Google Play Families policy uses the term "adult action" (a mechanism to verify the user is not a child). It is required before children can exchange personal info via social features. The policy does not mandate a specific gate type. — [Google Play Families policy](https://support.google.com/googleplay/android-developer/answer/9893335?hl=en)

### Inferences
- Recommended gate: a math question with numbers above preschool level, given as digits on screen (e.g., "17 + 26 = ?" with 4 large digit choices). Change it on every open. A 3-6-year-old cannot read or do it, while parents find it trivial. Add the spoken line "Cheamă un părinte".
- A "hold for 3 s" gate is weak, because children discover long-presses easily. Use it only combined with a question (e.g., hold 2 s on a corner, then the math gate).
- Navigation structure:
  - Profile picker (avatars), then Home with 3-4 big activity tiles, then the activity.
  - The Home button is always in the same corner. Put it at top-left, flush with the edge.
  - A Repeat-instruction button (speaker/ear icon) sits in the same place on every screen.
  - No modal dead ends: every activity ends on a celebration screen with "Încă o dată" and "Acasă".

### Gaps
- I found no study comparing gate types (hold vs math vs reading) with 3-6-year-olds. Google gives no numeric spec for Families gates.

## 4. Visual design (palette, contrast, typography, animation, characters, gender-inclusive)

### Takeaway
Official guidance only requires visuals that are high quality, age-appropriate and attractive, and "only essential sounds and visuals". I found no research-backed numeric rules for calm palettes or preschool typography in this session. Recommendations below are flagged as inferences.

### Cited Findings
- Teacher Approved criteria:
  - Visuals are high quality, appropriate and attractive for the target age, including animation and art.
  - The interface is easy for the target age to navigate.
  - Content suits the youngest targeted age: no crude humour, scary or violent content.
  - Apps should support "creativity and imagination, learning impact, and positive messages".
  — [Google Play Teacher Approved](https://play.google.com/console/about/programs/teacherapproved/); [Google blog 2022](https://android-developers.googleblog.com/2022/11/helping-kids-and-families-find-high-quality-apps-for-kids.html?m=1)
- Google: "Only use essential sounds and visuals." — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- NN/g: buttons should be large, colourful and clearly distinguishable. — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)
- MTAGIC: interface complexity affected touch mainly through visual salience. Weigh the trade-off between visual salience and response time. — [MTAGIC search summary / INIT lab](https://init.cise.ufl.edu/2019/03/01/retrospective-on-the-mtagic-projects-5-years-of-studies-of-childrens-touchscreen-interactions-now-published-at-ijhcs/)

### Inferences
- Palette:
  - Use a soft, desaturated base (cream/pastel backgrounds) with 1-2 saturated accent colours reserved for interactive elements. Interactive = saturated, decoration = muted, which makes tappability readable without text.
  - Keep a 3:1 contrast minimum for icons/graphics against the background (WCAG non-text), 4.5:1 for any text.
  - Don't use colour alone to carry meaning. Pair it with shape, icon or voice.
- Typography (for parent screens and letter games):
  - Use a rounded sans with single-storey "a" and "g" and a large x-height, e.g. Andika (SIL, designed for literacy, supports Romanian ă â î ș ț with comma-below).
  - Use at least 24-32 sp for any child-facing text.
- Animation:
  - Use 200-400 ms for UI transitions and at most one moving attention-getter at a time.
  - Pause idle animations while the voice speaks.
  - Avoid flashing (WCAG: no more than 3 flashes per second).
- Characters and gender inclusion:
  - "Doamna educatoare" is the narrator-guide. A neutral mascot (animal/creature) works better than a gendered child character.
  - Let each child pick their own avatar (animal) and favourite colour from the full palette, with no pink-for-girls / blue-for-boys default.
  - Use a gender-neutral greeting, or let the parent set the grammatical gender in the profile for Romanian adjective agreement ("Bravo, ești isteț/isteață!"). Better, phrase praise neutrally ("Bravo! Ai reușit!").

### Gaps
- No citable research was found in this session on calm vs stimulating palettes, preschool font legibility (single-storey a/g), or gender-neutral colour effects. These need a follow-up search (e.g., Joan Ganz Cooney Center, Sesame Workshop).

## 5. Feedback, motivation, rewards, avoiding dark patterns, session end

### Takeaway
Give immediate positive audio + visual feedback, and give wrong-answer hints without text and without punishment. Use rewards (stickers, album) tied to completion, not to time spent. Avoid every manipulative pattern Radesky et al. found in about 80% of preschool apps: parasocial pressure, fabricated time pressure, navigation lures. Streaks and countdowns count as time pressure.

### Cited Findings
- Google:
  - Give positive audio and visual feedback after actions and let kids return to the activity quickly.
  - For wrong answers use visual hints (arrows, highlights, pulses), not text.
  - Reward task completion with visuals, animation and sound.
  — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)
- Radesky et al. (JAMA Network Open, 2022) studied 160 children aged 3-5 and 133 apps:
  - About 4 in 5 apps had manipulative design features, including parasocial relationship pressure (a character pressuring the child to keep playing or buy), fabricated time pressure, and navigation tactics/lures.
  - Only 20% had none.
  - Nearly 99% of children encountered at least one.
  — [PMC9206186](https://pmc.ncbi.nlm.nih.gov/articles/PMC9206186/); [Michigan Medicine summary](https://michiganmedicine.org/health-lab/design-tricks-commonly-used-monetize-young-childrens-app-use)
- Google Play Families: monetization must not be deceptive or "designed in a way that will result in inadvertent clicks from child users". — [Google Play Families policy](https://support.google.com/googleplay/android-developer/answer/9893335?hl=en)

### Inferences
- Praise wording:
  - Praise effort and process, specifically ("Ai numărat toate merele!", "Ai încercat din nou, bravo!"). Avoid identity praise ("ești deștept").
  - On errors: "Hai să mai încercăm" plus a visual hint. No buzzer and no lost lives.
- Rewards:
  - Give a sticker for an album per completed activity, with no loss mechanics.
  - Do not show a streak counter: a lost streak works as guilt/time pressure and is a known manipulative pattern for 3-5s.
  - If any daily element exists, make it non-punitive ("Bună dimineața, azi avem o surpriză").
- The educatoare voice must never plead to keep playing ("Nu pleca!"). That is parasocial pressure.
- Session end and time limits:
  - The parent sets a session length (e.g., 10/15/20 min, default off or 15).
  - Near the end, the voice announces "Încă un joc și facem pauză", finishes the current activity, then shows a calm goodbye screen with the sticker earned.
  - Never cut off mid-activity.

### Gaps
- I did not retrieve AAP/WHO screen-time numbers or research on streaks specifically for preschoolers in this session.

## 6. Audio design (voice rate/pitch, repeat, music)

### Takeaway
Evidence on ideal speech rate for preschoolers is thin. Slowing from about 5.0 to about 3.4 syllables/s helped off-line comprehension but hurt on-line processing. Use slightly slow, clear speech with pauses rather than very slow speech. Always provide a repeat button, and keep music well under the voice.

### Cited Findings
- Haake et al. (2014, Lund) tested preschoolers on TROG-2. Normal examiner rate was about 5.0 syllables/s and the slowed rate about 3.4. Slow speech hampered on-line comprehension but facilitated off-line comprehension. — [Lund University](https://lup.lub.lu.se/search/files/2053614/4279978.pdf)
- Hull (Wichita State audiologist, practitioner claim, not peer-reviewed) says children from preschool to third grade process speech accurately at about 120 words/min. — [WSU news](https://wichita.edu/about/wsunews/archive/index.php?nid=3349)
- Google: kids under 5 may not know how to turn sound on. Combine sound with visuals. — [Google, Designing engaging apps](https://developers.google.com/building-for-kids/designing-engaging-apps)

### Inferences
- With Android TTS (`flutter_tts`), set speech rate about 0.85-0.9x of the default and pitch about 1.05-1.1. Insert 300-500 ms pauses between sentences. Keep instructions to 1 short sentence (≤ 8-10 words).
- Use a Repeat button (ear/speaker icon) on every screen. Replay the last instruction after about 8-10 s of inactivity, at most twice, then stay silent.
- Background music:
  - Off by default during instructions, or ducked to roughly -15 to -20 dB below the voice (audio ducking).
  - Separate parent toggles for music and effects.
- Pre-generate and cache key phrases if the device TTS Romanian voice is missing. Check that a ro-RO voice is installed on first run and guide the parent if it isn't.

### Gaps
- I found no peer-reviewed words-per-minute target or study on TTS voice pitch for 3-6-year-olds.

## 7. Compliance: GDPR (Romania), COPPA, Google Play Families, APK-only distribution

### Takeaway
If the app processes nothing off-device (no network, ads, analytics or crash reporting) and keeps only a name + age locally, the developer collects no personal data in the GDPR/COPPA sense in practice. The data never leaves the device or reaches the developer. Still:
- On Google Play, the Families policy applies: a privacy policy is mandatory, plus an accurate Data safety form ("no data collected"), target-age declaration, no location permission and no AD_ID.
- With GitHub-APK-only distribution, Play rules don't apply. A short privacy statement in the README / in-app parent area is still good practice.

### Cited Findings
- GDPR Art. 8: consent of a child for information society services is lawful from 16. Member states may lower it, not below 13. — [GDPR Art. 8 (RO)](https://gdpr-text.com/ro/read/article-8)
- Romania's threshold is 16 (no lowering). — [Bird & Bird, Children in the Digital World: Romania](https://childreninthedigitalworld.twobirds.com/home/romania); [White & Case GDPR guide Romania](https://www.whitecase.com/insight-our-thinking/gdpr-guide-national-implementation-romania); [FRA mapping](https://fra.europa.eu/en/publication/2017/mapping-minimum-age-requirements-concerning-rights-child-eu/consent-use-data-children)
- Conflicting source: a search summary of an EU TRIS notification (Sept 2025) described the current Romanian limit as 13, with a proposal to raise it to 15. The PDF was unreadable. This conflicts with the law-firm sources above. — [TRIS notification 27273](https://technical-regulation-information-system.ec.europa.eu/ro/notification/27273/print)
- Romania's draft "Legea Majoratului Online": the Senate approved it on 6 Oct 2025, and it went to the Chamber of Deputies. Under it:
  - Under-16s may access online services and create accounts only with verifiable parental consent.
  - "Online services" is broad (including online games and mobile apps).
  - ANCOM would enforce, with fines of 0.1-0.4% of turnover.
  - Enactment status was not confirmed.
  — [CMS legal update](https://cms.law/en/rou/legal-updates/romania-approves-draft-law-creating-stricter-rules-for-protecting-children-online)
- Law 190/2018 implements the GDPR in Romania (national ID numbers, health/genetic/biometric data, etc.). Sources list no age derogation. — [CMS expert guide Romania](https://cms.law/en/int/expert-guides/cms-expert-guide-to-data-protection-and-cyber-security-laws/romania); [Legea 190/2018 text](https://legislatie.just.ro/Public/DetaliiDocumentAfis/220052)
- COPPA (US): the amended Rule was published 22 Apr 2025, effective 23 Jun 2025, with a compliance deadline of 22 Apr 2026. It adds:
  - separate verifiable parental consent for disclosure to third parties for targeted ads,
  - a written information security program,
  - a "mixed audience" definition.
  — [Federal Register 2025-05904](https://www.federalregister.gov/documents/2025/04/22/2025-05904/childrens-online-privacy-protection-rule); [Hunton](https://www.hunton.com/privacy-and-cybersecurity-law-blog/coppa-rule-amendment-compliance-deadline-approaches)
- Google Play Families policy:
  - "Apps must have a privacy policy that accurately reflects data collection and handling practices."
  - Disclose any collection of personal info from children, including via SDKs.
  - Apps solely targeting children must not transmit AAID, SIM serial, Build serial, BSSID, MAC, SSID, IMEI or IMSI. They must not request location permission or the device phone number. They should not request the AD_ID permission when targeting API 33+.
  - They must not include APIs/SDKs not approved for child-directed services.
  - Target audience must be declared in Play Console. Misrepresentation leads to removal.
  - The app and its SDKs must comply with COPPA, GDPR and other laws.
  - Changes effective Aug 2026: anonymous chat apps are banned from targeting kids, and all apps must meet the latest target API by 31 Aug 2026.
  — [Google Play Families policy](https://support.google.com/googleplay/android-developer/answer/9893335?hl=en); [Updated policies](https://support.google.com/googleplay/android-developer/answer/17134731?hl=en)
- Teacher Approved: any Families-compliant app can opt in to be rated, but inclusion is not guaranteed. Ratings cover age-appropriateness, quality of experience, enrichment and delight. — [Teacher Approved](https://play.google.com/console/about/programs/teacherapproved/)
- Apple (for reference): kids apps should not transmit PII or device info to third parties without parental consent, and need parental gates for link-outs and purchases. — [Apple Parental gates / Kids](https://developer.apple.com/app-store/parental-gates/)

### Inferences (compliance checklist for Jocul Carlei)
1. Data minimisation:
   - Store only a nickname/first name (or just an avatar) and age or age band, locally (SharedPreferences/SQLite in app-private storage).
   - No photos, no voice recording, no birthdate.
   - Delete-profile and delete-all buttons sit behind the parental gate.
2. Leave out the INTERNET permission entirely in the release manifest. Flutter adds it only in debug/profile manifests by default; verify the merged manifest. This proves "no network" technically and simplifies Data safety to "No data collected / No data shared".
   - Conflict with the existing project pattern: the other apps self-update from GitHub. A self-updater needs INTERNET plus a link-out. If kept, put it behind the parental gate, run it only from the parent area, send no identifiers, and disclose it in the privacy note.
3. No ads, analytics, Firebase, crash reporters or AD_ID permission. Check transitive dependencies (some plugins pull in play-services-ads-identifier).
4. Privacy policy:
   - Mandatory if published on Play (Families). Host it on a public URL, e.g. a GitHub Pages page or the repo README.
   - It should say, in Romanian + English: "Aplicația nu colectează, nu transmite și nu partajează date. Numele și vârsta profilului rămân doar pe tabletă și se șterg odată cu aplicația."
   - For APK-only distribution it is not store-required, but keep the same text in the README and the parent area.
5. GDPR: the developer receives no data, so there is no processing by the developer. The parent processes the child's name on their own device (household exemption, Art. 2(2)(c), likely). So no Art. 8 consent flow is needed. Still, set up profiles in the parent-gated area, so a parent is the one who enters the data.
6. COPPA: with no collection or transmission of personal info, the US operator obligations are not triggered. It is only relevant if distributed on Play in the US anyway.
7. Romania's draft online-majority law targets account creation for online services. An offline app with local profiles likely falls outside it, but re-check if it is enacted.
8. On Play:
   - Target audience "Ages 5 and under" + "6-8" only if truly designed for both.
   - IARC rating questionnaire, Data safety form, Families policy self-declaration, then an optional Teacher Approved opt-in.
   - Meet the target API level required by 31 Aug 2026.
9. Behind the parental gate: settings, profile management, about/privacy, updates, any external link (GitHub, e-mail), and exit/unpin instructions.

### Gaps
- I could not read the Law 190/2018 text directly to confirm it contains no Art. 8 provision. The 16 vs 13 conflict (TRIS summary) is unresolved, though 3 independent law-firm/FRA sources say 16. For an offline app it is largely moot.
- I did not confirm whether Romania's "Legea Majoratului Online" was enacted by Dec 2026.
- I did not check the Play policy wording for apps that collect zero data (whether a privacy policy URL is still mandatory). The policy states it generically for all Families apps, so assume yes.

## 8. Android tablet specifics: keeping kids inside the app

### Takeaway
A normal app cannot force true kiosk mode. Full lock task mode needs a device-owner/DPC allowlist. Without one, calling `startLockTask()` enters user-confirmable screen pinning, which the user can leave with a system gesture (Back + Overview, or a gesture-nav hold). Combine screen pinning (prompted from the parent area) with immersive sticky full screen and back-button interception for in-app navigation.

### Cited Findings
- Lock task mode is a kiosk-like mode in which users can't see notifications, open non-allowlisted apps or go home. Apps are allowlisted via `DevicePolicyManager.setLockTaskPackages()` by a device policy controller. Calling `startLockTask()` on a non-allowlisted package puts the activity into screen pinning instead. An activity can declare `android:lockTaskMode="if_whitelisted"`. Don't start lock task while the device is locked. — [Android Developers, Lock task mode](https://developer.android.com/work/dpc/dedicated-devices/lock-task-mode)
- Flutter plugin `screen_pinning` wraps app pinning / lock task and immersive mode (third-party). — [pub.dev screen_pinning](https://pub.dev/packages/screen_pinning)
- NN/g: a child's hand crossing the screen triggered unintended changes, so keep gesture zones apart from controls. — [NN/g](https://www.nngroup.com/articles/children-ux-physical-development/)

### Inferences
- Implementation for Jocul Carlei:
  1. Use `SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky)` in child mode to hide status and nav bars. Edge swipes then only reveal the bars temporarily and need a second gesture.
  2. Use `PopScope(canPop: false)` on child screens, and map system Back to "go to Home screen" in-app, never exit.
  3. Offer a parent-gated "Blochează în aplicație" toggle that calls `startLockTask()` (screen pinning, with a system confirmation the parent approves) and shows a short illustrated guide to enabling Settings > Security > App pinning (and "Ask for PIN before unpinning").
  4. Lock the orientation to landscape and keep the screen on during activities (`wakelock_plus`).
  5. Keep tappable controls out of the outer ~24-32 dp edges to avoid clashing with system gesture regions. Optionally declare `systemGestureExclusionRects` for in-game drag areas near edges (Android limits these to 200 dp per edge).
  6. Exiting the app requires the parental gate (an "Ieșire" button in the parent area).
- Android has no public-app API for palm rejection. Approximate it in Flutter by ignoring multi-pointer events and large touch-major sizes.

### Gaps
- I did not retrieve the official Android immersive-mode page or the gesture-exclusion limit page in this session. The 200 dp per edge figure is from background knowledge and should be verified on developer.android.com ("Gesture navigation: handling app conflicts").
