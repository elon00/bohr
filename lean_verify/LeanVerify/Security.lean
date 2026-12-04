import LeanVerify.Invariants
namespace LeanVerify
theorem bohr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bohrMint st amt val = none := by
  simp [bohrMint, hLock]

theorem bohr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bohrUnitCostWei) : bohrMint st amt val = none := by
  unfold bohrMint
  simp [Nat.not_le_of_lt hUnder]

theorem bohr_zero_owner_rejected (st : ContractState) :
    bohrAcceptOwner st 0 = none := by
  simp [bohrAcceptOwner]
end LeanVerify
