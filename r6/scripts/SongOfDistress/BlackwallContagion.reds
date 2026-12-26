module SongOfDistress

public class BlackwallContagionJump extends Event {
  public let position: Vector4;
  public let actionID: TweakDBID;
  public let number: Int32;
}

@addField(BaseScriptableAction)
public let m_songOfDistressContagionJumpNumber: Int32;

@addField(PlayerPuppet)
public let m_songOfDistressContagionActiveUntil: Float;

public func NextBlackwallContagionJump(actionID: TweakDBID) -> TweakDBID {
  switch actionID {
    case t"QuickHack.BlackWallHack":
    case t"QuickHack.BossBlackWallHack":
    case t"QuickHack.ChimeraBlackWallHack":
      return t"QuickHack.BlackwallHackBounce2";
    case t"QuickHack.BlackwallHackBounce2":
      return t"QuickHack.BlackwallHackBounce3";
    case t"QuickHack.BlackwallHackBounce3":
      return t"QuickHack.BlackwallHackBounce4";
    case t"QuickHack.BlackwallHackBounce4":
      return t"QuickHack.BlackwallHackBounce5";
    case t"QuickHack.BlackwallHackBounce5":
    case t"QuickHack.BlackwallHackBounce6":
      // Reuse the final record's upload time for every subsequent jump.
      return t"QuickHack.BlackwallHackBounce6";
  };
  return TDBID.None();
}

private func IsContagionChainActive(player: wref<PlayerPuppet>) -> Bool {
  return player.m_songOfDistressContagionActiveUntil > EngineTime.ToFloat(GameInstance.GetSimTime(player.GetGame()));
}

private func IsContagionCoolingDown(player: wref<PlayerPuppet>) -> Bool {
  return StatusEffectSystem.ObjectHasStatusEffect(player, t"SongOfDistress.BlackwallContagionEndCooldown");
}

private func FinishBlackwallContagion(player: wref<PlayerPuppet>, applyCooldown: Bool) -> Void {
  player.m_songOfDistressContagionActiveUntil = 0.0;
  if applyCooldown {
    StatusEffectHelper.ApplyStatusEffect(player, t"SongOfDistress.BlackwallContagionEndCooldown", player.GetEntityID());
    LogBlackwallContagion("chain ended; cooldown started");
  };
}

private func BlackwallContagionRadius() -> Float {
  return 100.0;
}

private func BlackwallContagionChainTimeout() -> Float {
  return 30.0;
}

@if(ModuleExists("Codeware"))
public func LogBlackwallContagion(message: String) -> Void {
  ModLog(n"SongOfDistress", "Blackwall Contagion: " + message);
}

@if(!ModuleExists("Codeware"))
public func LogBlackwallContagion(message: String) -> Void {}

public func QueueBlackwallContagion(cast: ref<BlackwallGatewayCast>, victim: wref<NPCPuppet>) -> Void {
  let nextActionID = NextBlackwallContagionJump(cast.actionID);
  let player = cast.player;
  if !TDBID.IsValid(nextActionID) || !HasSongOfDistressEquipped(player) {
    return;
  };

  let jump = new BlackwallContagionJump();
  jump.position = victim.GetWorldPosition();
  jump.actionID = nextActionID;
  jump.number = cast.contagionJumpNumber + 1;
  // Give the stat pool time to apply the refund before checking available RAM.
  GameInstance.GetDelaySystem(player.GetGame()).DelayEvent(player, jump, 0.10, false);
}

@wrapMethod(SpreadInitEffector)
protected func ActionOn(owner: ref<GameObject>) -> Void {
  if IsDefined(this.m_objectActionRecord) && IsBlackwallGatewayAction(this.m_objectActionRecord.GetID())
    && HasSongOfDistressEquipped(this.m_player) {
    return;
  };
  wrappedMethod(owner);
}

@wrapMethod(SpreadEffector)
protected func ActionOn(owner: ref<GameObject>) -> Void {
  if IsDefined(this.m_objectActionRecord) && IsBlackwallGatewayAction(this.m_objectActionRecord.GetID())
    && HasSongOfDistressEquipped(this.m_player) {
    return;
  };
  wrappedMethod(owner);
}

