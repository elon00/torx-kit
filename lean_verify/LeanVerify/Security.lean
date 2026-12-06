import LeanVerify.Invariants
namespace LeanVerify
theorem torx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torx_kitMint st amt val = none := by
  simp [torx_kitMint, hLock]

theorem torx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torx_kitUnitCostWei) : torx_kitMint st amt val = none := by
  unfold torx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem torx_kit_zero_owner_rejected (st : ContractState) :
    torx_kitAcceptOwner st 0 = none := by
  simp [torx_kitAcceptOwner]
end LeanVerify
