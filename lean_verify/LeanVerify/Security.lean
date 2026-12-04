import LeanVerify.Invariants
namespace LeanVerify
theorem glass_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : glassMint st amt val = none := by
  simp [glassMint, hLock]

theorem glass_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * glassUnitCostWei) : glassMint st amt val = none := by
  unfold glassMint
  simp [Nat.not_le_of_lt hUnder]

theorem glass_zero_owner_rejected (st : ContractState) :
    glassAcceptOwner st 0 = none := by
  simp [glassAcceptOwner]
end LeanVerify