private func IsValidContagionTarget(target: wref<NPCPuppet>, player: wref<PlayerPuppet>, action: wref<ObjectAction_Record>) -> Bool {
  if target.IsDead() || !ScriptedPuppet.IsActive(target) || !target.IsQuickHackAble() || !target.IsAggressive()
    || Equals(GameObject.GetAttitudeTowards(target, player), EAIAttitude.AIA_Friendly) {
    return false;
  };

  let records: array<wref<ObjectAction_Record>>;
  let supportsGateway = false;
  target.GetRecord().ObjectActions(records);
  for record in records {
    if record.ObjectActionUI() == action.ObjectActionUI() {
      supportsGateway = true;
      break;
    };
  };
  if !supportsGateway {
    return false;
  };

  let stats = GameInstance.GetStatsSystem(target.GetGame());
  if stats.GetStatValue(Cast<StatsObjectID>(target.GetEntityID()), gamedataStatType.PreventQuickhacking) > 0.0 {
    return false;
  };

  let targetPrereqs: array<wref<IPrereq_Record>>;
  action.TargetPrereqs(targetPrereqs);
  if !RPGManager.CheckPrereqs(targetPrereqs, target) {
    return false;
  };

  let prereqs: array<wref<ObjectActionPrereq_Record>>;
  action.TargetActivePrereqs(prereqs);
  for prereq in prereqs {
    let conditions: array<wref<IPrereq_Record>>;
    prereq.FailureConditionPrereq(conditions);
    if !RPGManager.CheckPrereqs(conditions, target) {
      return false;
    };
  };
  return true;
}

@addMethod(PlayerPuppet)
protected cb func OnSongOfDistressBlackwallContagion(evt: ref<BlackwallContagionJump>) -> Bool {
  let firstJump = evt.actionID == t"QuickHack.BlackwallHackBounce2";
  if !HasSongOfDistressEquipped(this) || !ScriptedPuppet.IsAlive(this)
    || StatusEffectSystem.ObjectHasStatusEffect(this, t"BaseStatusEffect.SmasherICE_DisableCyberdeck") {
    if !firstJump {
      this.m_songOfDistressContagionActiveUntil = 0.0;
    };
    return false;
  };

  if firstJump && IsContagionChainActive(this) {
    LogBlackwallContagion("first jump blocked by active chain");
    return false;
  };
  if firstJump && IsContagionCoolingDown(this) {
    LogBlackwallContagion("first jump blocked by cooldown");
    return false;
  };

  let record = TweakDBInterface.GetObjectActionRecord(evt.actionID);
  if !IsDefined(record) {
    LogBlackwallContagion("missing jump action");
    if !firstJump {
      FinishBlackwallContagion(this, true);
    };
    return false;
  };

  let game = this.GetGame();
  let playerID = Cast<StatsObjectID>(this.GetEntityID());
  let pools = GameInstance.GetStatPoolsSystem(game);
  let availableRAM = pools.GetStatPoolValue(playerID, gamedataStatPoolType.Memory, false);
  let cost = 6.0;
  if availableRAM < cost {
    LogBlackwallContagion("insufficient RAM for " + TDBID.ToStringDEBUG(evt.actionID) + " (" + FloatToString(availableRAM) + " available)");
    if !firstJump {
      FinishBlackwallContagion(this, true);
    };
    return false;
  };

  // The targeting API searches around V. Limit the final selection to the sphere around the last victim.
  let radius = BlackwallContagionRadius();
  let targets = this.GetNPCsAroundObject(Vector4.Distance(this.GetWorldPosition(), evt.position) + radius);
  let nearestDistance = radius;
  let target: ref<NPCPuppet>;
  for candidate in targets {
    let distance = Vector4.Distance(evt.position, candidate.GetWorldPosition());
    if distance <= nearestDistance && IsValidContagionTarget(candidate, this, record) {
      nearestDistance = distance;
      target = candidate;
    };
  };

  if !IsDefined(target) {
    LogBlackwallContagion("no eligible target within " + FloatToString(radius) + " m");
    if !firstJump {
      FinishBlackwallContagion(this, true);
    };
    return false;
  };

  let action = new PuppetAction();
  action.RegisterAsRequester(target.GetEntityID());
  action.SetExecutor(this);
  action.SetObjectActionID(evt.actionID);
  action.SetUp(target.GetPuppetPS());
  action.SetDisableSpread(true);
  action.m_songOfDistressContagionJumpNumber = evt.number;

  // Flat health cost per jump so long chains don't burn V down.
  let healthCost = cost;
  pools.RequestChangingStatPoolValue(playerID, gamedataStatPoolType.Memory, -cost, this, false, false);
  pools.RequestChangingStatPoolValue(playerID, gamedataStatPoolType.Health, -healthCost, this, false, false);
  action.RecordSongOfDistressGatewayRAMSpent(cost);
  action.SetCanSkipPayCost(true);
  this.m_songOfDistressContagionActiveUntil = EngineTime.ToFloat(GameInstance.GetSimTime(game)) + BlackwallContagionChainTimeout();

  LogBlackwallContagion("jump " + IntToString(evt.number) + " -> " + EntityID.ToDebugString(target.GetEntityID())
    + " (" + FloatToString(nearestDistance) + " m, " + FloatToString(cost) + " RAM, " + FloatToString(healthCost) + " HP)");
  action.ProcessRPGAction(game, target.GetGameplayRoleComponent());
  return true;
}
