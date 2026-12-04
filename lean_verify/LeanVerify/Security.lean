import LeanVerify.Invariants
namespace LeanVerify
theorem solcx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solcxMint st amt val = none := by
  simp [solcxMint, hLock]

theorem solcx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solcxUnitCostWei) : solcxMint st amt val = none := by
  unfold solcxMint
  simp [Nat.not_le_of_lt hUnder]

theorem solcx_zero_owner_rejected (st : ContractState) :
    solcxAcceptOwner st 0 = none := by
  simp [solcxAcceptOwner]
end LeanVerify
