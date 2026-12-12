import Target

private theorem harmonic_reducible_at (k : ℕ) :
    let q := 3 ^ (k + 1)
    let n := 2 * q
    let indices := Finset.Icc 1 n
    let L := indices.lcm id
    1 ≤ n ∧ 1 < Nat.gcd (indices.sum fun i => L / i) L := by
  dsimp
  let q : ℕ := 3 ^ (k + 1)
  let n := 2 * q
  let indices := Finset.Icc 1 n
  let L := indices.lcm id
  change 1 ≤ n ∧ 1 < Nat.gcd (indices.sum fun i => L / i) L
  have hq : 0 < q := pow_pos (by decide) _
  have hn : 1 ≤ n := by dsimp [n]; omega
  have hq_mem : q ∈ indices := Finset.mem_Icc.mpr ⟨by omega, by dsimp [n]; omega⟩
  have hn_mem : n ∈ indices := Finset.mem_Icc.mpr ⟨hn, le_rfl⟩
  have hq_ne_n : q ≠ n := by dsimp [n]; omega
  have hdvd {i : ℕ} (hi : i ∈ indices) : i ∣ L := Finset.dvd_lcm hi
  have hthree : 3 ∣ q := by
    dsimp [q]
    rw [pow_succ]
    exact dvd_mul_left _ _
  let rest := (indices.erase n).erase q
  have hrest : 3 ∣ rest.sum (fun i => L / i) := by
    apply Finset.dvd_sum
    intro i hi
    have hi' := Finset.mem_erase.mp hi
    have hi'' := Finset.mem_erase.mp hi'.2
    by_contra hquot
    have hcoprime : Nat.Coprime q (L / i) :=
      ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hquot).pow_left _
    have hmultiple : q ∣ i * (L / i) := by
      rw [Nat.mul_div_cancel' (hdvd hi''.2)]
      exact hdvd hq_mem
    obtain ⟨m, hm⟩ := hcoprime.dvd_of_dvd_mul_right hmultiple
    have bounds := Finset.mem_Icc.mp hi''.2
    have hm_le : m ≤ 2 := by
      apply Nat.le_of_mul_le_mul_left _ hq
      calc
        q * m = i := hm.symm
        _ ≤ n := bounds.2
        _ = q * 2 := Nat.mul_comm _ _
    have hm_pos : 0 < m := by
      by_contra! hz
      have hz' : m = 0 := by omega
      simp [hz'] at hm
      omega
    have hm_cases : m = 1 ∨ m = 2 := by omega
    rcases hm_cases with rfl | rfl
    · exact hi'.1 (hm.trans (Nat.mul_one _))
    · exact hi''.1 (hm.trans (Nat.mul_comm _ _))
  have hpair : 3 ∣ L / q + L / n := by
    obtain ⟨c, hc⟩ := hdvd hn_mem
    have hq_eq : L = q * (2 * c) := by rw [hc]; dsimp [n]; ac_rfl
    have hfirst : L / q = 2 * c := by
      rw [hq_eq, Nat.mul_div_cancel_left _ hq]
    have hsecond : L / n = c := by
      rw [hc, Nat.mul_div_cancel_left _ (by omega)]
    rw [hfirst, hsecond]
    exact ⟨c, by omega⟩
  have hsum : 3 ∣ indices.sum (fun i => L / i) := by
    have eraseN := Finset.sum_erase_add indices (fun i => L / i) hn_mem
    have eraseQ := Finset.sum_erase_add (indices.erase n) (fun i => L / i)
      (Finset.mem_erase.mpr ⟨hq_ne_n, hq_mem⟩)
    have split : indices.sum (fun i => L / i) = rest.sum (fun i => L / i) + (L / q + L / n) := by
      rw [← eraseN, ← eraseQ, Nat.add_assoc]
    rw [split]
    exact dvd_add hrest hpair
  have hL : 0 < L := by
    apply Nat.pos_of_ne_zero
    intro hz
    obtain ⟨i, hi, hzero⟩ := Finset.lcm_eq_zero_iff.mp hz
    have hpos := (Finset.mem_Icc.mp hi).1
    change i = 0 at hzero
    omega
  have hcommon := Nat.dvd_gcd hsum (hthree.trans (hdvd hq_mem))
  exact ⟨hn, lt_of_lt_of_le (by decide)
    (Nat.le_of_dvd (Nat.gcd_pos_of_pos_right _ hL) hcommon)⟩

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  let indices : ℕ → ℕ := fun k => 2 * 3 ^ (k + 1)
  have increasing : StrictMono indices := by
    apply strictMono_nat_of_lt_succ
    intro k
    have hpow : 0 < (3 : ℕ) ^ (k + 1) := pow_pos (by decide) _
    change 2 * 3 ^ (k + 1) < 2 * 3 ^ (k + 1 + 1)
    rw [pow_succ (3 : ℕ) (k + 1)]
    omega
  exact Set.infinite_of_injective_forall_mem (f := indices) increasing.injective
    (fun k => harmonic_reducible_at k)
