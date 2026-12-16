# Countable partition ordinals for triangles

This is a standalone Lean port of the [research draft and original proof](https://github.com/JoaFoschiatti/erdos-592-lean/tree/b6c438f492801be37ade1e77672deb34932993a9) for [Erdős problem 592](https://www.erdosproblems.com/592).

## Statement to audit

[Challenge.lean](Challenge.lean) imports two Mathlib modules. It defines the order-sensitive partition relation and the full answer before stating the theorem. Its single intentional `sorry` marks what [Solution.lean](Solution.lean) has to prove. [Comparator](comparator.json) has one target, `Erdos592.erdos_592`, and no definition holes.

Let $β$ be a countable ordinal and set $α=ω^β$. In every red/blue colouring of pairs from $α$, must there be a red subset of order type $α$ or three vertices with all edges blue? The proposed answer is yes exactly in the following cases.

- $β=0,1,2$.
- $β=ω^γ$ and the Cantor normal form of $γ$, expanded with multiplicity, has one or two terms.
- $β=ω^γ$ and that expansion has three terms, each of which is $1$ or an epsilon number.

The case $β=1$ enters the definition via $γ=0$. For $β=0$ the ambient order has one point. A term $ω^ξ$ equals 1 precisely when $ξ=0$. It is fixed by exponentiation with base $ω$ precisely when $ω^ξ=ξ$, by strict monotonicity. Thus the code tests the exponents of the three summands. For example, $γ=3$ passes, $γ=ω+2$ fails, and $γ=ε_0+2$ passes.

The [graph definition](Ordinal592/Ramsey.lean) is the definition in [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures/blob/e7cc25ef7907e85531f9d50f775cf9f341359c46/FormalConjecturesForMathlib/SetTheory/Cardinal/SimpleGraph.lean). Complementary simple graphs encode the two colours. The red clique inherits the original order. The blue condition uses cardinality three. The theorem preserves the universe, countability assumption and quantifier order of the [catalogue entry](https://github.com/google-deepmind/formal-conjectures/blob/e7cc25ef7907e85531f9d50f775cf9f341359c46/FormalConjectures/ErdosProblems/592.lean). It makes no assertion for uncountable exponents.

## Mathematical background and proof outline

The [companion manuscript](https://github.com/JoaFoschiatti/erdos-592-lean/blob/b6c438f492801be37ade1e77672deb34932993a9/english/partition-ordinals.pdf) describes the argument in detail. Its §1 discusses Specker and Chang's early positive cases, the Galvin–Larson reduction and Schipperus's Theorems 28 and 29. Schipperus uses $β$ for our $γ$. His result on three terms concerns a blue clique of size four and leaves the triangle question at three terms. That last question motivates this classification.

1. **Exclusions.** A pattern colouring can force an edge inside every red candidate while preventing a blue triangle. [Cronologia](Ordinal592/Cronologia.lean) models the possible interleavings. [Encaje](Ordinal592/Encaje.lean) treats each position of a nonzero exponent that fails the fixed point condition. [Necesidad](Ordinal592/Necesidad.lean) joins these obstructions with the other exclusions.
2. **Positive transfer.** Three simultaneous readings of a finite word describe how to coordinate pairs of trees. Boundedly many shared marks give a finite record. The [tower](Ordinal592/Capacidad.lean) provides states of sufficient capacity at each finite height over an epsilon number. [Conservacion](Ordinal592/Conservacion.lean) and [Reservas](Ordinal592/Reservas.lean) keep pending conditions large after projection. The three games either give a blue triangle or allow extraction of a full red copy. [CambiarUniverso](Ordinal592/CambiarUniverso.lean) combines the ordinal arguments given a uniform word bound.
3. **Finite bound.** [UCompleto](Ordinal592/UCompleto.lean) assembles a bound of 15 for odd ternary words of arbitrary length. The [generator](generator/build.py) supplies candidate data. The elaborators represent large integers by balanced trees of shifts and bitwise unions with leaves of at most 2,048 bits. This bounds the cost of decimal conversion per literal in the standard Lean exporter. Lean elaborators construct terms, including [resolution steps](Ordinal592/EmitirK.lean). The kernel checks the resulting declarations. The theorem needs the upper bound alone. The separate optimality result and optional native computation in the original repository are outside this submission.

The table generator uses the finite-checking code from the same original project. Data files are build products and no compiled object is supplied.

The original [proof index](https://github.com/JoaFoschiatti/erdos-592-lean/blob/b6c438f492801be37ade1e77672deb34932993a9/english/proof-map.md) points to the earlier version. Here the main conclusion is in `Solution`, most sources are in `Ordinal592/`, and modules that read generated data are in `Tables/`. The large third exclusion is split at theorem boundaries. Visibility and proof elaboration have been adapted for Lean 4.37.0.

## Reproduce

Use Linux with the pinned Lean release, Python 3.11 or later and a C++17 compiler. Set `CXX` to the compiler path if needed. The certificate step uses about 7 GiB of temporary and generated data. Allow additional disk and memory for Mathlib, Lean objects and the export. The proof is computation-intensive. Reduce the worker count on memory-constrained machines.

```sh
export LEAN_NUM_THREADS=4
lake exe cache get Mathlib.Combinatorics.SimpleGraph.Clique Mathlib.SetTheory.Ordinal.Principal Mathlib.SetTheory.Cardinal.Ordinal Mathlib.Data.Nat.Pairing Mathlib.Data.Fintype.Powerset Mathlib.Data.Fintype.Pi Mathlib.Data.Fintype.Prod Mathlib.Data.Fintype.Sigma Mathlib.Data.Fintype.Option Mathlib.Data.Fintype.Sum Mathlib.Order.Filter.Ultrafilter.Basic Mathlib.Data.List.Sort
lake build Challenge
lake build Solution
```

Lake runs the generator as a prerequisite of the table modules. It produces the 1,821 files under `.lake/build/certificates/datos/` and checks their SHA-256 digests against [the original data manifest](generator/expected.sha256). Digests detect changes to generator output. They supply no mathematical premise. If an intermediate file is removed, run `lake clean` before rebuilding.

For a separate comparison use a fresh checkout, install Bubblewrap on Linux, and run the following command from the repository root.

```sh
lake comparator --config comparator.json
```

Comparator is configured to permit only `propext`, `Classical.choice` and `Quot.sound`. The statement and mathematical relevance still require human scrutiny.

## Provenance

JoaFoschiatti selected the problem, directed the project, sought external feedback and maintains the submission. The project-author field records that role. OpenAI Codex (gpt-6.3-astra) developed the mathematical arguments, wrote the proof and manuscript, generated the certificates, ran checks and prepared this port. The maintainer has not independently verified the mathematics. An external AI-assisted check addressed the original version. This port has no claim of human peer review, publication priority or registry acceptance.

The successor-tree approach drew on the [Plasma AI notes](https://erdosproblems.ai/wiki/problems/set_theory/E0592) and [Ali Uyar's related formalization](https://aliuyar.dev/math/ordinal-ramsey-erdos-118-591-lean4/). The proof imports neither project. [The metadata](formalization.yaml) records the principal sources and the relationship to the earlier development. [Apache 2.0](LICENSE) covers the submitted snapshot. The imported predicate retains the Formal Conjectures copyright notice. Cited works and external dependencies retain their own terms.
