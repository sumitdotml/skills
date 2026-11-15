---
name: learning-diagrams
description: House style and workflow for learning diagrams and visual explanations, drawn as editable objects in Figma or FigJam. Use whenever the user asks to draw, sketch, illustrate, diagram, visualize, redraw, restyle or review a diagram that explains how something works (inference engines, GPUs, or any other topic being studied), and whenever a learning board in Figma is being created or changed, even if the user does not mention a skill or a style.
---

# Learning diagrams

The user learns by reading a diagram before reading the code. A diagram here has to do two jobs at once: make the idea easy to understand, and be pleasant enough to want to look at. Neither is traded for the other. A clear diagram that looks dull fails, and a pretty one that misleads fails worse.

This skill holds a look that was approved on 2026-11-15, after an earlier attempt was rejected as "jumbled" with "no symmetry or systematic layout". It also holds the working method that got there.

## 1. Before drawing

1. Use the `bro` and `writing-style` skills when they are installed. Every word on the board follows them.
2. Read the project's `AGENTS.md` and the local diagram-location file it names (for example `FIGMA.local.md`). That file records the Figma folder, the files, the node IDs and any live style reference, so nothing has to be asked for twice. If the project has none, see section 7.
3. Look at both pictures in `references/` with an image-capable read. `style-reference.png` is the small approved sample. `overview-example.png` is a full three-panel diagram in that look. Aim for a result that could sit beside them.
4. Read the code or document the diagram explains. A wrong picture is the worst clarity failure, so every claim on the board is checked against a pinned source first.

## 2. The look

| Thing | Value | Why |
| --- | --- | --- |
| Paper | white `#FFFFFF` | highest text contrast, and the yellow stands out most |
| Main text and strokes | `#1E1E1E` | |
| Captions, row labels, numbers | `#444444` | quieter than labels, still easy to read |
| Names inside objects, numbers, code names | JetBrains Mono (Medium inside objects, Regular elsewhere) | marks "a thing in the system" |
| Titles, captions, row labels, arrow labels | IBM Plex Sans (SemiBold for titles and request names) | marks "words explaining the system" |
| Handwritten side notes | Kalam, brown-red `#9A3412`, with arrows in the same color | reads as a separate teacher's layer |
| Sizes | 32 board title, 24 panel title, 20 labels inside objects and lead sentences, 16 everything else, Kalam at 22 | each step is about 1.25 times the last; nothing below 16 |

Shapes and colors each carry one meaning. Keep the meaning fixed across a diagram and across diagrams on the same topic.

| Drawing | Meaning |
| --- | --- |
| Square card, 96×64, white | a token from the prompt |
| Square card, yellow `#FFE08A` | a generated token |
| Row of cards with an 8px gap | one request |
| Rounded box, 2px stroke | a part of the engine (scheduler, model runner) |
| Dashed outline, no fill | picked this step |
| Grey chip `#ECECEC`, monospace | a code name such as `max_num_seqs = 2` |
| Brown-red underline beneath cards | the span being pointed at, such as "what the model reads" |
| `␣` (U+2423) in grey `#555555` | a space that is part of a token, always explained by a note the first time |

The meanings above come from inference diagrams. For another topic, keep the same visual language (cards for data, rounded boxes for components, yellow for what is new, dashed for what is selected) and write the new meanings into the legend.

Blue is reserved for memory (KV cache, blocks). Do not use it for anything else. If a new meaning needs a new color, add it to the legend and to this table.

Arrows are attached to the shapes they join, so they follow when a shape moves, as in Excalidraw. Arrows from handwritten notes stop about 10px short of their target; an arrowhead touching the shape reads as a collision.

## 3. Layout

- **One vocabulary.** Pick the object that carries the idea and reuse it at one size everywhere. In the overview, a request is always a row of token cards. Drawing the same thing at two sizes, or as a box in one place and a word in another, is what made the rejected version feel unsystematic.
- **Panels.** Split the explanation into numbered panels. Each panel starts the same way: a title, then one plain sentence that says what the panel shows, then the drawing. Panels are nested sections, so dragging one moves its contents.
- **Drawing over prose.** The drawing carries the idea. Keep sentences out of boxes. A panel gets one caption sentence and a few short notes. If a panel needs a paragraph, the drawing is not doing its job yet.
- **Name every number.** Label rows such as "position" and "token ID" in plain text. A bare number beside a card is a puzzle.
- **Grid.** Positions and sizes are multiples of 8. Shared left edges, shared card size and equal gaps are where the calm comes from.
- **Reading order.** Left to right, then top to bottom. Avoid long return arrows. To show repetition, draw the same row again one step later so growth is visible, and keep any loop small.
- **Legend and sources.** End the board with a legend for every shape and color used, then one or two lines stating the simplifications and the exact source lines checked.

