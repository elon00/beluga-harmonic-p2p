import LeanVerify.State
namespace LeanVerify
def beluga_harmonic_p2pMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * beluga_harmonic_p2pUnitCostWei then none
  else if st.totalSupply + amount > beluga_harmonic_p2pMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def beluga_harmonic_p2pAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
