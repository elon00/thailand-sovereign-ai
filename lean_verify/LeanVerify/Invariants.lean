import LeanVerify.Transitions
namespace LeanVerify
def thailand_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= thailand_sovereign_aiQuotaCap
end LeanVerify
