// Drawing helpers for learning diagrams in FigJam.
//
// How to use: paste this whole file at the top of the `code` you send to the
// Figma `use_figma` tool, then write the drawing below it. It runs with
// top-level await inside the Figma plugin sandbox. Nothing here is specific to
// one topic. The values are the look approved on 2026-11-15.
//
// Every helper takes a parent `P` first. `P` is a section (the outer board or a
// nested panel). x and y are relative to that parent.

const hx = (v) => ({ r: ((v >> 16) & 255) / 255, g: ((v >> 8) & 255) / 255, b: (v & 255) / 255 });
const solid = (v) => [{ type: 'SOLID', color: hx(v) }];

// Colors. Each one has a single meaning. Do not reuse a color for a second meaning.
const INK = 0x1E1E1E;    // main text and strokes
const SOFT = 0x444444;   // captions, row labels, numbers
const WHITE = 0xFFFFFF;  // paper, prompt tokens, engine boxes
const YELLOW = 0xFFE08A; // generated tokens
const CHIP = 0xECECEC;   // background of a code-name chip
const PEN = 0x9A3412;    // handwritten side notes and their arrows
const MARK = 0x555555;   // the visible-space mark inside a token
// Blue is reserved for memory (KV cache, blocks) in later diagrams. Not defined yet.

// Fonts. Style strings are exact; "SemiBold" has no space in IBM Plex Sans.
const F = {
  sans: { family: 'IBM Plex Sans', style: 'Regular' },    // captions, row labels, arrow labels
  sansSB: { family: 'IBM Plex Sans', style: 'SemiBold' }, // titles, request names
  mono: { family: 'JetBrains Mono', style: 'Regular' },   // numbers, code chips, the space mark
  monoM: { family: 'JetBrains Mono', style: 'Medium' },   // names inside objects
  hand: { family: 'Kalam', style: 'Regular' },            // handwritten side notes
  interM: { family: 'Inter', style: 'Medium' },           // default font of empty shapes
};
await Promise.all(Object.values(F).map((f) => figma.loadFontAsync(f)));

// Sizes. Only these. Kalam draws small, so notes are set at 22 to match 20.
const S = 16, M = 20, T = 24, L = 32, HAND = 22;

// The visible-space mark. The helpers set this one character in the Regular
// weight and grey, so it sits back from the word. A screenshot taken in the same
// `use_figma` call that created the mark can show it blank. Render again in a
// later call before judging it.
const SP = '␣';

// Token card geometry. Keep one card size across the whole diagram.
const CW = 96, CH = 64, PITCH = 104; // 8px gap between cards

const ids = []; // collect every created node id and return it at the end

const text = (P, str, font, size, color, x, y, o = {}) => {
  const t = figma.createText(); P.appendChild(t);
  t.fontName = font; t.fontSize = size; t.characters = str; t.fills = solid(color);
  for (let i = 0; i < str.length; i++) if (str[i] === SP) t.setRangeFontName(i, i + 1, F.mono);
  if (o.width) { t.textAutoResize = 'HEIGHT'; t.resize(o.width, t.height); t.textAlignHorizontal = o.align || 'LEFT'; }
  t.x = x; t.y = y; ids.push(t.id); return t;
};

const shape = (P, type, x, y, w, h, fill, label, font, size, o = {}) => {
  const s = figma.createShapeWithText(); P.appendChild(s);
  s.shapeType = type; s.resize(w, h);
  s.fills = fill === null ? [] : solid(fill);
  if (o.noStroke) { s.strokes = []; } else { s.strokes = solid(o.stroke || INK); s.strokeWeight = o.sw || 1.5; }
  if (o.dash) s.dashPattern = o.dash;
  s.text.fontName = font; s.text.fontSize = size;
  if (label) {
    s.text.characters = label; s.text.fills = solid(INK);
    if (label.startsWith(SP)) { s.text.setRangeFontName(0, 1, F.mono); s.text.setRangeFills(0, 1, solid(MARK)); }
  }
  s.x = x; s.y = y; ids.push(s.id); return s;
};

// Connector endpoints. Always attach to a node so the arrow follows when the
// node moves. `at` uses a side magnet. `pos` uses a point in pixels measured
// from the node's top-left corner (not a 0 to 1 fraction). A point slightly
// outside the node, such as y = -10, leaves a gap and still stays attached.
const at = (n, magnet) => ({ endpointNodeId: n.id, magnet });
const pos = (n, x, y) => ({ endpointNodeId: n.id, position: { x, y } });