## 4. Words on the board

- Plain everyday words. Say "yellow", not "amber". "The space belongs to the token" did not land; "␣ means a space. The space is part of this token." did.
- Define a term where it first appears, in the caption or a note.
- Keep every caveat. Made-up values are labelled as made up. Assumptions go in the bottom line.
- Sentence case. No decorative punctuation. Avoid a bare digit in Kalam ("step 1" reads as "step I"); write "the first step".
- The user writes their own walkthrough and notes. The diagram can end with a question to trace in the code, asked in chat, not answered for them.

## 5. Building it in FigJam

Paste `references/figjam-helpers.js` at the top of the `use_figma` code. It defines the colors, fonts, sizes and the building blocks (`card`, `row`, `engine`, `chip`, `picked`, `note`, `penArrow`, `underline`, `panel`, `head`) and ends with a worked example. Follow the Figma plugin's own skills for tool rules.

The helpers are for FigJam. For another destination, such as an SVG or a web page, keep the same values and meanings from section 2 and rebuild the blocks there.

Things that cost time before:

- `get_screenshot` returned stale pictures after edits. Review with `await node.screenshot({ scale: 1 })` inside `use_figma`. Check each panel at full size; a whole-board render at reduced scale hides small marks.
- A connector endpoint `position` is in pixels from the node's top-left corner, not a 0 to 1 fraction.
- A screenshot taken in the same `use_figma` call that created a `␣` can show the mark blank. Build in one call and render in the next before judging it.
- Text does not wrap unless it has a fixed width. Give captions near a panel edge a width, then check they stay inside.
- Shapes do not grow to fit their text, and a rounded box cuts long text off with "…". The `engine` and `chip` helpers size themselves from the label length; still check long names in the render.
- Create a dashed "picked" outline before the cards it surrounds, so it sits behind them.

Before calling it ready, look at the render for: text running past an edge, overlapping labels, arrows crossing numbers, arrowheads touching shapes, anything smaller than 16, a shape or color used with two meanings, and a caption that wraps differently from its neighbor.

## 6. Working with the user

- Never overwrite a drawing the user has seen. Build the new version in a new section beside it, then hide the old one (hidden, not deleted) once the new one is approved.
- When changing the look, show a small sample first, with one thing changed at a time. Three quick samples settled the current style faster than one big redraw would have.
- When the user says "you be the judge", decide and show the result. Offer a side-by-side only for a real taste question such as background or the space mark, and keep the options on the board labelled.
- After creating, moving, renaming or hiding anything, update the project's local diagram-location file.

## 7. The local diagram-location file

A project that has diagrams keeps one small local file, such as `FIGMA.local.md` at the project root, that says where they live. With it, any agent can open the right board straight away. Without it, each session starts by asking the user for links.

- **If the file exists,** read it before anything else, trust it over memory, and do not ask the user for links it already holds.
- **If it does not exist,** ask the user before creating it. Say what it will contain and that it stays on this machine. Create it only after a yes, starting from `references/diagram-locations-template.md`.
- **Keep it out of git.** It holds account links and IDs. With the user's yes, add its name to `.gitignore`, and check `git status` to confirm it is ignored. Shared files such as `AGENTS.md` may name the file but never copy links or IDs out of it.
- **Keep it current.** Update it in the same turn as any change on the board: a new file or section, a rename, a move, something hidden, a style decision, or a rendering pitfall worth remembering.
- **Record state, not history.** Say what is visible, what is hidden and why, what is awaiting the user's review, and which section to revise next.

## 8. What went wrong the first time

The rejected version is worth remembering because each fault is easy to repeat: nine font sizes, five of them between 19 and 24; boxes in five widths and seven heights; the same token drawn at two sizes; blue meaning both "generated" and "chosen"; fourteen arrows not attached to anything; about ten full sentences scattered through the drawing; a grey 16px source line; and a "choose next token" step drawn outside the component that performs it in the code.

## 9. References

- `references/diagram-locations-template.md`: the starting point for a project's local diagram-location file.
- `references/style-reference.png`: the approved sample. Its lower half shows the options that were tried and not used.
- `references/overview-example.png`: "How a prompt becomes an answer", a full diagram in this look.
- `references/figjam-helpers.js`: the drawing code that produces this look.
- Live, editable versions of both pictures may exist in Figma. Their file and node IDs belong in the project's local diagram-location file, which stays out of git.
