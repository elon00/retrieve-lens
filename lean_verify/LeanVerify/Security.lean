import LeanVerify.Invariants
namespace LeanVerify
theorem retrieve_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : retrieve_lensMint st amt val = none := by
  simp [retrieve_lensMint, hLock]

theorem retrieve_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * retrieve_lensUnitCostWei) : retrieve_lensMint st amt val = none := by
  unfold retrieve_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem retrieve_lens_zero_owner_rejected (st : ContractState) :
    retrieve_lensAcceptOwner st 0 = none := by
  simp [retrieve_lensAcceptOwner]
end LeanVerify
