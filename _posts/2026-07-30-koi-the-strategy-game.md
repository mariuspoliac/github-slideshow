---
layout: slide
title: "KOI — a strategy game concept"
---

# KOI
### One pond. One winner. Three moves from either.

A Go-like abstract strategy game designed to be learned in 5 minutes,
mastered over a lifetime, and flipped upside down in 3 moves.

---

## 1. The board & the basic move

- A 9×9 grid (a small Go board) — two players, **Black** and **White**.
- Players alternate placing one stone on any empty point. Stones never move.
- Surround one or more connected enemy stones on all orthogonal sides
  (your color or the board edge) and you **capture** them — removed from
  the board, banked as your points ("Ripples").
- You may not place a stone that leaves itself fully surrounded with no
  capture — no suicide moves.

That's it. Two minutes, and a first-timer can already play a sensible game.

---

## 2. Cascades & Koi Strikes — the "native intelligence" layer

- Capture **3 or more stones in a single move** and you trigger a
  **Cascade**, earning one **Koi Strike** (max one banked at a time).
- A Koi Strike can be spent on a later turn, instead of a normal placement,
  to instantly remove *any single* enemy stone from the board.
- There's no lookup table for when a shape is cascade-vulnerable — you feel
  it, the same way Go players read shape and life-and-death by intuition
  rather than brute calculation. That intuitive pattern-sense **is** the
  game's native intelligence: simple rules, emergent depth.

---

## 3. Encirclement — winning, then getting beaten in 3 moves

- At any point, fully ring an opponent's **entire connected group of 4+
  stones** with your own stones/edge — regardless of the score, regardless
  of territory — and you **win instantly**.
- Every stone in a ring looks like an ordinary move while it's being built,
  so a player who looks like they're losing on points can close a hidden
  ring in as few as **3 placements** and end the game on the spot.
- The leader can never just count territory and relax — they have to keep
  scanning for rings. That tension, "I was winning and then I wasn't," is
  the whole hook.

---

## 4. Scoring, if nobody rings anybody

- If both players pass consecutively with no encirclement, the game ends.
- Score = captured stones (Ripples) + empty territory fully enclosed by
  one color. Highest score wins.
- Rules to learn, start to finish: **place → capture → cascade → ring →
  score**. Five ideas, under 5 minutes, one example each.

---

## 5. Why this could travel — mobile design choices, not a promise

- **Short sessions**: the 9×9 board plus the two "spike" mechanics mean
  most games resolve in 3–6 minutes — built for "one more game" on a phone.
- **Async multiplayer**: push-notify "it's your move," the same growth
  lever that carried Words With Friends past 100M installs.
- **Shareable moments**: every Encirclement win auto-generates a 3-move
  replay clip — built to travel the way Wordle and chess.com brilliancies
  do.
- **No language barrier**: an abstract strategy game like Go or Chess needs
  no localization to launch worldwide on day one.
- **Skill floor and ceiling both low-friction**: learnable like checkers,
  as deep as Go — so casual and competitive players stay in the same app.

None of this *guarantees* 100 million players — that's a growth outcome,
not a game rule — but every design choice above is aimed squarely at it.
