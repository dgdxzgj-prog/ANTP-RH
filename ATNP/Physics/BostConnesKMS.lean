module

public import ATNP.Physics.BostConnesDynamics
public import Mathlib.Analysis.Analytic.IsolatedZeros
public import Mathlib.Analysis.Complex.CauchyIntegral

@[expose] public section

/-!
# The KMS condition for `(closure(bcAlg), σ)` in analytic-element form (Month 06 · Week 03)

1. **`BCRep` structure equalities.** `BCRep.ext`, `BCRep.twist_zero`, `BCRep.twist_add`.
2. **Monomials.** `bcMono n r m = μ_n e(r) μ_m^*`. Commutation rules `e(r) μ_c = μ_c e(cr)`,
   `μ_b^* e(s) = e(bs) μ_b^*`; products of monomials are monomials (`bcMono_mul`, via a gcd
   decomposition and the Week 01 coprime commutation); `(μ_n e(r) μ_m^*)^* = μ_m e(-r) μ_n^*`.
   Hence **`bcAlg` is the linear span of the monomials** (`bcAlg_eq_bcMonoAlg`).
3. **Entire analytic elements.** `IsEntireExt b F`: `F : ℂ → B(ℓ²)` is entire and `F t = σ_t(b)` for
   real `t`. The extension is unique (`IsEntireExt.unique`, identity theorem), so
   `σ_{iβ}(b) := F(iβ)` is well defined. Every `b ∈ bcAlg` has one (`exists_entireExt`), with
   `σ_z(b) ∈ bcAlg` for all `z` (`entireExt_mem_bcAlg`); on monomials
   `σ_z(μ_n e(r) μ_m^*) = e^{iz(log n - log m)} μ_n e(r) μ_m^*`.
4. **KMS condition.** `ω_β(a σ_{iβ}(b)) = ω_β(b a)` for `b ∈ bcAlg` and every bounded `a`
   (`kms_entireExt`).
5. **C*-dynamical system.** `𝒜 = closure(bcAlg)` (`bcCStarAlg`), `σ` restricted to `𝒜`
   (`bcEvolA`: `⋆`-homomorphisms, group law, isometric, `t ↦ σ_t(a)` norm continuous), `ω_β`
   restricted to `𝒜` (`kmsStateA`: a state, `σ`-invariant). `BCKMSCondition β ω` is the
   analytic-element form of the KMS condition (Bratteli–Robinson vol. 2, definition via entire
   analytic elements; number to be checked); `isBCKMSState_kmsStateA`.

**Boundary.** `𝒜` is the closure of the image of the regular representation, **not** the
universal Bost–Connes C*-algebra. Only the analytic-element form of the KMS condition is proved;
its equivalence with the strip-function form on all of `𝒜` is a literature result that is not
formalised here. One KMS state per `β > 1`; no uniqueness, no classification of KMS states and
no phase transition.
-/

noncomputable section
namespace ATNP

open scoped ComplexConjugate InnerProductSpace
open Filter Topology
open scoped ComplexOrder

/-! ### `BCRep`: structure equalities for the twist -/

namespace BCRep

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

theorem ext {ρ σ : BCRep H} (he : ρ.e = σ.e) (hμ : ρ.μ = σ.μ) : ρ = σ := by
  cases ρ; cases σ; cases he; cases hμ; rfl

theorem twist_zero (ρ : BCRep H) : ρ.twist 0 = ρ := ext rfl (funext ρ.twist_zero_μ)

theorem twist_add (ρ : BCRep H) (t s : ℝ) : ρ.twist (t + s) = (ρ.twist s).twist t :=
  ext rfl (funext fun n => (ρ.twist_twist_μ t s n).symm)

end BCRep

/-! ### Monomials `μ_n e(r) μ_m^*` -/

theorem adjoint_mul' (A B : L2PNat →L[ℂ] L2PNat) : (A * B).adjoint = B.adjoint * A.adjoint := by
  simp only [← ContinuousLinearMap.star_eq_adjoint, star_mul]

