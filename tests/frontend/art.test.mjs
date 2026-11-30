// The pixel art's building blocks (frontend/art.js), run with Node's own test runner and no packages:
//   node --test tests/frontend/
// Drawing a finished picture needs a browser canvas, so these check the parts the pictures are built from:
// the seeded randomness that makes every adventurer look the same on every screen, the colour ramps, and the
// look picked for each race.
import assert from "node:assert/strict";
import { test } from "node:test";

import { Buf, CREATURES, ELEMENTS, hash, lookFor, prism, ramp, rng, SKIN } from "../../custom_components/life_rpg/frontend/art.js";

const HEX = /^#[0-9a-f]{6}$/;

test("hash is stable, never 0, and tells names apart", () => {
  assert.equal(hash("Anna"), hash("Anna"));
  assert.notEqual(hash("Anna"), hash("Hannah"));
  assert.ok(hash("") > 0);
  assert.ok(Number.isInteger(hash("x")) && hash("x") < 2 ** 32);
});

test("rng: the same seed draws the same sequence, always in [0, 1)", () => {
  const a = rng("draw:42"), b = rng("draw:42"), c = rng("draw:43");
  const first = Array.from({ length: 50 }, a);
  assert.deepEqual(first, Array.from({ length: 50 }, b));
  assert.notDeepEqual(first, Array.from({ length: 50 }, c));
  assert.ok(first.every((x) => x >= 0 && x < 1));
  assert.deepEqual(Array.from({ length: 5 }, rng(7)), Array.from({ length: 5 }, rng(7)), "numeric seeds work too");
});

test("rng helpers stay in range", () => {
  const r = rng("helpers");
  for (let i = 0; i < 500; i++) {
    const n = r.int(3, 6);
    assert.ok(Number.isInteger(n) && n >= 3 && n <= 6);
    assert.ok(["a", "b"].includes(r.pick(["a", "b"])));
  }
  assert.equal(r.chance(0), false);
  assert.equal(r.chance(1), true);
});

test("ramp gives four colours, dark to light", () => {
  for (const [h, s, l] of [[0, 0.5, 0.5], [359, 1, 0.9], [200, 0, 0.1], [-30, 1.4, 1.2]]) {
    const colours = ramp(h, s, l);
    assert.equal(colours.length, 4);
    assert.ok(colours.every((c) => HEX.test(c)), colours.join(" "));
    const light = (c) => [1, 3, 5].reduce((sum, i) => sum + parseInt(c.slice(i, i + 2), 16), 0);
    assert.ok(light(colours[0]) <= light(colours[3]), "the last step is the lightest");
  }
});

test("prism (mythic gear) gives a ramp for every pixel", () => {
  const at = prism(120, 0.8, 0.5);
  assert.deepEqual(at(3, 4), at(3, 4));
  assert.ok(at(40, 40).every((c) => HEX.test(c)));
});

test("every race gets a complete, repeatable look", () => {
  for (const race of Object.keys(SKIN)) {
    const look = lookFor(race, 12345);
    assert.deepEqual(look, lookFor(race, 12345), race);
    for (const part of ["skin", "hair", "eyes"]) assert.ok(look[part].every((c) => HEX.test(c)), `${race} ${part}`);
  }
});

test("Buf keeps what's drawn inside it and ignores the rest", () => {
  const b = new Buf(4, 3);
  b.set(1, 2, "a", "body");
  b.set(9, 9, "a", "body"); // outside: ignored, not an error
  assert.equal(b.mat(1, 2), "a");
  assert.equal(b.mat(0, 0), null);
  assert.equal(b.mat(9, 9), null);
});

test("every creature and element has a name", () => {
  assert.ok(CREATURES.length >= 10 && new Set(CREATURES).size === CREATURES.length);
  assert.ok(Object.keys(ELEMENTS).length > 0);
});
