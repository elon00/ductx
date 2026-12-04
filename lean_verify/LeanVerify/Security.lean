import LeanVerify.Invariants
namespace LeanVerify
theorem ductx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ductxMint st amt val = none := by
  simp [ductxMint, hLock]

theorem ductx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ductxUnitCostWei) : ductxMint st amt val = none := by
  unfold ductxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ductx_zero_owner_rejected (st : ContractState) :
    ductxAcceptOwner st 0 = none := by
  simp [ductxAcceptOwner]
end LeanVerify
