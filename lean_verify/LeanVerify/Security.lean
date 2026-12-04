import LeanVerify.Invariants
namespace LeanVerify
theorem chantx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chantxMint st amt val = none := by
  simp [chantxMint, hLock]

theorem chantx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chantxUnitCostWei) : chantxMint st amt val = none := by
  unfold chantxMint
  simp [Nat.not_le_of_lt hUnder]

theorem chantx_zero_owner_rejected (st : ContractState) :
    chantxAcceptOwner st 0 = none := by
  simp [chantxAcceptOwner]
end LeanVerify
