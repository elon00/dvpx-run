import LeanVerify.Transitions
namespace LeanVerify
def dvpx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dvpx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
