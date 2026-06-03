# Selected Topics in Programming (SP) — Complete Self‑Study Plan
**Aalborg University · Spring 2026 · For a student who attended *zero* lectures**

> This plan was built by reading **every** file in this folder: all Week 0–3 slide decks, Lecture Notes 1–3, the Isabelle cheat sheets, `Proof_Patterns.pdf`, every `.thy` lecture/exercise/solution file, both whiteboard photo sets, all MiniZinc handouts (`handout*.pdf`, `prehandout*.pdf`), exercise sheets 01–03 with solutions, and **both exam packets** (`exam-isabelle/` and `exam-mp/`). Everything below is grounded in those materials.

---

## Table of contents
0. [TL;DR — read this first](#0-tldr--read-this-first)
1. [What this course actually is](#1-what-this-course-actually-is)
2. [The exam — format, rules, grading](#2-the-exam--format-rules-grading)
3. [How to learn this course (meta‑strategy)](#3-how-to-learn-this-course-metastrategy)
4. [A concrete study schedule](#4-a-concrete-study-schedule)
5. [File index — what each file in this folder is for](#5-file-index--what-each-file-in-this-folder-is-for)
6. [TRACK A — Isabelle/HOL roadmap (modules 0–8)](#6-track-a--isabellehol-roadmap)
7. [TRACK A — exam‑file walkthrough (Exam1.thy & Exam2.thy)](#7-track-a--exam-file-walkthrough)
8. [TRACK B — MP / MiniZinc roadmap (modules 0–10)](#8-track-b--mp--minizinc-roadmap)
9. [TRACK B — exam walkthrough (facility location)](#9-track-b--exam-walkthrough-facility-location)
10. [Exam‑day playbook & how to get a good grade](#10-examday-playbook--how-to-get-a-good-grade)
11. [Appendix — quick‑reference cheat sheets](#11-appendix--quickreference-cheat-sheets)

---

## 0. TL;DR — read this first

**The course has two completely separate halves**, each with its own teacher, tools, and exam exercise:

| | **Track A — Isabelle/HOL** | **Track B — Mathematical Programming (MP)** |
|---|---|---|
| Teacher | Anders Schlichtkrull | Daniel Fišer (“Dan”) |
| Skill | Interactive theorem proving / formal verification | Modelling optimization problems & solving them |
| Tool | **Isabelle** (jEdit IDE) | **MiniZinc** (+ HiGHS / Chuffed solvers) |
| ~Lectures | 5 (Weeks 0–3 here) | 5 (the `handout`/`prehandout` decks) |
| Your exam deliverable | Two completed `.thy` files, **no errors, no `sorry`** | One solved facility‑location model + a 3.5‑min talk |

**The single most important habit for each half:**
- **Isabelle:** do every equational proof **by hand on paper first**, then make `simp` reproduce it. Reproduce the provided solution files *from scratch* until you can do it without looking.
- **MP:** you do **not** write a search algorithm — you *describe* variables + constraints + an objective and let the solver search. Master MiniZinc by re‑typing `mining.mzn` and `oil.mzn` until they hit their known optimal values.

**The fastest path to a passing/good grade:** finish both Isabelle `.thy` exam files completely (they’re short), solve at least MP **Exercise 1** (ideally also Ex. 2) so your objective matches the published optimum, and be able to *explain* your solutions and the surrounding lecture theory out loud. The exam is **oral** — understanding beats memorizing.

---

## 1. What this course actually is

"Selected Topics in Programming" (SP) is two mini‑courses bolted together by a shared theme: **using a computer to do rigorous reasoning for you instead of writing ad‑hoc code.**

- **Track A (Isabelle)** teaches you to write functional programs *and prove they are correct* inside a **proof assistant**. The motto from the Week‑0 deck: *testing shows the presence of bugs, never their absence* — a proof assistant proves the **actual implementation** correct. Real‑world payoff cited in lectures: the seL4 verified OS kernel, the CompCert verified C compiler, the formal proofs of the Four Color Theorem and the Kepler conjecture.
- **Track B (MP)** teaches the **model‑and‑solve** workflow: turn a real problem (scheduling, blending, facility location) into a **mathematical model** — a Constraint Satisfaction Problem (CSP) or a (Mixed‑Integer) Linear Program — then hand it to an off‑the‑shelf solver and interpret the answer.

These two halves do **not** depend on each other. You can study them in parallel or one after the other.

---

## 2. The exam — format, rules, grading

The exam is **oral**. From the Week‑0 deck and the two exam packets:

**Before the exam**, a list of exam exercises is published (it’s the two packets in this folder):
- **Isabelle packet** (`exam-isabelle/`): two exercises — `Exam1.thy` ("Verified Friendship Match Algorithm") and `Exam2.thy` ("Exponentiation for Natural Numbers"). Each file contains in‑line instructions; your goal is a file **with no errors and no `sorry`**.
- **MP packet** (`exam-mp/`): two exercises (plain facility location vs. facility location with cluster discounts). The sheet explicitly says: **“You have to choose one of the exercises, solve it, and prepare about a 3.5‑minute presentation.”**

**At the exam:** you present your prepared solutions — roughly **3.5 minutes per solution (~7 minutes total)** — then the examiners ask follow‑up questions about the details of your solution **and may ask about anything from the lectures.**

> ⚠️ **Ambiguity to resolve with your instructors:** The MP sheet clearly says *pick one* MP exercise. The Isabelle sheet lists *both* `Exam1.thy` and `Exam2.thy` and tells you to complete them. The 3.5‑min‑per‑solution / 7‑min‑total structure suggests **one Isabelle + one MP** presentation. **The safe, good‑grade strategy is to fully prepare ALL of it:** both Isabelle `.thy` files (they’re short and cover complementary required topics) and at least MP Exercise 1 (ideally both). That way you’re covered no matter how the “pick one” rule is interpreted, and the broad prep pays off in the Q&A.

**What “done” means for grading:**
- **Isabelle:** the file loads green to the bottom — **no red error highlighting, no `sorry`, no `undefined` left in the code.** That is the literal success criterion stated in the exam files.
- **MP:** your model solves all three instances (`facility-small/medium/big.txt`) and your objective value matches the **published optimum** (listed in §9). You can explain *why* the model is correct.
- **Both:** because it’s oral, you must be able to **explain** every line and answer theory questions. A correct file you can’t explain will not get a good grade.

---

## 3. How to learn this course (meta‑strategy)

**Step 0 — install the tools first (do this today):**
- **Isabelle**: download from <https://isabelle.in.tum.de> and open the jEdit IDE. The literal Week‑0 exercise is “install Isabelle and try the interface.” In jEdit, turn ON the **Output** panel’s *Proof state* and *Auto update* checkboxes so you always see the current goal.
- **MiniZinc**: install MiniZinc (the slides use v2.8.7) or just use the browser **Playground** at <https://play.minizinc.dev>. Work through the official tutorial at <https://www.minizinc.org/resources>.

**The four principles that make this course easy:**

1. **(Isabelle) Paper first, tool second.** The lecture notes and `Exam2.thy` itself tell you: when a proof uses `simp`, work the equational rewriting by hand on paper, *then* let the simplifier reproduce it. If you only ever press buttons until it turns green, you’ll fail the oral Q&A.
2. **(Isabelle) Learn by reproduction.** The best preparation is to re‑create `Add_Mult.thy`, then `Sol1.thy`, then `Sol2_0.thy` **from a blank file**, peeking only when stuck. The exam is just more of the same.
3. **(MP) Model, don’t code.** Resist writing algorithms. Your job is to declare `var` decisions, post `constraint`s, and write a `solve minimize/maximize` objective. Internalize this by re‑typing `mining.mzn` and `oil.mzn` until they reach their target optima.
4. **(Both) Explain out loud.** After every exercise, give yourself the 3.5‑min talk and ask yourself “why is this constraint here? what would break without it?” That is exactly the exam.

**Where to spend your time (highest ROI first):**
- Isabelle: induction + the simplifier (Modules 4–5) and the natural‑deduction logic rules (Module 7) — these directly unlock the exam blanks.
- MP: MiniZinc syntax + the MIP idioms in `mining.mzn`/`oil.mzn` (Modules 4–7) and the facility‑location model itself (Module 9). CSP theory (Modules 1–2) is **Q&A insurance** — learn it conceptually but don’t over‑invest.

---

## 4. A concrete study schedule

Scale this to the time you have. Here is a **balanced ~2.5‑week plan** (adjust freely; the two tracks can be done in parallel on alternating days).

### If you have ~2–3 weeks
| Day | Track A (Isabelle) | Track B (MP) |
|---|---|---|
| 1 | Install Isabelle; Module 0–1 (theory skeleton, Peano `nat`) | Install MiniZinc; Module 0 (model‑and‑solve mindset) |
| 2 | Module 2 (`datatype`, `fun`), reproduce `add`/`mult` | Module 4 (MiniZinc syntax: par/var, arrays, comprehensions) |
| 3 | Module 3–4 (`value`, `simp`); reproduce `Add_Mult.thy` add‑lemmas | Module 5–6 (constraints, objective, `alldifferent`); re‑type `platypus.mzn` |
| 4 | Module 5 (induction); reproduce all of `Add_Mult.thy` | Module 7 (MIP idioms); re‑type `mining.mzn` to hit ≈89.5M |
| 5 | Module 6 (Isar `proof…qed`, `have/show/fix/assume`) | Module 7 cont.; re‑type `oil.mzn` to hit ≈100278.70 |
| 6 | Module 7 (logic rules); reproduce `Sol2_0.thy` | Module 3 (LP/ILP/MIP theory, big‑M) |
| 7 | **Exam1.thy** — solve completely (see §7) | Module 8 (shortest‑path precompute, Euclidean weights) |
| 8 | **Exam2.thy** — solve completely (see §7) | **Module 9** — facility location Ex.1, hit 10537.40 / 26266.42 / 79227.66 |
| 9 | Re‑solve both `.thy` from scratch; write your talks | Module 9 — Ex.2 cluster discount, hit 7262.49 / 16014.84 / 46274.97 |
| 10 | Q&A drill (logic rules, induction, simp) | Module 10 — build the 3.5‑min talk; CSP theory (Modules 1–2) for Q&A |
| 11+ | **Dry‑run the whole oral exam out loud, both tracks.** Backfill weak spots. | |

### If you only have a few days
Isabelle: Modules 2 → 4 → 5 → 7, then grind `Exam1.thy`/`Exam2.thy` directly (§7). MP: Modules 4 → 5 → 7 → **9**, then just get the facility model working and matching the optima. Skip CSP theory except a one‑page skim.

---

## 5. File index — what each file in this folder is for

**Orientation / both tracks**
- `Week-0.pdf` — course intro, motivation, **exam rules**, teaser examples. Read once.

**Track A — Isabelle (study material)**
- `Week-1.pdf`, `Week-1-new-slides.pdf`, `Week-1_5-new-slides.pdf` — Isabelle intro: theory files, types/terms, `bool`, Peano `nat`, datatypes, `fun`, `value`, first proofs & induction, the simplifier.
- `Week-2-part1.pdf`, `Week-2-Part2.pdf` — **structured Isar proofs** and **natural‑deduction logic rules** (intro/elim for ∧ ∨ → ¬ ∀ ∃). *This is the theory behind the Exam1 logic blanks.*
- `Week-3-part_1.pdf`, `Week-3-part_2.pdf` — more datatypes (trees, `lookup`, `mirror`), recursion/computation induction.
- `Lecture Notes 1.pdf` — naturals, `add`, induction proofs (`add_0`, `add_Suc`, `add_commute`).
- `Lecture Notes 2.pdf` — enum datatypes, `other_mood`/`different`, simple proofs.
- `Lecture Notes 3.pdf` — lists, `app`/`reverse`, induction with helper lemmas.
- `cheat_sheet_isa.pdf` — Isar keyword reference.
- `cheat_sheet_isa_methods.pdf` — proof **methods** (`simp`, `auto`, `blast`, `force`, combinators).
- `cheat_sheet_logic_rules_in_isabelle.pdf`, `…-4.pdf` — the **natural‑deduction rule names** (`conjI`, `disjE`, `impI`, `allI`, `exI`, …). Keep open during the exam.
- `Proof_Patterns.pdf` — copy‑paste skeletons for ∨/∀/∃ proofs (note: it has a typo’d `Qed`; always write lowercase `qed`).
- `…Lecture2.thy.pdf`, `…Lecture_Room.thy.pdf`, `…Todays_Lecture.thy.pdf`, `…Proofs_From_Lecture.thy.pdf` — worked lecture theories.
- `…Ex1_5.thy.pdf`/`…Sol1_5.thy.pdf`, `…Sol1.thy.pdf`, `…Ex2_0.thy.pdf`/`…Sol2_0.thy.pdf`, `…Ex3.thy.pdf`/`…Sol3.thy.pdf`, `Exercise2_0_Exercise_1.pdf`/`Solution2_0_Exercise_1.pdf` — **exercise/solution pairs. These are your best practice problems.** `Sol1.thy`≈mult ladder, `Sol2_0.thy`≈logic rules, `Sol1_5.thy`≈nested induction, `Sol3.thy`≈calc‑chain induction.
- `Whiteboard.zip` (Feb 19), `White board.zip` (Feb 26) — photos of hand‑written lecture proofs (`add`, `reverse(reverse xs)=xs`). Already extracted to `_extracted/`.

**Track B — MP / MiniZinc (study material)**
- `handout.pdf` / `prehandout.pdf` — **MP Lecture 1**: CSP foundations (constraint networks, backtracking, heuristics). (`prehandout` = pre‑lecture version; `handout` = annotated. Largely the same content.)
- `handout (1).pdf` / `prehandout (1).pdf` — **MP Lecture 2**: CSP inference (forward checking, arc consistency / AC‑3, constraint‑graph decomposition, cutset conditioning).
- `handout (2).pdf` — **MP Lecture 3**: **LP / ILP / MIP**, Simplex/Branch‑and‑Bound, **big‑M / indicator tricks**, logic‑to‑inequality encodings, Bellman shortest‑path LP. *Most exam‑relevant theory deck.*
- `sheet-01.pdf` + `_extracted/sheet-01-solutions/` (`platypus.mzn`) — MiniZinc basics + `alldifferent` via a logic puzzle.
- `sheet-02.pdf` + `sheet-02-solutions.pdf` — CSP inference exercises (AC‑3 traces).
- `sheet-03.pdf` + `_extracted/sheet-03-solution/` (`mining.mzn`, `oil.mzn`) — **the key MIP modelling pair. Reproduce these.**

**Exam packets (already extracted under `_extracted/`)**
- `_extracted/exam-isabelle/exam-isabelle/` — `sheet.pdf`, `Exam1.thy`, `Exam2.thy`, and the provided library `Add_Mult.thy`.
- `_extracted/exam-mp/` — `sheet.pdf` and data files `facility-small.txt`, `facility-medium.txt`, `facility-big.txt`.

---

## 6. TRACK A — Isabelle/HOL roadmap

> **Goal:** complete `Exam1.thy` and `Exam2.thy` with **no errors and no `sorry`**. `Exam2.thy` imports the provided `Add_Mult.thy` (addition + multiplication with proven lemmas) — its proof style is the exact template you must imitate.

Work the modules **in order**. Each ends with a **“You can do this when…”** check — don’t move on until you can tick it *inside Isabelle*, not just on paper. Keep *Proof state* + *Auto hovering* on so you can read the current goal, schematic variables (`?n`, `?m`), and the induction hypothesis.

### Module 0 — Setup & orientation *(Week‑0, Week‑1)*
- **Concepts:** what a proof assistant is; testing shows presence not absence of bugs; a PA proves the real implementation.
- **Syntax:** theory skeleton `theory Name imports Main begin … end`; every theory `My_Thy` lives in `My_Thy.thy`. `imports Main` = standard library; `imports Add_Mult` reuses another file (exactly what `Exam2` does). Learn the jEdit **Output**, **Query** (Find Theorems / Find Constants), and **Simplifier Trace** panels.
- **Pitfalls:** keywords are case‑sensitive — always lowercase `qed`. `sorry` “completes” a proof by cheating and **must not remain**.
- **✅ You can do this when…** you create a theory, type `lemma "A ⟹ A" by assumption`, see it turn green, and the Proof‑state panel is on.

### Module 1 — Peano naturals: the data you reason about *(Week‑1‑new, Lecture Notes 1, Whiteboard‑Feb19)*
- **Concepts:** `nat` is the datatype `0 | Suc nat`. Every natural is `Suc` applied repeatedly to `0` (`3 = Suc (Suc (Suc 0))`). Three facts: `Suc` is injective, `Suc x ≠ 0`, and you may do **induction on nat**. This is the type `exp`, `add`, `mult` all live on.
- **Syntax:** `0 :: nat`, `Suc :: nat ⇒ nat`. It is `Suc`, **not** `Succ`.
- **Pitfalls:** Isabelle naturals have **no negatives**; decimal `3` is sugar for nested `Suc`. Annotate ambiguous numerals: `(1::nat)`, `value "[0::nat,1,2]"`.
- **✅ You can do this when…** you can read/write any number in `Suc`/`0` form and state the three facts.

### Module 2 — Datatypes & recursive functions (`datatype`, `fun`) *(Week‑1, Week‑3, Lecture Notes 2 & 3)*
The backbone of **both** exam files.
- **Concepts:** `datatype` creates a **new type** with constructors and auto‑generates *distinctness* (`C1 ≠ C2`), *injectivity*, and an induction rule `t.induct`. Constructors render **black** once defined (red = still undefined — a literal hint in `Exam1.thy`). Three flavors you must handle:
  - **Enumeration:** `datatype mood = Happy | Angry` → exactly two values → induction gives exactly two cases. *(This is `interest = Music | Sports` in Exam1.)*
  - **With parameters:** `datatype user = User string interest`.
  - **Recursive:** `datatype 'a list = Nil | Cons 'a "'a list"`, `datatype 'a tree = Leaf | Node "'a tree" 'a "'a tree"`.
  - `type_synonym name = "type"` is **just an abbreviation** (no new constructors). *(Exam1 needs `type_synonym database = "user list"`.)*
  - `fun` defines a **total, terminating** recursive function by pattern‑matching equations separated by `|`. Equations become rewrite rules `f.simps(1)`, `f.simps(2)`, … used automatically by `simp`.
- **Exact syntax to master:**
```isabelle
datatype interest = Music | Sports
type_synonym database = "user list"

fun add :: "nat ⇒ nat ⇒ nat" where
  "add 0 m = m"
| "add (Suc n) m = Suc (add n m)"

fun app :: "'a list ⇒ 'a list ⇒ 'a list" where
  "app [] ys = ys"
| "app (x # xs) ys = x # app xs ys"
```
Recursive constructor arguments must be quoted: `Node "'a tree" 'a "'a tree"`. List sugar: `[] = Nil`, `x # xs = Cons x xs`, `[a,b] = a#b#[]`.
- **Pitfalls:** cover **every** pattern. A function recurses on its **first** matching argument — that’s why `add n 0 = n` and `app xs [] = xs` are *not* free (they need induction). Don’t confuse `type_synonym` with `datatype`.
- **✅ You can do this when…** you can declare an enum, a parametrised, and a recursive datatype; write a multi‑equation `fun`; and explain why `add n 0 = n` needs a proof.

### Module 3 — Evaluation & inspection (`value`, `term`, `typ`, `thm`)
- **Concepts:** `value "closed term"` runs the function and prints the result; `term`/`typ` type‑check without proving; `thm f.simps(2)` shows a defining equation, instantiated positionally with `[of …]`.
- **Syntax:** `value "add 2 3"` → `5`; `value "[0::nat,1,2]"`; `thm add.simps(2)[of n 0]`.
- **Pitfalls:** `value` needs a **closed, concrete** term — never `undefined`. `f.simps` is **1‑indexed** in definition order: `add.simps(1)` is the `0`/`[]` equation, `add.simps(2)` is the `Suc`/`#` equation.
- **✅ You can do this when…** you can test any function on concrete inputs and read a `.simps` rule with `thm … [of …]`.

### Module 4 — Equational / `simp` proofs (the workhorse) *(Lecture Notes 1–3, Add_Mult.thy, Whiteboards)*
- **Concepts:** the simplifier rewrites `l = r` **left‑to‑right, repeatedly**. It automatically knows all `fun` equations and `datatype` distinctness/injectivity, but **not** arbitrary earlier lemmas — you must feed those.
- **Tactics to master:**
  - `by simp` / `apply simp … done` / `by auto`.
  - `simp_all` (all subgoals), `auto` (all subgoals, first‑goal‑stronger).
  - Feed extra rules: `apply (simp add: add_Suc add_assoc)`, `simp_all add: …`.
  - `simp only: rules`, `simp del: rule`.
  - Supply facts before a tactic: `using lemma[of x] apply simp done`; close a goal that *is* a known fact with the bare dot `.`.
  - Reorient an equation: `mult_assoc[symmetric]` (used in `Add_Mult.thy`’s `mult_assoc_sym`).
  - Instantiate at a compound term: `add_commute[of "n" "add m k"]`.
- **Worked examples:** every proof in `Add_Mult.thy` — study the *exact* `simp add:` lists (e.g. `add_commute` needs `add_0[of m] add.simps(1)[of m]`; `mult_commute` needs `mult_Suc add_commute`).
- **Pitfalls:** `simp` can **loop** if a rule’s RHS is bigger than its LHS; a plain `apply simp` often isn’t enough for commutativity/associativity — add the needed lemmas via `simp add:`.
- **✅ You can do this when…** you can prove `add n 0 = n` and `app xs [] = xs` by induction + `simp`, and you know *which* extra lemmas a stuck `simp` needs.

### Module 5 — Induction (`proof (induction …)`, cases, `?case`, the IH) *(Lecture Notes 1–3, Proof_Patterns, cheat sheets, Whiteboards)*
The single most important proof technique for the exam.
- **Concepts:** to prove `P` for all values of a datatype, prove one case per constructor, assuming `P` of the recursive sub‑arguments (the **induction hypothesis, IH**). `nat`: cases `0` and `(Suc n)`. `list`: `Nil` and `(Cons a xs)`. Enum: one case per value. The IH is **named after the case** (`Suc`, `Cons`); reference it via `using Suc` or `then show ?case`. Inside a case write **`?case`** (not `?thesis`).
- **Skeleton to memorise:**
```isabelle
lemma add_0: "add n 0 = n"
proof (induction n)
  case 0
  then show ?case by simp
next
  case (Suc n)
  then show ?case by simp
qed
```
List version: `case Nil … next case (Cons a xs) …`. Enum: `case Music … next case Sports …`.
- **Advanced tools (have ready in case naive induction fails):**
  - **Generalisation:** `proof (induction xs arbitrary: ys)` — needed for accumulator functions so the IH is strong enough.
  - **Computation/recursion induction:** `induction n rule: f.induct` — follows the function’s own recursion shape.
  - **`cases`** (instead of `induction`) when you don’t need an IH; then `?thesis` works.
  - **Nested induction:** a second `induction` inside a `Cons` case (see `Sol1_5.thy`).
  - **Choosing the variable:** induct on the argument the function recurses on (the **first** for `add`/`mult`/`app`; the **exponent** for `exp`).
- **Pitfalls:** wrong induction variable → `simp` can’t apply the recursive equation; using `?thesis` where `?case` is required; forgetting `arbitrary:`. When a step won’t close, it usually means a rewrite has *no matching equation* → factor out and prove a **helper lemma**, possibly **generalised**.
- **✅ You can do this when…** you can reproduce *every* `Add_Mult.thy` proof from scratch and you know how to react when a step won’t close (helper lemma + generalisation).

### Module 6 — Structured Isar proofs *(Week‑1, Week‑2 parts 1–2, Proof_Patterns, cheat_sheet_isa, all thy files)*
- **Concepts:** Isar = structured, readable proofs delimited by `proof … qed`.
  - `proof -` (no automatic first rule — keep the goal), `proof (rule R)`, `proof (induction x)`, `proof (cases x)`.
  - `fix x` (introduce an arbitrary variable), `assume "P"` (local hypothesis), `have "…"` (intermediate fact, forward reasoning), `show "…"` (discharge the goal), `next` (separate subgoals/cases), `qed`.
  - Feed facts: `from <fact>` (insert **before** goal), `using <fact>` (insert **after**), `then` = `from this`, `with X` = `from X this`, `hence` = `then have`, `thus` = `then show`.
  - Cartouche facts: reference an established fact literally with `‹…›`, e.g. `from ‹i = Music ∨ i = Sports› show …`.
  - `obtain x where "P x" by (rule exE)` — fixes an existential witness.
  - Calculational chains: `have "a = b" … also have "… = c" … finally show "a = c" .` (`…` = previous RHS).
  - Abbreviations: `by m1 m2` = `proof m1 qed m2`; `.` = `by this`; `..` = `by rule`.
- **Worked examples:** `Music_or_Sports`, `User_exi`, the `interest_of_Music` skeleton (in `Exam1.thy` itself); the conjunction‑swap / disjunction‑rotation proofs (`Sol2_0.thy`, `Proofs_From_Lecture.thy`); the `also/finally` chain in `Sol3.thy`.
- **Pitfalls:** `from` ≠ `using` (position differs); the fact in `from ‹…›` must already be in scope; use `next` between subgoals a rule generates; use `proof -` not bare `proof`.
- **✅ You can do this when…** you can write a `proof … qed` with `have/show/fix/assume/next`, chain with `also/finally`, and use `obtain`.

### Module 7 — Natural‑deduction logic rules *(Week‑2 parts 1–2, Proof_Patterns, cheat_sheet_logic_rules, Exercise2_0, Sol2_0.thy)*
This module unlocks the `LOGIC_RULE`/`ANOTHER_LOGIC_RULE` blanks and the correctness proofs in **Exam1**.

Every connective has an **introduction** rule (to *prove* it) and an **elimination** rule (to *use* it):

| Connective | Introduce (prove goal) | Eliminate (use a fact) | Destruct |
|---|---|---|---|
| `∧` | `conjI` (2 subgoals) | `conjE` | `conjunct1`/`conjunct2` |
| `∨` | `disjI1` (left) / `disjI2` (right) | `disjE` (2 cases) | — |
| `⟶` | `impI` (assume P, show Q) | `impE` | `mp` |
| `¬` | `notI` (assume P, show False) | `notE` | — |
| `⟷` | `iffI` | `iffE` | `iffD1`/`iffD2` |
| `∀` | `allI` (`fix x`) | `allE` (instantiate at `t`) | `spec` |
| `∃` | `exI` (give witness `t`) | `exE` (`fix x`, `assume "P x"`) | — |
| `True`/`False` | `TrueI` | / `FalseE` | — |

- **Rule of thumb:** connective in the **conclusion** ⇒ use the introduction rule; connective in the **first premise** with a fresh conclusion ⇒ use the elimination rule.
- **Equality & classical:** `refl`, `sym`, `trans`, `subst`, `arg_cong`, `ext`/`fun_eq_iff`; `ccontr`, `notnotD`, `excluded_middle`, `case_split`.
- **Skeletons to memorise** (`Proof_Patterns.pdf` / Week‑2):
```isabelle
show "P ∨ Q" proof (rule disjI1) show "P" <proof> qed

from ‹P ∨ Q› show "R" proof (rule disjE)
  assume "P" show "R" <proof>
next
  assume "Q" show "R" <proof>
qed

show "∀x. P x" proof (rule allI) fix x show "P x" <proof> qed

from ‹∃x. P x› show "Q" proof (rule exE)
  fix x assume "P x" show "Q" <proof>
qed
```
- **Automatic provers** (`cheat_sheet_isa_methods`): `simp` (rewrite, first goal), `auto`/`simp_all` (all goals), `blast` (first‑order‑complete), `fastforce`/`force` (stronger, slower). **No method closes every true goal.** Try `simp`/`auto` → `blast` → `force`. (`User_exi` in Exam1 is closed `by blast`.)
- **Combinators / attributes:** `m+` (≥1), `m?` (try), `m1,m2` (then), `m1;m2` (apply to all subgoals), `m1|m2` (orelse); `[of t]`, `[where x=t]`, `[OF fact]`, `[symmetric]`.
- **Pitfalls:** `exE` not `exI` to *use* ∃; `disjE` not `disjI` to *case‑split*; `disjI1` proves the **left** disjunct; `impE` produces **two** subgoals; `exI` needs a concrete **witness**. Don’t confuse meta `⟹`/`⋀` with object `⟶`/`∀`.
- **✅ You can do this when…** you can prove `A ∧ (A⟶B) ⟹ B`, rearrange `(A∧B)∧C ⟹ (C∧B)∧A`, and handle ∀/∃ goals with the right rule — no `sorry`.

### Module 8 — Putting it together: the exam pipeline
The standard pipeline both exam files exercise:
**`datatype`/`fun` → `value` test → equational/`simp` proof → Isar induction → natural‑deduction logic rules → remove every `sorry`/`undefined`.**
Best preparation: reproduce all of `Add_Mult.thy` from scratch, then `Sol1.thy` (mult ladder) and `Sol2_0.thy` (logic), then fill the exam blanks (§7).

---

## 7. TRACK A — exam‑file walkthrough

> Grading criterion: **no red highlighting, no `sorry`, no `undefined`.** Below, each blank is mapped to the module that covers it plus a concrete solution hint. (Solve it yourself first — these hints are for when you’re stuck.)

### `Exam1.thy` — Verified Friendship Match Algorithm

| Blank | Module | How to solve |
|---|---|---|
| `datatype interest = …` | M2 | `datatype interest = Music | Sports`. Check `Music`/`Sports` render **black**. |
| two `user` terms | M2 | Replace `undefined :: user` with two **distinct** terms, e.g. `User ''Bjorn Borg'' Sports` and `User ''John Lennon'' Music`. |
| `interest_of (User n i) = …` | M2 | `= i` (project the interest field). |
| two `interest_of` lemmas | M3/M4 | `by simp` each (the `fun` equation rewrites directly). |
| `type_synonym database = "YYY"` | M2 | `"user list"`. |
| four `find_friend_match` RHSs | M2 | **Matching** interest → return the head: `find_friend_match (User n Music) (User m Music#ps) = User m Music`; likewise Sports/Sports → `User m Sports`. **Mismatched** → recurse on the tail: `find_friend_match (User n Music) (User m Sports#ps) = find_friend_match (User n Music) ps`; likewise Sports/Music → `… ps`. |
| two `find_friend_match` lemmas | M4 | `by simp` each. |
| `Music_or_Sports` | M5/M7 | **Given** (model proof: induction on `i`, `rule disjI1`/`disjI2`). Study it. |
| `User_exi` | M5/M7 | **Given** (`by blast`). |
| `interest_of_Music`: `LOGIC_RULE` ×2 | M7 | Both are **`exE`** — you are eliminating `∃m. …` then `∃i. …`. |
| `interest_of_Music`: `ANOTHER_LOGIC_RULE` | M7 | **`disjE`** — case‑split `i = Music ∨ i = Sports`. |
| `interest_of_Music`: the `sorry`s | M4/M5 | `Nil` case: `by simp` (since `find_friend_match p [] = p`). Each branch: use `p = User m i` and `i = Music`/`Sports`, then close by simplification, e.g. `using ‹p = User m i› ‹i = Music› by simp`. The Cons step also has the IH `Cons` available. |
| `interest_of_Sports` | M5/M7 | Mirror `interest_of_Music`, swapping `Music`↔`Sports`. |
| `interest_of_find_friend_match` | M6/M7 | Skeleton given (`rule disjE`). `i = Music` branch: `using interest_of_Music by simp`; `i = Sports` branch: `using interest_of_Sports by simp`. |

### `Exam2.thy` — Exponentiation for Natural Numbers (imports `Add_Mult.thy`)

**First read `Add_Mult.thy`** — it gives `add`, `mult`, and the lemma ladder (`add_0, add_Suc, add_commute, add_assoc, add_left_commute, mult_0, mult_Suc, mult_add_distrib1/2, mult_commute, mult_assoc, mult_assoc_sym`). Your `exp` proofs reuse these via `simp add:`.

| Blank | Module | How to solve |
|---|---|---|
| `exp n 0 = …` | M1/M2 | `= Suc 0` (i.e. 1). **Base case must be 1**, not 0 and not n — getting this wrong breaks every later lemma. |
| `exp n (Suc m) = …` | M2 | `= mult n (exp n m)` (repeated multiplication, recursion on the **exponent**, using `mult` as the brief requires). |
| four `value` tests | M3 | Concrete closed terms, e.g. `value "exp (Suc (Suc 0)) (Suc (Suc (Suc 0)))"` (2³=8), `value "exp 3 2"`, `value "exp 5 0"`, `value "exp 0 4"`. Check the results. |
| `exp_Suc0_left: exp (Suc 0) m = Suc 0` | M5 | Induction on `m`; e.g. `by (induction m) (simp_all add: mult_Suc add_0)` — derive the needed `add:` list on paper first. |
| `exp_one_left: exp 1 m = 1` | M4 | `1 = Suc 0`, so `using exp_Suc0_left by simp`. |
| `exp_Suc0_right: exp n (Suc 0) = n` | M4 | `exp n (Suc 0) = mult n (exp n 0) = mult n (Suc 0) = n`. `by (simp add: mult_Suc mult_0)`. |
| `exp_one_right: exp n 1 = n` | M4 | `using exp_Suc0_right by simp`. |
| `exp_Suc_left: exp n (Suc m) = mult n (exp n m)` | M3/M4 | This **is** the defining equation → `by simp`. |
| `exp_Suc_right: exp n (Suc m) = mult (exp n m) n` | M4 | Same LHS, RHS swapped → `by (simp add: mult_commute)`. |
| `exp_add: exp n (add m k) = mult (exp n m) (exp n k)` | M5 | **Induction on `m`**. Base: `add 0 k = k`, `exp n 0 = Suc 0`, RHS = `mult (Suc 0) (exp n k) = exp n k`. Suc step: IH + `mult_assoc`. `by (induction m) (simp_all add: mult_assoc mult_Suc add_0)` — work the chain by hand first. |
| `exp_mult: exp n (mult m k) = exp (exp n m) k` | M5 | **Induction on `k`**. Suc step chain: `exp n (mult m (Suc k)) = exp n (add (mult m k) m) = mult (exp n (mult m k)) (exp n m)` (by `exp_add`) `= mult (exp (exp n m) k) (exp n m)` (by IH) `= exp (exp n m) (Suc k)`. Discharge with `simp add: exp_add` + IH + `exp_Suc` lemmas. |

**General exam pitfalls (M2–M7):** never leave `undefined`/`sorry`; pick **elimination** rules (`exE`/`disjE`) not introduction (`exI`/`disjI`) for the Exam1 blanks; induct on the variable the function recurses on; use `[symmetric]` if `simp` needs an equation the other way; when a `simp` won’t close, derive the equational chain on paper and add the missing `Add_Mult` lemma to `simp add:`.

---

## 8. TRACK B — MP / MiniZinc roadmap

> **Goal:** model a facility‑location problem in MiniZinc, solve all three instances so your objective matches the published optimum, give a ~3.5‑min talk, and answer questions on *any* lecture content. Taught by Daniel Fišer. The last two modules **are** the exam.

### Module 0 — The model‑and‑solve mindset *(Week‑0, handout.pdf, prehandout.pdf)*
- MP = *formulate a mathematical model, then run an off‑the‑shelf solver and interpret its output.* You do **not** write your own search/optimization algorithm.
- Three formalisms: **CSP** (feasibility only), **LP** (continuous linear), **(M)ILP / MIP** (some variables integer/binary). **Facility location is a MIP.**
- Solvers named in lectures: CPLEX, Gurobi, Mosek, OR‑Tools, and **MiniZinc** (your modelling language). Backends: **HiGHS** (the LP/MIP solver you set for the exam), **Chuffed**/**Gecode** (constraint‑programming solvers).
- **✅** You can explain “writing an algorithm” vs “writing a model + calling a solver,” and name LP vs ILP vs MIP.

### Module 1 — CSP foundations *(handout.pdf, sheet‑01, platypus.mzn)* — **Q&A insurance**
Facility location is *not* a CSP, but CSP is lecture content and fair game. Learn it conceptually; don’t over‑invest.
- A **constraint network** γ = (V, D, C): variables V, finite domain D_v per variable, **binary constraints** C_uv ⊆ D_u × D_v. No constraint on a pair = the *full* product allowed (not empty — common trap).
- **Partial vs total** assignment; **consistent** (violates nothing yet) vs **solvable** (a full solution exists) vs **extensible** (this partial assignment can be completed). **Key fact: consistent ≠ extensible.**
- **CSP is NP‑complete** (in NP by guess‑and‑check; NP‑hard via reduction from 3‑coloring).
- **Naive backtracking:** depth‑first assign + consistency check + backtrack. Complete, but only prunes already‑violated branches.
- **Heuristics:** *most constrained variable* (MRV — fewest legal values), *most constraining variable*, *least constraining value*. Variable order dramatically changes search‑tree size.
- **Encodings to reproduce:** map/graph coloring, SuDoKu (row/col/block all‑different), 8‑Queens (diagonal `|d−d'| ≠ |i−j|`).
- **✅** You can define a constraint network, encode those three problems, hand‑run backtracking with the heuristics, and explain consistency ≠ extensibility and CSP NP‑completeness.

### Module 2 — CSP inference & decomposition *(handout (1).pdf, sheet‑02)* — **Q&A insurance (densest theory)**
- **Equivalence** (same solution set) vs **tightness** (smaller‑or‑equal domains/constraints). A *useful inference* is **both** equivalence‑preserving AND strictly tighter.
- **Forward Checking:** after `v = d'`, prune from each unassigned neighbor values with no support. Propagates only assigned→unassigned.
- **Arc consistency:** arc (u,v) consistent if every value in D_u has a support in D_v. **Directed** — enforce both directions. AC strictly subsumes forward checking.
- **Revise(γ,u,v):** drop unsupported values from D_u. O(k²).
- **AC‑1:** revise everything until fixpoint (redundant). **AC‑3:** worklist of directed arcs; pop (u,v), revise; if D_u shrank, re‑add (w,u) for neighbors w≠v. Order‑independent result. **Be able to hand‑trace the worklist** (sheet‑02 has a full trace).
- **Constraint graph:** node per variable, edge per binary constraint. **Disconnected** components solve independently. **Acyclic** graphs solve in poly time via **AcyclicCG** (root, topo‑order, Revise upward, assign top‑down with forward checking — no backtracking).
- **Cutset conditioning:** a **cutset** V₀ is variables whose removal makes the graph acyclic. Backtrack only over V₀; exponential only in |V₀|. Finding the minimal cutset is NP‑hard.
- **✅** You can state equivalence vs tightness, hand‑run Forward Checking / Revise / AC‑3, build a constraint graph, run AcyclicCG, and explain cutset conditioning + complexity.

### Module 3 — LP / ILP / MIP foundations & big‑M *(handout (2).pdf)* — **the bridge to the exam**
- **LP standard form:** maximize cᵀx s.t. Ax ≤ b, x ∈ ℝⁿ. Solvable in **polynomial time** (Simplex / Interior Point). Outcomes: optimal, **infeasible**, **unbounded**. Forms interconvert (min⇄max, ≤⇄≥/=).
- **ILP:** x ∈ ℤⁿ — **NP‑complete even for 0‑1 (binary) ILP**. **MIP:** mix of real & integer. Solved by **Branch & Bound** or **Cutting Plane**.
- **Binary decision variables** x_i ∈ {0,1} encode yes/no choices.
- **Makespan / min‑max trick:** add a variable C_max, constrain every load ≤ C_max, then `minimize C_max`.
- **Bellman shortest‑path LP:** node labels l_i, l_s = 0, l_i ≤ l_j + c_{i,j}, minimize l_t (relevant context; for the exam you *precompute* paths instead).
- **Big‑M / indicator trick — THE most important pattern for Exam Exercise 2:** an OR of constraints isn’t linear directly. Introduce a binary indicator `y` and a large constant `M`. *Two‑way OR* (“≥8 covers A OR B”): `sum_A ≥ 8 − M·y` and `sum_B ≥ 8 − M·(1−y)`. *Three‑way OR*: indicators y₀,y₁,y₂ with `sum_j ≥ 8 − M·(1−y_j)` and `y₀+y₁+y₂ ≥ 1`. M must be **just large enough** (too small breaks logic; too large weakens the LP relaxation).
- **Logic → linear (truth‑table method):** implication x₁⇒x₂ ⟶ `x₂ ≥ x₁` (mind the direction!); “not both” ⟶ `x₁ + x₂ ≤ 1`; XOR ⟶ `x₁ + x₂ = 1`.
- **✅** You can write a model in “max/min … s.t. … parameters … variables” notation, state LP vs ILP vs MIP complexity + solution methods, derive 2‑way & 3‑way big‑M ORs, and convert implication/exclusion/XOR to inequalities.

### Module 4 — MiniZinc basics: types, par vs var, arrays, comprehensions *(platypus.mzn, mining.mzn, oil.mzn)*
```minizinc
% Parameters (par) — fixed input data; no "var" keyword
int: n = 10;   float: P = 0.9;
array[1..3] of float: capacity = [22.0, 3.0, 22.0];

% Decision variables (var) — the solver chooses these
var bool: b;                          % a single 0/1 decision
var 1..5: x;                          % integer decision, domain 1..5
var float: amount;                    % continuous — UNBOUNDED by default!
array[1..n] of var 1..5: nat;         % array of integer decision vars
array[1..n, 1..3] of var bool: assign;% 2D array of binary decisions
```
- **par vs var is the central distinction:** `par` = known input (costs, capacities, the precomputed distance matrix); `var` = what the solver decides (which facility is open, which customer goes where).
- **Types:** `int`, `float`, `bool`; ranges `1..n` double as domains. **2D float literal:** `array[1..M,1..O] of float: c = [|110,120,130 |130,140,150|];`. **0‑based arrays for initial state** (`oil.mzn`): `array[0..M,1..O] of var float: stored;` with `constraint stored[0,o] = 500;`.
- **Comprehensions:** `[ nat[i] | i in 1..5 ]`, `[ e | i in 1..n, j in 1..m where cond ]`. **Aggregates:** `sum(i in 1..n)( d[i]*assign[i] )`, `forall(i in 1..n)( … )`, `max`, `min`.
- **Symbolic index constants** for readability (`platypus.mzn`): `int: Eng = 1;` then `nat[Eng]`.
- **Pitfalls:** `var float` is **unbounded** — you MUST add `x >= 0` (and often an upper bound) or you get nonsense negatives. Don’t confuse arrays indexed *by value* (inverse encoding) vs *by position*.
- **✅** You can declare par data and var decisions of every type, write `forall`/`sum` comprehensions, build a 2D array, and remember to bound floats.

### Module 5 — Constraints, objective, and the solve goal
```minizinc
constraint forall(j in 1..n)( sum(i in 1..m)(assign[j,i]) = 1 );   % each customer once
constraint assign[j,i] <= open[i];                                  % coupling
constraint sum(j in 1..n)( d[j]*assign[j,i] ) <= u[i];              % capacity

solve satisfy;                       % feasibility only (CSP)
solve minimize( objective_expr );    % optimization (the exam uses minimize)
solve maximize( objval );

output [ "obj = \(objval)\n" ] ++ [ show(assign) ];
```
- `solve satisfy` = pure feasibility (`platypus.mzn`). `solve minimize/maximize` = optimization.
- Build a **named derived objective** (`oil.mzn`/`mining.mzn`): `var float: objval = …; solve maximize(objval);`. The objective is a derived var, not a constraint.
- **✅** You can post `forall`/`sum` constraints, write a `minimize`/`maximize` objective as a named var, and produce output.

### Module 6 — Global constraints (`alldifferent`)
```minizinc
include "alldifferent.mzn";
constraint alldifferent([ nat[i] | i in 1..5 ]);
```
- Forces all array entries pairwise distinct (“each house a different nationality,” “each row a permutation”).
- **Inverse/permutation modelling trick** (`platypus.mzn`): index arrays by attribute value, entries = positions, so `nat[Eng] = color[Red]` means “same house”; adjacency `x = y+1 \/ x = y-1`; fixed positions `nat[Norw] = 1`, `drink[Milk] = 3`.
- The exam model likely doesn’t need `alldifferent`, but be able to use & explain it.
- **✅** You can `include` and post `alldifferent`, and explain the permutation encoding.

### Module 7 — Integer/boolean vars, big‑M coupling & indicators in MiniZinc *(mining.mzn, oil.mzn — THE exam‑transferable pair)*
Reproduce these two from memory; they drill every MIP idiom the exam needs.
- **Big‑M coupling binary→continuous** (force a continuous var to 0 when its binary is off, using capacity as M): `constraint out[m,y] - A[m]*work[m,y] <= 0;` (A[m] is a valid upper bound).
- **Implication between binaries:** `b1 <= b2` means `b1=1 ⇒ b2=1` (`oil.mzn`: `is_used[m,5] >= is_used[m,1]`). Reversing it silently breaks the logic.
- **Two‑sided indicator activation** (set the binary AND impose a minimum batch): `used[m,o] <= UB*is_used[m,o] /\ used[m,o] >= 20*is_used[m,o];`. The lower‑bound half is essential.
- **Cap active binaries:** `sum(m in 1..M)(work[m,y]) <= 3;`. **Monotone open/close:** `open[m,y+1] <= open[m,y];`.
- **Flow balance across periods:** `stored[m-1,o] + bought[m,o] = used[m,o] + stored[m,o];`.
- **Blending equality:** `sum(m)(Q[m]*out[m,y]) = P[y]*quant[y];` (must be `=`).
- **Discounted objective:** discount exponent is `y-1` (year 1 undiscounted — off‑by‑one trap).
- **Self‑check targets:** `mining.mzn` ≈ **89.5 million**; `oil.mzn` ≈ **100278.70**. A correct model hits these.
- **Pitfalls:** unbounded floats, wrong big‑M, reversed implication, missing the lower half of the indicator, missing initial/final inventory, off‑by‑one discount, using ≤/≥ where blending needs `=`.
- **✅** You can write the big‑M coupling, the `b1<=b2` implication, and the two‑sided `L*y <= x <= U*y` indicator from memory, and you’ve reproduced `mining.mzn`/`oil.mzn` to their optima.

### Module 8 — Graph / shortest‑path precomputation *(exam sheet hint; Bellman LP in handout (2).pdf)*
The exam objective uses the **cheapest path through the graph**, NOT straight‑line distance. Edge weights are Euclidean; the customer→facility cost is the **sum of edge weights along the shortest path**.
- **Euclidean edge weight:** `w = sqrt((x1−x2)² + (y1−y2)²)`.
- **Precompute outside the MIP** (explicit lecture hint): all distances are fixed, so run **Dijkstra from each relevant node** or **Floyd–Warshall** for all‑pairs in ordinary code (e.g. Python), and feed a fixed `dist[customer][facility]` matrix as `par` data. Doing shortest paths *inside* the MIP is slow and unnecessary.
- **Pitfall:** confusing Euclidean (direct) distance with travel (shortest‑path) distance — the model must use shortest‑path.
- **✅** You can compute Euclidean edge weights and produce a customer‑to‑facility shortest‑path matrix before building the model.

### Modules 9 & 10 — the exam itself → see §9 and §10.

**Suggested MP study order recap:** 0 → 4 → 5 → 6 → 7 (MiniZinc + MIP idioms = core skill) → 3 (LP/MIP theory) → 8 (shortest paths) → **9 (the exam, for real)** → 10 (present) → backfill 1 & 2 (CSP theory) for Q&A. Short on time? Prioritize 4–9; 1–2 are quiz insurance.

---

## 9. TRACK B — exam walkthrough (facility location)

**Sources:** `_extracted/exam-mp/sheet.pdf`, `facility-small.txt`, `facility-medium.txt`, `facility-big.txt`.

### 9.1 Read the input file format
Each `facility-*.txt` is whitespace‑separated:
1. number of locations **L**; then L lines `<index> <x> <y>` (coordinates).
2. number of edges **E**; then E lines `<loc1> <loc2>` — **undirected**, **0‑based** location indices.
3. number of facilities **m**; then m lines `<location-index> <capacity> <cost-of-opening>`.
4. number of customers **n**; then n lines `<location-index> <demand>`.

> ⚠️ Watch indexing: the data uses **0‑based** location indices while the prose example numbers from 1. Off‑by‑one is the #1 bug. (If a tool prepends a line‑number column when you view the file, strip it.)

### 9.2 Precompute distances (Module 8)
Build the weighted graph (Euclidean edge weights), compute `dist[j][i]` = shortest‑path cost from customer *j*’s location to facility *i*’s location, and feed it as `par`.

### 9.3 Exercise 1 — plain facility location
```minizinc
int: m;  int: n;
array[1..m] of float: f;            % opening costs
array[1..m] of float: u;            % capacities
array[1..n] of float: d;            % demands
array[1..n,1..m] of float: dist;    % precomputed shortest-path costs (par)

array[1..m] of var bool: open;
array[1..n,1..m] of var bool: assign;

% each customer assigned to exactly one facility
constraint forall(j in 1..n)( sum(i in 1..m)(assign[j,i]) = 1 );
% only assign to opened facilities
constraint forall(j in 1..n, i in 1..m)( assign[j,i] <= open[i] );
% capacity: WEIGHTED sum of demands (not a customer count)
constraint forall(i in 1..m)( sum(j in 1..n)( d[j]*assign[j,i] ) <= u[i] );

var float: objval =
    sum(i in 1..m)( f[i]*open[i] )
  + sum(j in 1..n, i in 1..m)( dist[j,i]*assign[j,i] );
solve minimize(objval);
output ["obj = \(objval)\n"];
```

### 9.4 Exercise 2 — cluster‑discount variant
Facilities are partitioned into **non‑overlapping clusters of exactly three** (1–3, 4–6, …). If **all three** in a cluster are opened, **each opening cost is halved**. Use the big‑M/indicator pattern (Module 7) to build a per‑cluster AND‑of‑three indicator:
```minizinc
int: nc = m div 3;
array[1..nc] of var bool: clusterOpen;
% clusterOpen[c] = 1  iff  all three members open
constraint forall(c in 1..nc, k in 0..2)( clusterOpen[c] <= open[3*c-2+k] );
constraint forall(c in 1..nc)(
    clusterOpen[c] >= sum(k in 0..2)( open[3*c-2+k] ) - 2 );

var float: objval =
    sum(i in 1..m)( f[i]*open[i] )
  - 0.5 * sum(c in 1..nc)( clusterOpen[c] * sum(k in 0..2)( f[3*c-2+k] ) )
  + sum(j in 1..n, i in 1..m)( dist[j,i]*assign[j,i] );
solve minimize(objval);
```
The two constraints together make `clusterOpen[c]` exactly the AND of its three members. **Trap:** the discount needs **all three** open — an `or`/`any` indicator is wrong.

### 9.5 Solve and verify
- In the Playground, **set the solver to HiGHS** (a MIP solver); the default Gecode/Chuffed may struggle on this MIP.
- **Verify against the published optima:**

| | small | medium | big |
|---|---|---|---|
| **Exercise 1** | **10537.40** | **26266.42** | **79227.66** |
| **Exercise 2** | **7262.49** | **16014.84** | **46274.97** |

- If your number is off, the usual bugs are: Euclidean‑vs‑shortest‑path mixup, 0/1‑based indexing, assign‑to‑unopened allowed, **unweighted** capacity, or (Ex.2) wrong cluster indicator.
- **Tiny sanity instance from the sheet:** n=3, d=[1,2,1], m=3, u=[2,4,1]. Customers 1 & 3 fit on facility 1 (1+1=2 ≤ 2); 1 & 2 do not (1+2=3 > 2). Valid: open 1 & 2; assign {1,3}→1, {2}→2.

---

## 10. Exam‑day playbook & how to get a good grade

### Your 3.5‑minute MP presentation (skeleton)
1. **Problem restatement** (~30s): capacitated facility location — open a subset of facilities (cost f_i, capacity u_i), assign each customer (demand d_j) to an open facility, minimize opening costs + travel distance.
2. **Preprocessing** (~45s): Euclidean edge weights → shortest‑path matrix via Dijkstra/Floyd–Warshall, fed as par data. Justify *why precompute* (distances are fixed → keeps the MIP small).
3. **Model** (~60s): decision vars `open`, `assign`; the three constraints (one‑per‑customer, assign≤open coupling, weighted capacity); the objective.
4. **(If Ex.2)** cluster‑discount indicator and the AND‑of‑three encoding (~30s).
5. **Results** (~30s): the three matched optima; solver = HiGHS.

### Likely MP Q&A (they can ask about *any* lecture content)
- **LP relaxation & integrality:** relax binaries to [0,1], solve LP (poly‑time Simplex), then Branch & Bound to integers. Why MIP is hard: 0‑1 ILP is NP‑complete; LP is polynomial.
- **Solvers:** HiGHS/Simplex/Interior Point for LP/MIP (Branch & Bound, Cutting Plane); Chuffed/Gecode are CP solvers (different paradigm). Be ready to justify **why HiGHS**.
- **Big‑M:** how it linearizes OR/conditional logic and why M must be “just large enough” (and how it powers your cluster discount).
- **CSP theory:** constraint network; consistency vs solvability vs extensibility; CSP NP‑completeness; forward checking vs arc consistency (AC subsumes FC, AC is directed); AC‑3 worklist; constraint‑graph decomposition (disconnected, acyclic/AcyclicCG, cutset conditioning) and their runtimes.
- **Modelling tricks:** implication `b1≤b2`, mutual exclusion `x1+x2≤1`, XOR `x1+x2=1`, makespan min‑max, two‑sided indicator activation.

### Isabelle exam Q&A (what they probe)
- Why does `add n 0 = n` need induction but `add 0 n = n` doesn’t? (recursion is on the first argument)
- What does the simplifier know automatically, and what must you feed it? (`fun`/`datatype` rules yes; other lemmas via `using`/`simp add:`)
- Intro vs elim rules: which rule proves `∃`, which *uses* it? (`exI` vs `exE`)
- Walk through your induction: name the cases, point at the IH, explain each `simp` step.

### How to actually get a *good* grade (not just pass)
1. **Finish everything with zero `sorry`/`undefined` and matching optima.** That’s the floor.
2. **Be able to explain every line out loud** — the oral is where good grades are won or lost. Practice the talks against a clock.
3. **Reproduce the solution files from scratch** at least once; recognition ≠ recall.
4. **Anticipate “why” questions.** For each constraint/lemma, know what breaks without it.
5. **Know the surrounding theory**, not just your one exercise — they explicitly reserve the right to ask about any lecture.
6. **Do both Isabelle files and both MP exercises** if time allows; breadth de‑risks the “pick one” ambiguity and impresses in Q&A.

### Common ways people lose points
- Leaving a `sorry`/`undefined`/red error in a `.thy` file (instant fail of that exercise).
- An MP model that gives the wrong objective (Euclidean instead of shortest‑path, indexing, unweighted capacity).
- Reciting a solution you can’t explain.
- Blanking on basic theory (LP vs MIP complexity, intro vs elim rules) in Q&A.

---

## 11. Appendix — quick‑reference cheat sheets

### Isabelle quick reference
```text
THEORY & DEFINITIONS
theory T imports Main begin … end          imports Add_Mult
datatype t = C1 | C2 "t" …                 type_synonym s = "…"
fun f :: "T1 ⇒ T2" where "f p1 = e1" | "f p2 = e2"
value "term"   term "…"   typ "…"   thm f.simps(2)[of a b]

INDUCTION SKELETON
proof (induction n)            proof (induction xs arbitrary: ys)
  case 0      … by simp          case Nil    … by simp
next                           next
  case (Suc n)                   case (Cons a xs)
  then show ?case by simp        then show ?case by simp
qed                            qed
recursion induction: (induction n rule: f.induct)   no-IH split: (cases xs) → ?thesis

ISAR KEYWORDS
proof - / proof (rule R) · fix · assume · have · show · next · qed
from (before) / using (after) · then/hence/thus · with · obtain x where "P x"
also/finally (… = prev RHS) · from ‹fact› · . (= by this) · .. (= by rule) · ?case/?thesis

AUTOMATIC METHODS (try in order): simp → auto/simp_all → blast (FOL-complete) → fastforce/force
modifiers: simp add: l1 l2 · simp del: · simp only:

LOGIC RULES (intro builds the goal, elim/dest use a fact)
∧  conjI | conjE  (conjunct1/2)        ∨  disjI1/disjI2 | disjE
⟶  impI  | impE   (mp)                 ¬  notI | notE
⟷  iffI  | iffE   (iffD1/2)            ∀  allI | allE  (spec)
∃  exI   | exE                          True TrueI   False FalseE
=  refl, sym, trans, subst, arg_cong, ext, fun_eq_iff
classical: ccontr, notnotD, excluded_middle, case_split
disjI1=left, disjI2=right · exI needs a witness · exE/allI use fix · impE gives 2 subgoals

ATTRIBUTES / COMBINATORS: [of t] [where x=t] [OF fact] [symmetric] · m+ m? m1,m2 m1;m2 m1|m2

GOLDEN RULES: lowercase qed · ?case inside induction · induct on the recursed argument ·
simp knows fun/datatype rules but NOT other lemmas (feed via using/simp add:) ·
right-identity (add n 0, app xs [], exp_Suc0_right) needs induction · NO sorry / undefined / red.
```

### MiniZinc quick reference
```text
PARAMETERS (fixed input)               DECISIONS (solver chooses)
int: n = 10;                           var bool: b;
float: P = 0.9;                        var 1..5: x;
array[1..m] of float: u = [...];       var float: amt;          % bound it: constraint amt>=0;
array[1..M,1..O] of float: c =         array[1..n] of var 1..5: a;
  [|1,2 |3,4|];                        array[1..n,1..m] of var bool: assign;

COMPREHENSIONS / AGGREGATES
[ e | i in 1..n, j in 1..m where cond ]
sum(i in 1..n)( d[i]*assign[i] )   forall(i in S)( ... )   max(...)  min(...)

CONSTRAINTS / OBJECTIVE / SOLVE
constraint forall(j in 1..n)( sum(i in 1..m)(assign[j,i]) = 1 );
constraint assign[j,i] <= open[i];                 % coupling / implication b1<=b2
constraint sum(j)( d[j]*assign[j,i] ) <= u[i];     % capacity
var float: obj = ...;   solve minimize(obj);  /  solve maximize(obj);  /  solve satisfy;
output [ "obj = \(obj)\n", show(assign) ];

GLOBALS:  include "alldifferent.mzn";  constraint alldifferent([ a[i] | i in 1..n ]);

MIP IDIOMS
big-M binary→continuous:  x <= U*y;            (y off ⇒ x=0)
implication binaries:     b1 <= b2;            (b1 ⇒ b2)
two-sided indicator:      L*y <= x  /\  x <= U*y;
disjunction (OR):         s_A >= R - M*(1-y_A);  s_B >= R - M*(1-y_B);  sum(y) >= 1;
not both: x1+x2<=1   ·   XOR: x1+x2=1   ·   flow: stored[t-1]+in = out+stored[t]

SOLVER: set HiGHS for LP/MIP (facility location). Chuffed/Gecode = CP.
PITFALLS: unbounded floats · 0/1-based indexing · Euclidean vs shortest-path ·
unweighted capacity · reversed implication · wrong big-M · = vs ≤/≥ in blending.
```

---

### Key file paths to keep open while studying
- **Isabelle exam:** `_extracted/exam-isabelle/exam-isabelle/Exam1.thy`, `Exam2.thy`, library `Add_Mult.thy`.
- **Isabelle best templates:** `Add_Mult.thy` (induction+simp), `…Sol1.thy` (mult ladder), `…Sol2_0.thy` (logic rules), `…Sol1_5.thy` (nested induction), `…Sol3.thy` (calc‑chain).
- **MiniZinc templates:** `_extracted/sheet-03-solution/mining.mzn` & `oil.mzn` (MIP idioms), `_extracted/sheet-01-solutions/platypus.mzn` (syntax + `alldifferent` + `solve satisfy`).
- **MP exam:** `_extracted/exam-mp/sheet.pdf` + `facility-{small,medium,big}.txt`.
- **MP theory for Q&A:** `handout.pdf`, `handout (1).pdf`, `handout (2).pdf`.

> Good luck. If you can (a) load both `.thy` files green with no `sorry`, (b) hit all six facility‑location optima, and (c) explain why each line is there — you’re set for a good grade. Build to those three checkpoints.
