import LeanVerify.Invariants
namespace LeanVerify
theorem orderx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : orderxMint st amt val = none := by
  simp [orderxMint, hLock]

theorem orderx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * orderxUnitCostWei) : orderxMint st amt val = none := by
  unfold orderxMint
  simp [Nat.not_le_of_lt hUnder]

theorem orderx_zero_owner_rejected (st : ContractState) :
    orderxAcceptOwner st 0 = none := by
  simp [orderxAcceptOwner]
end LeanVerify
