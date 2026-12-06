import LeanVerify.Invariants
namespace LeanVerify
theorem secgate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : secgate_kitMint st amt val = none := by
  simp [secgate_kitMint, hLock]

theorem secgate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * secgate_kitUnitCostWei) : secgate_kitMint st amt val = none := by
  unfold secgate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem secgate_kit_zero_owner_rejected (st : ContractState) :
    secgate_kitAcceptOwner st 0 = none := by
  simp [secgate_kitAcceptOwner]
end LeanVerify
