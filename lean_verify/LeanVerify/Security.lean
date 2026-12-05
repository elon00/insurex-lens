import LeanVerify.Invariants
namespace LeanVerify
theorem insurex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : insurex_lensMint st amt val = none := by
  simp [insurex_lensMint, hLock]

theorem insurex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * insurex_lensUnitCostWei) : insurex_lensMint st amt val = none := by
  unfold insurex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem insurex_lens_zero_owner_rejected (st : ContractState) :
    insurex_lensAcceptOwner st 0 = none := by
  simp [insurex_lensAcceptOwner]
end LeanVerify
