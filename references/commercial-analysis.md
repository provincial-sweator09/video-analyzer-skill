# Reverse Engineering Product Features from Video Commercials Using Kansei and Sensory Engineering

Kansei engineering connects a desired feeling to a product attribute that can be designed and tested. A commercial supplies images and a finished soundtrack. Touch, smell, taste, weight and mechanical resistance remain hypotheses until there is separate evidence. Start with what viewers can see or hear, identify alternative explanations and propose a measurement that could disprove the interpretation.

## 1. Filter out post-production illusion

- **Foley and mixing.** Time a clunk, click or crunch against contact. Check whether it repeats exactly, continues across cuts or coincides with percussion. Added effects, equalization and compression can change apparent impact. Without a raw recording or isolated track, describe the mixed sound and keep its origin open.
- **Lighting and grading.** Follow a reflection across angles. Soft studio lights, macro optics, color grading and condensation can change perceived gloss, temperature and texture. Slow motion can make a liquid look viscous. Check real samples under controlled light before attributing finish or density.
- **Speed and continuity.** Locate cuts, time ramps, camera moves and animation. Look for a continuous view with a known time base and scale before estimating displacement or deceleration.
- **Choreography.** Check grip tension, wrist angle, support points and recoil. Acting, hidden supports and compositing can simulate effort. With animated hands or no handling, mark grip assessment inapplicable. Never calculate weight or balance from posture alone.

## 2. Translate across senses

Cross-modal correspondence describes how a cue in one sense shapes expectations in another. Record a competing explanation for each proposed property.

| Channel | Candidate reading | Alternative and discriminating check |
|---|---|---|
| Sight to touch | A sharp highlight may suggest a polished surface. Diffuse light can suggest a soft microtexture. | Change light size and viewing angle. Measure gloss, surface roughness ($R_a$ in µm), hardness and friction separately. A glossy coating can be tacky. |
| Sound to mechanics | A hollow click might suggest a thin shell. A short, muted thud might suggest damping. | Geometry, mounting and microphone position also shape resonance. Record identical actuations at fixed distance and compare peak frequency (Hz), decay (ms) and measured clearance. |
| Motion to force | Controlled closure could involve a damper, spring or magnetic catch. | Check the edit and external hand force. Measure force versus travel (N versus mm), torque versus angle or speed under known load. Several mechanisms can produce the same motion. |
| Sight or sound to flavor and aroma | A cracking crust, visible bubbles or rising steam can suggest freshness. | Check the sample at matched temperature and age. Combine instrument readings with blind ratings of crispness, fizz or aroma. |

## 3. Work backward from the emotional response

1. Review muted images and audio alone independently before combining notes. Record three to five descriptors per available channel, then select three target feelings and identify any conflict between channels. Respect visual-only requests. A transcript alone supports language analysis, not an assessment of timbre.
2. Find a brief interaction, often one to three seconds, where the product delivers the emotional payoff. Inspect adjacent frames and align them with sound. If no interaction is visible, record the strongest indirect cue and the missing evidence. Avoid inventing a moment.
3. Connect each desired feeling to a falsifiable property. For handling, consider dimensions, mass, center of gravity and actuation force. For digital features, consider latency, error rates and task completion. For food, consider texture, flavor timing and storage conditions. Use relevant units. Leave unknown values open.
4. Distinguish **Observed** cues, **Inferred** hypotheses, **Manufacturer-confirmed** specifications and **Experimentally validated** findings. Cite the source, model, market and conditions for confirmations or test results. A published claim establishes what the maker says. An independent test supports only the outcome and conditions it measured.
5. Rate confidence in the **specific property**, with a reason in every row. **High** requires matching documentation or direct measurement for that property. **Medium** needs converging cues with a credible alternative still open. **Low** fits staged, single-channel or ambiguous cues. Use *unknown* when the evidence cannot constrain a property. A clear image of a magnetic attachment does not establish its pull force. Keep measured values, manufacturer ratings and proposed targets distinct.

## 4. Validate without the physical product

Build a benchmark kit using an existing close match and a contrasting sample. Match size, use conditions and recording setup. Record units, repetitions and spread. Ranges from substitutes describe those substitutes alone.

For a blind video panel, randomize masked clips, control duration and volume, and separate visual-only, audio-only and combined conditions. Record participants, remaining brand cues, anchors on an opposing-adjective scale and uncertainty. Ask what viewers expect to feel. In a separate physical trial, test whether users actually feel it. Define a decision rule before collecting responses. Report unrun studies as proposed and never populate them with invented feedback.

## Reusable Commercial Analysis Template

Use these five sections for each commercial. Replace prompts with findings. Check a box when the specified review was performed and give its result. Leave skipped or inapplicable items unchecked and explain why. Retain the evidence timeline, buyer interpretation, source checks, validation and applicable comparisons after the template.

### 1. Commercial Metadata

- **Brand & Product Name** — …
- **Product Category** — …
- **Video Source / URL** — linked cut, uploader if known, sampling method and limitations
- **Commercial Duration** — …
- **Target Audience / Persona** — distinguish inferred audience from documented targeting
- **Core Value Proposition** — functional benefit and emotional payoff, indicating which leads

### 2. Post-Production Audit Checklist

- [ ] **Audio Check** — interaction timing, music, possible Foley and isolation limits
- [ ] **Lighting & Color Check** — reflection, grading, optics and implications for finish
- [ ] **Speed & Motion Check** — cuts, animation, time changes and continuity
- [ ] **Actor Grip Check** — support, wrist position, tension and recoil

### 3. Kansei Extraction (Emotional & Sensory Profile)

- **Visual-Only Impression** — three to five descriptors from the muted pass
- **Audio-Only Impression** — three to five descriptors from listening alone, or state why unavailable
- **Primary Target Kansei Words** — three feelings supported by the strongest moments

### 4. Cross-Modal Feature Mapping Table

| Timestamp | Hero Interaction | Observed Audio-Visual Cue | Target Kansei Word | Inferred Physical / Engineering Spec | Confidence and reason |
|---|---|---|---|---|---|
| mm:ss–mm:ss | Identify action or missing interaction | Separate visible and audible evidence | One target | Label hypothesis, unit and supporting source if available | High, Medium or Low with alternative explanation |

### 5. Surrogate Validation & Next Steps

- **Physical Benchmark Items to Source** — comparable products, contrasting control and conditions
- **Key Engineering Hypotheses to Test** — prioritize two or three parameters, measurement method and proposed decision criteria
- **Blind Panel Test Notes** — actual feedback with protocol and sample size, or explicit unrun status with proposed masked clips, scales and comparison
