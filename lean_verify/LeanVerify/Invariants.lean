import LeanVerify.Transitions
namespace LeanVerify
def delphi_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphi_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