const conn = (P, start, end, o = {}) => {
  const c = figma.createConnector(); P.appendChild(c);
  c.connectorLineType = o.type || 'ELBOWED'; // 'ELBOWED' | 'STRAIGHT' | 'CURVED'
  c.connectorStart = start; c.connectorEnd = end;
  c.strokes = solid(o.color || INK); c.strokeWeight = o.sw || 2;
  c.connectorStartStrokeCap = 'NONE'; c.connectorEndStrokeCap = o.noHead ? 'NONE' : 'ARROW_LINES';
  if (o.label) { c.text.fontName = F.sans; c.text.fontSize = S; c.text.characters = o.label; c.text.fills = solid(INK); }
  ids.push(c.id); return c;
};

// Building blocks with meaning.
const card = (P, x, y, label, fill = WHITE) => shape(P, 'SQUARE', x, y, CW, CH, fill, label, F.monoM, M);           // a token
const row = (P, x, y, toks) => toks.map((tk, i) => card(P, x + i * PITCH, y, tk[0], tk[1] || WHITE));               // a request
// Shapes do not grow to fit their text, and a rounded box cuts long text off
// with "…". These two size themselves from the label length. Pass `w` to override.
const engineW = (label) => Math.max(200, Math.ceil(label.length * 13.8) + 36);
const chipW = (label) => Math.max(120, Math.ceil(label.length * 9.6) + 64);
const engine = (P, x, y, label, w = engineW(label)) => shape(P, 'ROUNDED_RECTANGLE', x, y, w, CH, WHITE, label, F.monoM, M, { sw: 2 }); // a part of the engine
const chip = (P, x, y, label, w = chipW(label)) => shape(P, 'ROUNDED_RECTANGLE', x, y, w, 36, CHIP, label, F.mono, S, { noStroke: true }); // a code name
const picked = (P, x, y, w, h) => shape(P, 'SQUARE', x, y, w, h, null, '', F.interM, 10, { dash: [6, 5], sw: 1.5 }); // "picked this step"; create it before the cards it surrounds
const note = (P, str, x, y, o = {}) => text(P, str, F.hand, HAND, PEN, x, y, o);                                    // handwritten side note
const penArrow = (P, start, end, o = {}) => conn(P, start, end, { color: PEN, sw: 1.5, type: 'STRAIGHT', ...o });   // arrow from a note
const underline = (P, first, last) => conn(P, pos(first, 0, CH + 10), pos(last, CW, CH + 10), { color: PEN, sw: 2.5, type: 'STRAIGHT', noHead: true }); // marks a span of cards

// A panel is a nested section. Moving it moves everything inside it.
const panel = (outer, name, y, h, w = 1248, x = 56) => {
  const p = figma.createSection(); outer.appendChild(p);
  p.name = name; p.resize(w, h); p.fills = solid(WHITE);
  p.x = x; p.y = y; ids.push(p.id); return p;
};
// Every panel starts the same way: a numbered title and one plain sentence.
const head = (P, title, caption) => {
  text(P, title, F.sansSB, T, INK, 40, 36);
  text(P, caption, F.sans, M, SOFT, 40, 78, { width: P.width - 80 });
};

// ---------------------------------------------------------------------------
// Example: one panel with a request, an engine box and a note.
//
// const outer = figma.createSection();
// outer.name = 'Short topic name'; outer.resize(1360, 640); outer.fills = solid(WHITE);
// outer.x = /* clear space on the board */ 0; outer.y = 0; ids.push(outer.id);
// text(outer, 'Title in sentence case', F.sansSB, L, INK, 56, 56);
// text(outer, 'One or two plain sentences that set the scope.', F.sans, M, SOFT, 56, 108, { width: 1248 });
//
// const P1 = panel(outer, '1 Tokens', 192, 420);
// head(P1, '1  Text becomes token IDs', 'One sentence that says what this panel shows.');
// text(P1, 'Request A', F.sansSB, M, INK, 176, 160);
// const cards = row(P1, 176, 232, [['The'], [SP + 'sky'], [SP + 'is'], [SP + 'blue', YELLOW]]);
// const sched = engine(P1, 688, 232, 'Scheduler');
// conn(P1, at(cards[3], 'RIGHT'), at(sched, 'LEFT'));
// const n = note(P1, 'new token this step', 640, 150);
// penArrow(P1, at(n, 'LEFT'), pos(cards[3], 80, -10), { type: 'CURVED' });
//
// await outer.screenshot({ scale: 1 });   // review the live drawing
// return { createdNodeIds: ids };
