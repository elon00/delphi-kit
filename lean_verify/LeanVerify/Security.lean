import LeanVerify.Invariants
namespace LeanVerify
theorem delphi_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : delphi_kitMint st amt val = none := by
  simp [delphi_kitMint, hLock]

theorem delphi_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * delphi_kitUnitCostWei) : delphi_kitMint st amt val = none := by
  unfold delphi_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem delphi_kit_zero_owner_rejected (st : ContractState) :
    delphi_kitAcceptOwner st 0 = none := by
  simp [delphi_kitAcceptOwner]
end LeanVerify
