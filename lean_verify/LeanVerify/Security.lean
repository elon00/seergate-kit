import LeanVerify.Invariants
namespace LeanVerify
theorem seergate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seergate_kitMint st amt val = none := by
  simp [seergate_kitMint, hLock]

theorem seergate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seergate_kitUnitCostWei) : seergate_kitMint st amt val = none := by
  unfold seergate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem seergate_kit_zero_owner_rejected (st : ContractState) :
    seergate_kitAcceptOwner st 0 = none := by
  simp [seergate_kitAcceptOwner]
end LeanVerify
