import LeanVerify.Invariants
namespace LeanVerify
theorem worldx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : worldxMint st amt val = none := by
  simp [worldxMint, hLock]

theorem worldx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * worldxUnitCostWei) : worldxMint st amt val = none := by
  unfold worldxMint
  simp [Nat.not_le_of_lt hUnder]

theorem worldx_zero_owner_rejected (st : ContractState) :
    worldxAcceptOwner st 0 = none := by
  simp [worldxAcceptOwner]
end LeanVerify
