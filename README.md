# Certified Upper Bound of `0.380855628332897942` for Erdős's Minimum Overlap Problem (Erdős Problem #36 / $C_{1b}$)

A **formally verified Lean 4.36.0 / Mathlib** proof of the continuous upper bound

$$C_{1b} \le \frac{775186069158899838746700177428097111}{2035380368545652430383954561054277632} < 0.380855628332897942$$

for Erdős's Minimum Overlap Problem (Erdős Problem #36 / constant $C_{1b}$), with **zero `sorry`**, **zero `native_decide`**, and **standard axioms only** (`[propext, Classical.choice, Quot.sound]`).

## Verified Theorem Statements (`Challenge.lean` / `Solution.lean`)

Let `IsValidWitness f` denote that `f : ℝ → ℝ` is measurable, `0 ≤ f ≤ 1`, supported on `[-1, 1]`, with `∫_{-1}^1 f = 1`, and let

$$\mathrm{OverlapInt}(f, x) = \int_{-1}^{1} f(t)\,(1 - f(t + x))\,\mathbf{1}_{[-1, 1]}(t + x)\,dt.$$

In `Solution.lean`, we prove:
- `Erdos36UB.erdos_36_upper_exact`: `∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, OverlapInt f x ≤ ubExact`
- `Erdos36UB.erdos_36_upper_decimal`: `∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2 : ℝ) 2, OverlapInt f x < ubDecimal`
- `Erdos36UB.erdos_36_upper_exact_all`: `∃ f : ℝ → ℝ, IsValidWitness f ∧ ∀ x : ℝ, OverlapInt f x ≤ ubExact`

where:
- `ubExact = 775186069158899838746700177428097111 / 2035380368545652430383954561054277632 = 0.380855628332897941915025049941...`
- `ubDecimal = 380855628332897942 / 1000000000000000000`
- Exact integer witness parameters: $N = 9{,}633{,}792 = 147 \times 65{,}536$, $D = 2^{50} = 1{,}125{,}899{,}906{,}842{,}624$, $T_{\max} = 2325558207476699516240100532284291333$ (attained at shift $k = +3{,}941{,}648$).

This improves on the previously published Lean 4.36.0 upper bound `0.380855628332898537` (`jsamar/erdos36-upper-bound-lean4`) by `-5.9440e-16` on the same $N = 9{,}633{,}792$, $D = 2^{50}$ grid.

## Witness Discovery & Companion `D = 10^18` Refinement

1. **Discovery:** Starting from the public Apache-2.0 $N = 9{,}633{,}792$ baseline, spectral lag diagnostics revealed a mod-8 shift-parity gap (all 16,590 near-peak shifts within $10^{-15}$ of the maximum lay in $k \equiv 0 \pmod 8$, while $k \not\equiv 0 \pmod 8$ sat $4.4\times 10^{-16}$ to $1.9\times 10^{-15}$ lower). Two rounds of cold-start 80-bit `long double` OpenMP packed real-FFT + free-subspace Projected L-BFGS with Kahan-compensated capped-simplex projection reduced the continuous overlap to `0.380855628332897922*` at $D = 10^{18}$ (archived with triple independent zero-float NTT/Python verifiers in [`pangjiea/erdos-1b-record`](https://github.com/pangjiea/erdos-1b-record)) and `0.380855628332897942` when rounded with exact mass conservation to $D = 2^{50}$ for Lean 4.36.0 verification here.
2. **Formal Proof Architecture:** Reuses the Apache-2.0 Lean 4.36.0 / Mathlib proof infrastructure (`StepBridge.lean`, `Kronecker.lean`, `DiscreteBridge.lean`, `DirectConv.lean`, `DirectConvZip.lean`) of J. P. Samar (`jsamar/erdos36-upper-bound-lean4`), with regenerated 126-bit Kronecker-packed witness shards (`DirectData/A00..B20.lean`, `DirectData/All.lean`, `DirectCert/PairShard00..20.lean`) and unchained leaf `DirectData`/`ConvShard` imports for full multi-core parallelism.

## Verification

```bash
lake exe cache get
lake build Solution
lake env lean VerifyAll.lean
```

> **Memory note:** Because leaf `DirectData` and `ConvShard` modules have independent imports for fast multi-core builds (finishing in ~15 min total on a 48-core / 512 GB server), on 32 GB machines limit concurrency via `taskset -c 0 lake build Solution` (each shard peaks under 10–12 GB RAM).

Expected output of `lake env lean VerifyAll.lean` (exit code `0`):
```text
Erdos36UB.erdos_36_upper_exact : ∃ f,
  Erdos36UB.IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2) 2, Erdos36UB.OverlapInt f x ≤ Erdos36UB.ubExact
Erdos36UB.erdos_36_upper_decimal : ∃ f,
  Erdos36UB.IsValidWitness f ∧ ∀ x ∈ Set.Icc (-2) 2, Erdos36UB.OverlapInt f x < Erdos36UB.ubDecimal
def Erdos36UB.ubExact : ℝ :=
775186069158899838746700177428097111 / 2035380368545652430383954561054277632
def Erdos36UB.ubDecimal : ℝ :=
380855628332897942 / 1000000000000000000
'Erdos36UB.erdos_36_upper_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'Erdos36UB.erdos_36_upper_decimal' depends on axioms: [propext, Classical.choice, Quot.sound]
'Erdos36UB.erdos_36_upper_exact_all' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## File SHA-256 Checksums

- `Challenge.lean`: `5217c41a9b622610d92ce34ac596e8f04c1c45fa360c336f5b096d0ebdb83632`
- `Solution.lean`: `c8d09a3051bea9a79f433fdd950346c46c0be5c2349293350627929f59c9ad0d`
- `VerifyAll.lean`: `2b4350af9f81110821fd8798cddeca162d1bc40d27074f3e36be4a0b2dc0d86e`
- `Erdos36UpperBound.lean`: `e0835f4d7b752dcd0d7fd821c8d1f3d8a7ac97612bade85db61ad1f0892dcfcb`
- `Erdos36UpperBound/Defs.lean`: `72466ad9049ab7553711cfe3fc4a0a33d8f4aa262824270ce1fc7736070a4d35`
- `Erdos36UpperBound/DirectData/All.lean`: `525944b70eb434a26fd325b2aa778a8bb0e08e76ac569cc9442a7ed05c12e0e8`

## Attribution & License

Apache-2.0 (see `LICENSE`). The Lean 4.36.0 / Mathlib proof framework (`StepBridge.lean`, `Kronecker.lean`, `DiscreteBridge.lean`, `DirectConv.lean`, `DirectConvZip.lean`, `FermatNTT.lean`, `Solution.lean`, and shard structure) is adapted from [`jsamar/erdos36-upper-bound-lean4`](https://github.com/jsamar/erdos36-upper-bound-lean4) (Copyright 2026 J. P. Samar, Apache-2.0). Witness optimization, parity-gap analysis, Lean shard regeneration, and verification were prepared by `@pangjiea` with AI assistance (Google DeepMind Antigravity).
