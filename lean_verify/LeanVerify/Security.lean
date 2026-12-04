import LeanVerify.Invariants
namespace LeanVerify
theorem axonx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : axonxMint st amt val = none := by
  simp [axonxMint, hLock]

theorem axonx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * axonxUnitCostWei) : axonxMint st amt val = none := by
  unfold axonxMint
  simp [Nat.not_le_of_lt hUnder]

theorem axonx_zero_owner_rejected (st : ContractState) :
    axonxAcceptOwner st 0 = none := by
  simp [axonxAcceptOwner]
end LeanVerify
