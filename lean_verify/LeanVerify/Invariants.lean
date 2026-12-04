import LeanVerify.Transitions
namespace LeanVerify
def taprootSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= taprootMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