/-- `e(r) μ_c = μ_c e(c r)`. -/
theorem bcPhase_mul_bcIso (r : RatCircle) (c : ℕ+) :
    bcPhase r * bcIso c = bcIso c * bcPhase ((c : ℕ) • r) := by
  ext f j
  rw [mul_apply_eq_comp, mul_apply_eq_comp, bcPhase_apply]
  rcases pnat_dvd_cases c j with ⟨k, rfl⟩ | h
  · rw [bcIso_apply_mul, bcIso_apply_mul, bcPhase_apply, bcChar_nsmul]
  · rw [bcIso_apply_of_not_dvd _ _ h, bcIso_apply_of_not_dvd _ _ h, mul_zero]

/-- `μ_b^* e(s) = e(b s) μ_b^*`. -/
theorem adjoint_bcIso_mul_bcPhase (b : ℕ+) (s : RatCircle) :
    (bcIso b).adjoint * bcPhase s = bcPhase ((b : ℕ) • s) * (bcIso b).adjoint := by
  have h := congrArg ContinuousLinearMap.adjoint (bcPhase_mul_bcIso (-s) b)
  rwa [adjoint_mul', adjoint_mul', adjoint_bcPhase, adjoint_bcPhase, neg_neg, smul_neg,
    neg_neg] at h

theorem adjoint_bcIso_mul_bcIso_gcd (g b c : ℕ+) (h : Nat.Coprime b c) :
    (bcIso (g * b)).adjoint * bcIso (g * c) = bcIso c * (bcIso b).adjoint := by
  rw [← bcIso_mul g b, ← bcIso_mul g c, adjoint_mul', mul_assoc, ← mul_assoc (bcIso g).adjoint,
    adjoint_bcIso_mul_bcIso, one_mul, bcIso_mul_adjoint_comm h.symm]

/-- The monomial `μ_n e(r) μ_m^*`. -/
def bcMono (n : ℕ+) (r : RatCircle) (m : ℕ+) : L2PNat →L[ℂ] L2PNat :=
  bcIso n * bcPhase r * (bcIso m).adjoint

