# S7NS Pirate Saga: Manual Handoff (as of Act 38 delivered, Act 39 planned)

## Where things stand
- Acts 23-38 are written and rendered. The Act 39 plan and its Venice prompts are in /act39.
- Act numbering: new act = old outline act - 3, through Act 38 (old 41, Dopinder).
- Kaze ruling (Dec 6): Nick Heisler moves up to Act 39 as its one crossover. Every later roadmap slot shifts back one, starting with Austin Powers & co in Act 40. Nick is an ADULT.
- Act 38 end state: Leatherwing boarded the ship at sea and took the raid loot (coin, till, brandy). He logged the Sins' names in his book, took a fold of the cock-sail, and will be back for the ship. Jones has the Manson strongbox, still shut, and is hanging farther back. Dopinder came and left without joining. Flapjack and K'nuckles left alive and did not join.
- Still UNSET (don't decide without Kaze): what's in the box, what's in Jones's chest, the mermaid's name, Bee Moo's boots. Denise stays offstage. Daniel stays dead. Greg is visible to everyone and they ignore him on purpose (never call him invisible).

## Act 39 locked beat (Kaze)
Mickey Mouse hunts Nick, believing Nick stole his laugh. Nick says "Fuck you bitch," kills him, and cuts off the ears. He PUTS ON the Mickey ears hat (no sewing) and renames himself Nicky Mouse. He takes the Mickey Mouse Clubhouse and turns it into the Nicky Mouse Clubhouse, and from then on he laughs like Mickey. Before that he has his own "ho! ho!" laugh, which runs until he gasps.
See act39/plan.md (beats + flags) and act39/nick_lore.md (his full lore with sources).
Adult-Nick edit is applied in plan, rw_parts and tag pass v10.

## Standing content orders
- "Grimy unhinged chaos": wall-to-wall profanity, plus racist and homophobic jokes in character. Deadpool narrates as a full degenerate, with Ryan Reynolds fidelity (rewinds, freeze-frames, MAXIMUM EFFORT, budget/writer roasts, fourth-wall asides).
- Violence, comedy and sexual humor are EVEN, each turned up to the max. Sex is adults only; kids (Flapjack, Lavagirl, Clementine) are protected.
- Kah-zay: talks like a Chiraq hoodrat and uses "nigga" heavily, plus "on foenem", "opps", "type shit", "no cap". He kills civilians, and Frank Castle is his only exception.
- Word rule: in new dialogue only Kaze and Ruckus say "nigga", plus the locked Nig Bird and Wheezy lines. Ruckus never says "colored".
- Chris = Theo Von. Catfish Billy = Tahm Kench (deep oily Southern gentleman).
- Dana and Mana are benched. Robert is dead.
- Justin Roiland feel (stammering, improv, self-interrupting) but NO burps.
- Small cast, ONE main crossover per act, and every first appearance gets a vivid Deadpool intro. The JackOff crew (Sins + Toy Story) is the A-plot. Bee Moo/Jones gets 30% or less.
- Title rule: Kaze mangles "Captain Moose Knuckle Menace Man", and Chris answers to it anyway.
- Don't repeat shapes from recent acts: refused job, stolen-box chase, shore raid, crossover used as a distraction for a grab.

## Workflow per act (no waiting for okays)
1. PLAN: Write a beat sheet, act39/plan.md style. Pick up the last act's hook, pick a new engine, and write the sex beats into the sheet itself.
2. WRITE in Venice.ai:
   - Use Classic Chat at venice.ai/chat/classic, NOT Agentic.
   - Model: DeepSeek V4.1 Flash Uncensored.
   - Custom Instructions "Pirate Saga Master Handoff" must be ON. Paste MASTER_HANDOFF_PROMPT.md there if you're starting fresh.
   - ONE fresh chat per act. Paste rw_part1, wait for the full reply, then part2, then part3.
   - Save each reply. Target about 1,800 spoken words per part, in same-line format: `Deadpool (style: "..."): line`.
Every spoken block, including Wade's narration and one-word replies, must carry a 2-6 word delivery style and at least one approved inline expression or pause cue. One speaker per line. Place the cue where the breath catches, the thought turns or the punchline needs a beat. Use at most two cues per sentence and never stack them. Let Wade confide, interrupt himself, rush through chaos or drop to deadpan as the words warrant. Keep profanity, punchlines and locked wording intact.

Read the spoken words alone, with the labels, styles and cues hidden. Can a first-time listener tell who speaks next, where they are, and what just happened? Have Wade identify the next character he voices by name and a specific gesture before the voice changes. Wade narrates his own actions in first person ("I point at the deck") and speaks his replies directly ("See."). The Deadpool style prefix is silent. Other characters can call him Wade. When action changes hands, name who did what to whom and give the audible result. At a cut or rewind, use Wade's spoken words to locate us in time and place, then reconnect us to the interrupted action on return. Resolve an ambiguous "he" or "they" where the listener would lose track.

Before delivery, check every spoken line for the styled prefix, an allowed cue, and one speaker. Compare the beginning, joins and ending against the full input for skipped or repeated blocks. During a tag-only repair preserve the spoken words and their order. Flag any attribution that would require new narration separately from the render script.

3. AUDIT (do it yourself): strip the ``` fences and rejoin any speaker blocks split across two lines. Check the hard rules (Kah-zay's voice, sex at parity, word rule, no burps, open items unset).
   - Length: 5,000-5,600 spoken words, which is about 30-33 min at ~170 wpm. Trim filler if it's long.
   - If sex or Kah-zay is weak, ask Venice for a punch-up of just those blocks in a fresh chat.
4. TAG PASS in Google AI Studio:
   - Settings: model gemini-4-hydrogen, safety all Block none, Grounding off.
   - Split the script into chunks of at most 7,000 chars, cut at scene seams. Use a FRESH chat per chunk.
   - Prompt = the contents of tagpass/AIStudio_tagpass_instructions_v10.txt, then a blank line, then the chunk. Click Run (pressing Enter can submit early).
   - The tag pass may only change style tags, expressions and CAPS. Dialogue must stay word-for-word.
5. TTS in AI Studio (Generate speech):
   - Model: Gemini 3.8 Flash TTS. Single speaker, voice Puck, temperature 1.
   - Style = the exact text of style_puck_v2.txt.
   - Paste up to about 14,000 chars per render (split the act into A/B/C/D at scene seams). Click Run once and never press Stop. Download each WAV.
   - Expect about 20-22 chars per second of audio.
   - If you hit a quota limit, switch Google accounts. Never create API keys or touch billing.
6. POST: run `bash proc_rw.sh NN "A B C"` with the files saved as actNN/ActNN_A_raw.wav etc. Edit the cd path at the top of the script for your machine; it needs ffmpeg.
   - The chain is: dynamic de-esser at 6.5k, then dynaudnorm, then loudnorm -16 LUFS / -1.5 TP, then 24 kHz mono MP3 at 96k.
   - The manual ffmpeg line is in the script.

## Roadmap after Act 39 (shifted per Kaze's Nick ruling)
- 40 Austin Powers/Goldmember/Fat Bastard/Mini-Me
- 41 Jonah Hill Blob
- 42 Mystique
- 43 Fogell
- 44 Negasonic (Deadpool film #2)
- 45 Michael Cera Batman + Alfred
- 46 Napoleon Spider-Man + Pedro Wolverine
- 47 Depp Cyclops
- 48 Koko/Harambe/Jane Goodall
- 49 Rugrats
- 50 Colossus (#3)
- 51 Teen Titans
- 52 Kung Fu Panda
- 53 Gambit (#4)
- 54 Saitama
- 55 James Franco
- 56+ Hawai'i (needs a Mana ruling first; Dana and Mana are benched but are in the Naha Rock beat)

Full details are in MASTER_HANDOFF_PROMPT.md, Section 7 (it still shows the OLD numbering).
