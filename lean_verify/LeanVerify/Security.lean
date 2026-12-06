import LeanVerify.Invariants
namespace LeanVerify
theorem plonky_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plonky_kitMint st amt val = none := by
  simp [plonky_kitMint, hLock]

theorem plonky_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plonky_kitUnitCostWei) : plonky_kitMint st amt val = none := by
  unfold plonky_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem plonky_kit_zero_owner_rejected (st : ContractState) :
    plonky_kitAcceptOwner st 0 = none := by
  simp [plonky_kitAcceptOwner]
end LeanVerify