theorem bcMono_mul_of_coprime (a d g b c : ℕ+) (r s : RatCircle) (h : Nat.Coprime b c) :
    bcMono a r (g * b) * bcMono (g * c) s d =
      bcMono (a * c) ((c : ℕ) • r + (b : ℕ) • s) (d * b) := by
  simp only [bcMono]
  rw [← bcIso_mul a c, bcPhase_add, ← bcIso_mul d b, adjoint_mul']
  simp only [mul_assoc]
  rw [← mul_assoc (bcIso (g * b)).adjoint (bcIso (g * c)), adjoint_bcIso_mul_bcIso_gcd g b c h,
    mul_assoc, ← mul_assoc (bcPhase r) (bcIso c), bcPhase_mul_bcIso, mul_assoc,
    ← mul_assoc (bcIso b).adjoint (bcPhase s), adjoint_bcIso_mul_bcPhase, mul_assoc]

/-- Monomials are closed under multiplication. -/
theorem bcMono_mul (a b c d : ℕ+) (r s : RatCircle) :
    ∃ n r' m, bcMono a r b * bcMono c s d = bcMono n r' m := by
  obtain ⟨b', c', hcop, hb, hc⟩ := Nat.exists_coprime (b : ℕ) (c : ℕ)
  have hg : 0 < Nat.gcd b c := Nat.gcd_pos_of_pos_left _ b.pos
  generalize Nat.gcd (b : ℕ) c = g0 at hg hb hc
  have hb' : 0 < b' := Nat.pos_of_mul_pos_right (hb ▸ b.pos)
  have hc' : 0 < c' := Nat.pos_of_mul_pos_right (hc ▸ c.pos)
  lift g0 to ℕ+ using hg
  lift b' to ℕ+ using hb'
  lift c' to ℕ+ using hc'
  have hbB : b = g0 * b' := PNat.eq (by rw [PNat.mul_coe, hb, mul_comm])
  have hcC : c = g0 * c' := PNat.eq (by rw [PNat.mul_coe, hc, mul_comm])
  refine ⟨a * c', (c' : ℕ) • r + (b' : ℕ) • s, d * b', ?_⟩
  rw [hbB, hcC]
  exact bcMono_mul_of_coprime a d g0 b' c' r s hcop

theorem adjoint_bcMono (n : ℕ+) (r : RatCircle) (m : ℕ+) :
    (bcMono n r m).adjoint = bcMono m (-r) n := by
  rw [bcMono, adjoint_mul', adjoint_mul', ContinuousLinearMap.adjoint_adjoint, adjoint_bcPhase,
    bcMono, mul_assoc]

theorem bcMono_one_zero_one : bcMono 1 0 1 = 1 := by
  rw [bcMono, bcIso_one, bcPhase_zero, ← ContinuousLinearMap.star_eq_adjoint, star_one, one_mul,
    one_mul]

theorem bcPhase_eq_bcMono (r : RatCircle) : bcPhase r = bcMono 1 r 1 := by
  rw [bcMono, bcIso_one, ← ContinuousLinearMap.star_eq_adjoint, star_one, one_mul, mul_one]

theorem bcIso_eq_bcMono (n : ℕ+) : bcIso n = bcMono n 0 1 := by
  rw [bcMono, bcIso_one, bcPhase_zero, ← ContinuousLinearMap.star_eq_adjoint, star_one, mul_one,
    mul_one]

/-! ### The monomials span `bcAlg` -/

/-- The set of monomials `μ_n e(r) μ_m^*`. -/
def bcMonoSet : Set (L2PNat →L[ℂ] L2PNat) :=
  Set.range fun p : ℕ+ × RatCircle × ℕ+ => bcMono p.1 p.2.1 p.2.2

theorem bcMono_mem_bcMonoSet (n : ℕ+) (r : RatCircle) (m : ℕ+) : bcMono n r m ∈ bcMonoSet :=
  ⟨(n, r, m), rfl⟩

theorem mul_mem_span_bcMonoSet {x y : L2PNat →L[ℂ] L2PNat}
    (hx : x ∈ Submodule.span ℂ bcMonoSet) (hy : y ∈ Submodule.span ℂ bcMonoSet) :
    x * y ∈ Submodule.span ℂ bcMonoSet := by
  have h := Submodule.mul_mem_mul hx hy
  rw [Submodule.span_mul_span] at h
  refine Submodule.span_mono ?_ h
  rw [Set.mul_subset_iff]
  rintro _ ⟨⟨a, r, b⟩, rfl⟩ _ ⟨⟨c, s, d⟩, rfl⟩
  obtain ⟨n, r', m, h⟩ := bcMono_mul a b c d r s
  exact h ▸ bcMono_mem_bcMonoSet n r' m

theorem star_mem_span_bcMonoSet {x : L2PNat →L[ℂ] L2PNat}
    (hx : x ∈ Submodule.span ℂ bcMonoSet) : star x ∈ Submodule.span ℂ bcMonoSet := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨n, r, m⟩, rfl⟩ := hx
    rw [ContinuousLinearMap.star_eq_adjoint, adjoint_bcMono]
    exact Submodule.subset_span (bcMono_mem_bcMonoSet m (-r) n)
  | zero => rw [star_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [star_add]; exact add_mem hx hy
  | smul c x _ hx => rw [star_smul]; exact Submodule.smul_mem _ _ hx

/-- The linear span of the monomials, as a `⋆`-subalgebra. -/
def bcMonoAlg : StarSubalgebra ℂ (L2PNat →L[ℂ] L2PNat) where
  carrier := Submodule.span ℂ bcMonoSet
  mul_mem' := mul_mem_span_bcMonoSet
  add_mem' := add_mem
  algebraMap_mem' c := by
    rw [Algebra.algebraMap_eq_smul_one, ← bcMono_one_zero_one]
    exact Submodule.smul_mem _ _ (Submodule.subset_span (bcMono_mem_bcMonoSet 1 0 1))
  star_mem' := star_mem_span_bcMonoSet

theorem bcMono_mem_bcAlg (n : ℕ+) (r : RatCircle) (m : ℕ+) : bcMono n r m ∈ bcAlg := by
  refine mul_mem (mul_mem (bcIso_mem_bcAlg n) (bcPhase_mem_bcAlg r)) ?_
  rw [← ContinuousLinearMap.star_eq_adjoint]
  exact star_mem (bcIso_mem_bcAlg m)

/-- **`bcAlg` is the linear span of the monomials `μ_n e(r) μ_m^*`.** -/
theorem bcAlg_eq_bcMonoAlg : bcAlg = bcMonoAlg := by
  refine le_antisymm (StarAlgebra.adjoin_le ?_) fun x hx => ?_
  · rintro _ (⟨r, rfl⟩ | ⟨n, rfl⟩)
    · rw [bcPhase_eq_bcMono]; exact Submodule.subset_span (bcMono_mem_bcMonoSet 1 r 1)
    · rw [bcIso_eq_bcMono]; exact Submodule.subset_span (bcMono_mem_bcMonoSet n 0 1)
  · change x ∈ Submodule.span ℂ bcMonoSet at hx
    induction hx using Submodule.span_induction with
    | mem x hx => obtain ⟨⟨n, r, m⟩, rfl⟩ := hx; exact bcMono_mem_bcAlg n r m
    | zero => exact zero_mem _
    | add x y _ _ hx hy => exact add_mem hx hy
    | smul c x _ hx => exact bcAlg.smul_mem hx c

theorem mem_bcAlg_iff {x : L2PNat →L[ℂ] L2PNat} : x ∈ bcAlg ↔ x ∈ Submodule.span ℂ bcMonoSet := by
  rw [bcAlg_eq_bcMonoAlg]; rfl

/-! ### Entire analytic elements -/

/-- `σ_t(μ_n e(r) μ_m^*) = n^{it} m^{-it} μ_n e(r) μ_m^*`. -/
theorem bcEvol_bcMono (t : ℝ) (n : ℕ+) (r : RatCircle) (m : ℕ+) :
    bcEvol t (bcMono n r m) =
      (phase arithEnergy t n * phase arithEnergy (-t) m) • bcMono n r m := by
  rw [bcMono, map_mul, map_mul, bcEvol_bcIso, bcEvol_bcPhase, bcEvol_bcIsoAdj, smul_mul_assoc,
    smul_mul_assoc, mul_smul_comm, smul_smul, mul_comm]

/-- The entire extension of `t ↦ n^{it} m^{-it}`: `z ↦ e^{iz(log n - log m)}`. -/
def monoCoef (n m : ℕ+) (z : ℂ) : ℂ :=
  Complex.exp (Complex.I * z * ((arithEnergy n : ℂ) - arithEnergy m))

theorem monoCoef_ofReal (n m : ℕ+) (t : ℝ) :
    monoCoef n m t = phase arithEnergy t n * phase arithEnergy (-t) m := by
  rw [monoCoef, phase, phase, ← Complex.exp_add]
  congr 1; push_cast; ring

theorem differentiable_monoCoef (n m : ℕ+) : Differentiable ℂ (monoCoef n m) := by
  unfold monoCoef; fun_prop

theorem monoCoef_mul_I (β : ℝ) (n m : ℕ+) :
    monoCoef n m (β * Complex.I) = ((((n : ℕ) : ℝ) ^ (-β) * ((m : ℕ) : ℝ) ^ β : ℝ) : ℂ) := by
  rw [Real.rpow_def_of_pos (by positivity), Real.rpow_def_of_pos (by positivity), ← Real.exp_add,
    Complex.ofReal_exp, monoCoef]
  congr 1
  simp only [arithEnergy]
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- `F` is an entire extension of `t ↦ σ_t(b)`. -/
def IsEntireExt (b : L2PNat →L[ℂ] L2PNat) (F : ℂ → L2PNat →L[ℂ] L2PNat) : Prop :=
  Differentiable ℂ F ∧ ∀ t : ℝ, F t = bcEvol t b

theorem tendsto_ofReal_nhdsNE : Tendsto (fun t : ℝ => (t : ℂ)) (𝓝[≠] 0) (𝓝[≠] 0) :=
  tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    ((Complex.continuous_ofReal.tendsto' 0 0 Complex.ofReal_zero).mono_left nhdsWithin_le_nhds)
    (eventually_nhdsWithin_of_forall fun _ ht => Complex.ofReal_ne_zero.mpr ht)

/-- The entire extension is unique (identity theorem: two entire functions agreeing on `ℝ`). -/
theorem IsEntireExt.unique {b : L2PNat →L[ℂ] L2PNat} {F G : ℂ → L2PNat →L[ℂ] L2PNat}
    (hF : IsEntireExt b F) (hG : IsEntireExt b G) : F = G := by
  refine AnalyticOnNhd.eq_of_frequently_eq (z₀ := 0) (fun z _ => hF.1.analyticAt z)
    (fun z _ => hG.1.analyticAt z) ?_
  refine tendsto_ofReal_nhdsNE.frequently (Eventually.frequently (Eventually.of_forall fun t => ?_))
  rw [hF.2, hG.2]

theorem isEntireExt_bcMono (n : ℕ+) (r : RatCircle) (m : ℕ+) :
    IsEntireExt (bcMono n r m) fun z => monoCoef n m z • bcMono n r m :=
  ⟨(differentiable_monoCoef n m).smul_const _, fun t => by
    simp only; rw [monoCoef_ofReal, bcEvol_bcMono]⟩

/-! ### The KMS condition in analytic-element form -/

theorem exists_entireExt_kms {β : ℝ} (hβ : 1 < β) {b : L2PNat →L[ℂ] L2PNat}
    (hb : b ∈ Submodule.span ℂ bcMonoSet) :
    ∃ F, IsEntireExt b F ∧ (∀ z, F z ∈ Submodule.span ℂ bcMonoSet) ∧
      ∀ a, kmsState hβ (a * F (β * Complex.I)) = kmsState hβ (b * a) := by
  induction hb using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨n, r, m⟩, rfl⟩ := hx
    refine ⟨_, isEntireExt_bcMono n r m, fun z => Submodule.smul_mem _ _
      (Submodule.subset_span (bcMono_mem_bcMonoSet n r m)), fun a => ?_⟩
    change _ = kmsState hβ (bcMono n r m * a)
    rw [mul_smul_comm, map_smul, monoCoef_mul_I, smul_eq_mul, bcMono, kms_monomial]
  | zero =>
    exact ⟨0, ⟨differentiable_const 0, fun t => by rw [map_zero]; rfl⟩, fun _ => zero_mem _,
      fun a => by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨F, hF, hFm, hFk⟩ := hx
    obtain ⟨G, hG, hGm, hGk⟩ := hy
    refine ⟨F + G, ⟨hF.1.add hG.1, fun t => by rw [Pi.add_apply, hF.2, hG.2, map_add]⟩,
      fun z => add_mem (hFm z) (hGm z), fun a => ?_⟩
    rw [Pi.add_apply, mul_add, map_add, hFk, hGk, add_mul, map_add]
  | smul c x _ hx =>
    obtain ⟨F, hF, hFm, hFk⟩ := hx
    refine ⟨c • F, ⟨hF.1.const_smul c, fun t => by rw [Pi.smul_apply, hF.2, map_smul]⟩,
      fun z => Submodule.smul_mem _ _ (hFm z), fun a => ?_⟩
    rw [Pi.smul_apply, mul_smul_comm, map_smul, hFk, smul_mul_assoc, map_smul]

/-- Every element of `bcAlg` is an **entire analytic element** for `σ`. -/
theorem exists_entireExt {b : L2PNat →L[ℂ] L2PNat} (hb : b ∈ bcAlg) : ∃ F, IsEntireExt b F :=
  let ⟨F, hF, _, _⟩ := exists_entireExt_kms (β := 2) (by norm_num) (mem_bcAlg_iff.mp hb)
  ⟨F, hF⟩

/-- **KMS condition, analytic-element form**: for `b ∈ bcAlg` with entire extension `F`
(`σ_{iβ}(b) := F(iβ)`, well defined by `IsEntireExt.unique`) and every bounded `a`,
`ω_β(a σ_{iβ}(b)) = ω_β(b a)`. -/
theorem kms_entireExt {β : ℝ} (hβ : 1 < β) {b : L2PNat →L[ℂ] L2PNat} (hb : b ∈ bcAlg)
    {F : ℂ → L2PNat →L[ℂ] L2PNat} (hF : IsEntireExt b F) (a : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ (a * F (β * Complex.I)) = kmsState hβ (b * a) := by
  obtain ⟨F₀, hF₀, -, hk⟩ := exists_entireExt_kms hβ (mem_bcAlg_iff.mp hb)
  rw [hF.unique hF₀]
  exact hk a

/-- `σ_z(b) ∈ bcAlg` for every `z ∈ ℂ`; in particular `σ_{iβ}(b) ∈ bcAlg`. -/
theorem entireExt_mem_bcAlg {b : L2PNat →L[ℂ] L2PNat} (hb : b ∈ bcAlg)
    {F : ℂ → L2PNat →L[ℂ] L2PNat} (hF : IsEntireExt b F) (z : ℂ) : F z ∈ bcAlg := by
  obtain ⟨F₀, hF₀, hm, -⟩ := exists_entireExt_kms (β := 2) (by norm_num) (mem_bcAlg_iff.mp hb)
  rw [hF.unique hF₀, mem_bcAlg_iff]
  exact hm z

/-! ### The C*-dynamical system on the closure and the restricted state -/

/-- The C*-algebra `𝒜 = closure(bcAlg)` (image of the regular representation, not the universal
Bost–Connes algebra). -/
abbrev bcCStarAlg : StarSubalgebra ℂ (L2PNat →L[ℂ] L2PNat) := bcAlg.topologicalClosure

theorem isClosed_bcCStarAlg : IsClosed (bcCStarAlg : Set (L2PNat →L[ℂ] L2PNat)) :=
  bcAlg.isClosed_topologicalClosure

/-- `σ_t` restricted to `𝒜`. -/
def bcEvolA (t : ℝ) : bcCStarAlg →⋆ₐ[ℂ] bcCStarAlg :=
  ((bcEvol t).toStarAlgHom.comp bcCStarAlg.subtype).codRestrict bcCStarAlg
    fun a => bcEvol_mem_bcAlg_closure t a.prop

theorem coe_bcEvolA (t : ℝ) (a : bcCStarAlg) : (bcEvolA t a : L2PNat →L[ℂ] L2PNat) = bcEvol t a :=
  rfl

theorem bcEvolA_zero (a : bcCStarAlg) : bcEvolA 0 a = a :=
  Subtype.ext (by rw [coe_bcEvolA, bcEvol_zero])

theorem bcEvolA_add (t s : ℝ) (a : bcCStarAlg) : bcEvolA (t + s) a = bcEvolA t (bcEvolA s a) :=
  Subtype.ext (by rw [coe_bcEvolA, coe_bcEvolA, coe_bcEvolA, bcEvol_add])

theorem norm_bcEvolA (t : ℝ) (a : bcCStarAlg) : ‖bcEvolA t a‖ = ‖a‖ := norm_bcEvol t a

/-- `(𝒜, σ)` is a C*-dynamical system: `t ↦ σ_t(a)` is norm continuous for every `a ∈ 𝒜`. -/
theorem continuous_bcEvolA (a : bcCStarAlg) : Continuous fun t => bcEvolA t a :=
  (continuous_bcEvol_of_mem_closure a.prop).subtype_mk _

/-- `ω_β` restricted to `𝒜`. -/
def kmsStateA {β : ℝ} (hβ : 1 < β) : bcCStarAlg →L[ℂ] ℂ :=
  (kmsState hβ).comp (bcCStarAlg.toSubalgebra.toSubmodule.subtypeL)

theorem kmsStateA_apply {β : ℝ} (hβ : 1 < β) (a : bcCStarAlg) : kmsStateA hβ a = kmsState hβ a :=
  rfl

theorem kmsStateA_one {β : ℝ} (hβ : 1 < β) : kmsStateA hβ 1 = 1 := kmsState_one hβ

theorem kmsStateA_star_mul_self_nonneg {β : ℝ} (hβ : 1 < β) (a : bcCStarAlg) :
    0 ≤ kmsStateA hβ (star a * a) := kmsState_star_mul_self_nonneg hβ a

theorem kmsStateA_bcEvolA {β : ℝ} (hβ : 1 < β) (t : ℝ) (a : bcCStarAlg) :
    kmsStateA hβ (bcEvolA t a) = kmsStateA hβ a := kmsState_bcEvol hβ t a

/-- **The (σ, β)-KMS condition for `(𝒜, σ)`, analytic-element form** (the definition in
Bratteli–Robinson, vol. 2, via entire analytic elements; theorem number to be checked): there is
a `σ`-invariant `⋆`-subalgebra `M ⊆ 𝒜`, norm dense in `𝒜`, of entire analytic elements, with
`ω(a σ_{iβ}(b)) = ω(b a)` for all `a, b ∈ M`. The strip-function form on all of `𝒜` is not
stated here. -/
def BCKMSCondition (β : ℝ) (ω : bcCStarAlg →L[ℂ] ℂ) : Prop :=
  ∃ M : StarSubalgebra ℂ (L2PNat →L[ℂ] L2PNat), ∃ hM : M ≤ bcCStarAlg,
    bcCStarAlg ≤ M.topologicalClosure ∧
    (∀ t, ∀ b ∈ M, bcEvol t b ∈ M) ∧
    (∀ b ∈ M, ∃ F, IsEntireExt b F) ∧
    (∀ a (ha : a ∈ M) b (hb : b ∈ M) F, IsEntireExt b F →
      ∃ hF : F (β * Complex.I) ∈ bcCStarAlg,
        ω (⟨a, hM ha⟩ * ⟨F (β * Complex.I), hF⟩) = ω (⟨b, hM hb⟩ * ⟨a, hM ha⟩))

/-- **R8 / R10**: `ω_β` restricted to `𝒜` satisfies the KMS condition, with `M = bcAlg`. -/
theorem bcKMSCondition_kmsStateA {β : ℝ} (hβ : 1 < β) : BCKMSCondition β (kmsStateA hβ) :=
  ⟨bcAlg, bcAlg.le_topologicalClosure, le_rfl, fun t _ hb => bcEvol_mem_bcAlg t hb,
    fun _ hb => exists_entireExt hb, fun a _ _ hb _ hF =>
      ⟨bcAlg.le_topologicalClosure (entireExt_mem_bcAlg hb hF _), kms_entireExt hβ hb hF a⟩⟩

/-- A **(σ, β)-KMS state on `𝒜`**: a continuous linear functional that is a state (`ω(1) = 1`,
`ω(a^* a) ≥ 0`) and satisfies `BCKMSCondition`. (`BCKMSCondition` alone also holds for `ω = 0`.) -/
def IsBCKMSState (β : ℝ) (ω : bcCStarAlg →L[ℂ] ℂ) : Prop :=
  ω 1 = 1 ∧ (∀ a, 0 ≤ ω (star a * a)) ∧ BCKMSCondition β ω

theorem isBCKMSState_kmsStateA {β : ℝ} (hβ : 1 < β) : IsBCKMSState β (kmsStateA hβ) :=
  ⟨kmsStateA_one hβ, kmsStateA_star_mul_self_nonneg hβ, bcKMSCondition_kmsStateA hβ⟩

end ATNP
