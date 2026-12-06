import LeanVerify.Invariants
namespace LeanVerify
theorem thailand_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : thailand_sovereign_aiExecute st n c sig = none := by
  simp [thailand_sovereign_aiExecute, hP]

theorem thailand_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    thailand_sovereign_aiExecute st n c false = none := by
  simp [thailand_sovereign_aiExecute]

theorem thailand_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : thailand_sovereign_aiExecute st n c sig = none := by
  unfold thailand_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
