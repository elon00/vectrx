import LeanVerify.Invariants
namespace LeanVerify
theorem vectrx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vectrxMint st amt val = none := by
  simp [vectrxMint, hLock]

theorem vectrx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vectrxUnitCostWei) : vectrxMint st amt val = none := by
  unfold vectrxMint
  simp [Nat.not_le_of_lt hUnder]

theorem vectrx_zero_owner_rejected (st : ContractState) :
    vectrxAcceptOwner st 0 = none := by
  simp [vectrxAcceptOwner]
end LeanVerify
