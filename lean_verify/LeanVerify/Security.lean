import LeanVerify.Invariants
namespace LeanVerify
theorem playx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : playxMint st amt val = none := by
  simp [playxMint, hLock]

theorem playx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * playxUnitCostWei) : playxMint st amt val = none := by
  unfold playxMint
  simp [Nat.not_le_of_lt hUnder]

theorem playx_zero_owner_rejected (st : ContractState) :
    playxAcceptOwner st 0 = none := by
  simp [playxAcceptOwner]
end LeanVerify
