module SongOfDistress

private func HasLowRAMUploadBoost(player: wref<PlayerPuppet>) -> Bool {
  let pools = GameInstance.GetStatPoolsSystem(player.GetGame());
  let owner = Cast<StatsObjectID>(player.GetEntityID());
  return pools.HasActiveStatPool(owner, gamedataStatPoolType.Memory)
    && pools.GetStatPoolValue(owner, gamedataStatPoolType.Memory, true) < 25.0;
}

@wrapMethod(BaseScriptableAction)
public func GetActivationTime() -> Float {
  let duration = wrappedMethod();
  let action = this as ScriptableDeviceAction;
  if duration <= 0.0 || !IsDefined(action) || !action.IsQuickHack() {
    return duration;
  };

  let player = action.GetExecutor() as PlayerPuppet;
  if !HasSongOfDistressEquipped(player) {
    return duration;
  };

  if QuickHackableHelper.IsOverclockedStateActive(player) {
    duration /= 4.0;
  } else {
    if HasLowRAMUploadBoost(player) {
      duration /= 3.7;
    };
  };

  let priorJumps = this.m_songOfDistressContagionJumpNumber - 1;
  if priorJumps > 0 {
    // Keep the upload timer positive even after very long chains.
    return MaxF(MinF(duration, 0.001), duration * PowF(0.8, Cast<Float>(priorJumps)));
  };
  return duration;
}
