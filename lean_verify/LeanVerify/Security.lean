import LeanVerify.Invariants
namespace LeanVerify
theorem taproot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : taprootMint st amt val = none := by
  simp [taprootMint, hLock]

theorem taproot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * taprootUnitCostWei) : taprootMint st amt val = none := by
  unfold taprootMint
  simp [Nat.not_le_of_lt hUnder]

theorem taproot_zero_owner_rejected (st : ContractState) :
    taprootAcceptOwner st 0 = none := by
  simp [taprootAcceptOwner]
end LeanVerify
