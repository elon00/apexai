import LeanVerify.Invariants
namespace LeanVerify
theorem apexai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : apexaiMint st amt val = none := by
  simp [apexaiMint, hLock]

theorem apexai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * apexaiUnitCostWei) : apexaiMint st amt val = none := by
  unfold apexaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem apexai_zero_owner_rejected (st : ContractState) :
    apexaiAcceptOwner st 0 = none := by
  simp [apexaiAcceptOwner]
end LeanVerify
