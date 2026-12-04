import LeanVerify.Security
namespace LeanVerify
theorem ductx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ductxMint st amt val = some st') :
    st'.totalSupply <= ductxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ductxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ductx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ductxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ductxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
