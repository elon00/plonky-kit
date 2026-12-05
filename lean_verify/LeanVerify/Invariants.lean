import LeanVerify.Transitions
namespace LeanVerify
def plonky_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plonky_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
