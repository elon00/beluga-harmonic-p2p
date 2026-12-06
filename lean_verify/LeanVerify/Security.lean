import LeanVerify.Invariants
namespace LeanVerify
theorem beluga_harmonic_p2p_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : beluga_harmonic_p2pMint st amt val = none := by
  simp [beluga_harmonic_p2pMint, hLock]

theorem beluga_harmonic_p2p_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * beluga_harmonic_p2pUnitCostWei) : beluga_harmonic_p2pMint st amt val = none := by
  unfold beluga_harmonic_p2pMint
  simp [Nat.not_le_of_lt hUnder]

theorem beluga_harmonic_p2p_zero_owner_rejected (st : ContractState) :
    beluga_harmonic_p2pAcceptOwner st 0 = none := by
  simp [beluga_harmonic_p2pAcceptOwner]
end LeanVerify
