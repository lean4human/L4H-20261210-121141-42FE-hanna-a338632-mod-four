-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.HannaA338632

private theorem hannaA338632Tail_eq_upstream (A : PowerSeries ℚ) (j r : ℕ) :
    hannaA338632Tail A j r = D5.S1.Recurrence.Invariants.HannaA338632.tail A j r := by
  induction r generalizing j with
  | zero => rfl
  | succ r ih =>
    simp only [hannaA338632Tail, D5.S1.Recurrence.Invariants.HannaA338632.tail, ih (j + 1)]

private theorem hannaA338632IsGF_iff_upstream (A : PowerSeries ℚ) :
    hannaA338632IsGF A ↔ D5.S1.Recurrence.Invariants.HannaA338632.IsGF A := by
  simp only [hannaA338632IsGF, D5.S1.Recurrence.Invariants.HannaA338632.IsGF,
    hannaA338632Tail_eq_upstream]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  have upstream := D5.S1.Recurrence.Invariants.HannaA338632.result
  unfold D5.S1.Recurrence.Invariants.HannaA338632.claim at upstream
  obtain ⟨⟨A, hA⟩, residues⟩ := upstream
  refine ⟨⟨A, (hannaA338632IsGF_iff_upstream A).mpr hA⟩, ?_⟩
  intro B hB n hn
  exact residues B ((hannaA338632IsGF_iff_upstream B).mp hB) n hn
