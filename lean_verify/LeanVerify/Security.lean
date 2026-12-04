import LeanVerify.Invariants
namespace LeanVerify
theorem melody_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : melodyMint st amt val = none := by
  simp [melodyMint, hLock]

theorem melody_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * melodyUnitCostWei) : melodyMint st amt val = none := by
  unfold melodyMint
  simp [Nat.not_le_of_lt hUnder]

theorem melody_zero_owner_rejected (st : ContractState) :
    melodyAcceptOwner st 0 = none := by
  simp [melodyAcceptOwner]
end LeanVerify
