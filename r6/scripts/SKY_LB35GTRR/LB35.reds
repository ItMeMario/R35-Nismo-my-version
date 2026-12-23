import Codeware.*

@addField(VehicleObject)
private let skyLB35Motor: ref<SkyLB35Engine>;

@addMethod(VehicleObject)
private func IsSkyLB35() -> Bool {
  let id = this.GetRecordID();
  return Equals(id, t"Vehicle.sky_lb35gtrr_bronze") || Equals(id, t"Vehicle.sky_lb35gtrr_nismo");
}

@addMethod(VehicleObject)
public func SkyLB35SyncHighBeams(isHighBeam: Bool) -> Void {
  if !this.IsAttached() || this.IsDestroyed() { return; }
  let left = this.FindComponentByName(n"head_light_left_03") as vehicleLightComponent;
  let right = this.FindComponentByName(n"head_light_right_03") as vehicleLightComponent;
  if IsDefined(left) {
    if isHighBeam {
      left.Toggle(true);
      left.ToggleLight(true);
    } else {
      left.ToggleLight(false);
      left.Toggle(false);
    }
  }
  if IsDefined(right) {
    if isHighBeam {
      right.Toggle(true);
      right.ToggleLight(true);
    } else {
      right.ToggleLight(false);
      right.Toggle(false);
    }
  }
}

@addMethod(VehicleObject)
protected cb func skyLB35_OnChangeHeadLightModeEvent(evt: ref<vehicleChangeHeadLightModeEvent>) {
  if !this.IsSkyLB35() { return; }
  let vehiclePS = this.GetVehiclePS();
  if !IsDefined(vehiclePS) { return; }
  let ctrlPS = vehiclePS.GetVehicleControllerPS();
  if !IsDefined(ctrlPS) { return; }
  this.SkyLB35SyncHighBeams(Equals(ctrlPS.GetHeadLightMode(), vehicleELightMode.HighBeams));
}

@wrapMethod(VehicleObject)
protected cb func OnGameAttached() -> Bool {
  let result = wrappedMethod();
  if this.IsSkyLB35() {
    if IsDefined(this.skyLB35Motor) { this.skyLB35Motor.Close(); }
    this.skyLB35Motor = new SkyLB35Engine();
    this.skyLB35Motor.Bind(this);
  }
  return result;
}

@wrapMethod(VehicleObject)
protected cb func OnDetach() -> Bool {
  if IsDefined(this.skyLB35Motor) {
    this.skyLB35Motor.Close();
    this.skyLB35Motor = null;
  }
  return wrappedMethod();
}

public class SkyLB35Engine extends DelayCallback {
  private let car: wref<VehicleObject>;

  @if(ModuleExists("ModSettingsModule"))
  private let visualHeight: ref<SkyLB35HeightPose>;

  @if(ModuleExists("ModSettingsModule"))
  private func RefreshHeight(v: ref<VehicleObject>, seated: Bool) -> Void {
    if !IsDefined(this.visualHeight) { this.visualHeight = new SkyLB35HeightPose(); }
    this.visualHeight.Update(v, seated);
  }

  @if(!ModuleExists("ModSettingsModule"))
  private func RefreshHeight(v: ref<VehicleObject>, seated: Bool) -> Void {}
  private let viewOn: Bool;
  private let viewCounter: Int32;
  private let lastBeamMode: Int32;

  private func SyncHighBeams(v: ref<VehicleObject>) -> Void {
    let vehiclePS = v.GetVehiclePS();
    if !IsDefined(vehiclePS) { return; }
    let ctrlPS = vehiclePS.GetVehicleControllerPS();
    if !IsDefined(ctrlPS) { return; }
    let mode = ctrlPS.GetHeadLightMode();
    let modeInt = EnumInt(mode);
    let isHighBeam = Equals(mode, vehicleELightMode.HighBeams);
    let left = v.FindComponentByName(n"head_light_left_03") as vehicleLightComponent;
    let right = v.FindComponentByName(n"head_light_right_03") as vehicleLightComponent;
    if !IsDefined(left) && !IsDefined(right) { return; }
    let needsSync = modeInt != this.lastBeamMode
      || (IsDefined(left) && NotEquals(left.IsEnabled(), isHighBeam))
      || (IsDefined(right) && NotEquals(right.IsEnabled(), isHighBeam));
    if needsSync {
      this.lastBeamMode = modeInt;
      v.SkyLB35SyncHighBeams(isHighBeam);
    }
  }

  @if(ModuleExists("ModSettingsModule"))
  private func FeedAllowed() -> Bool {
    let prefs = GameInstance.GetScriptableServiceContainer().GetService(n"SkyLB35RideHeight") as SkyLB35RideHeight;
    return !IsDefined(prefs) || prefs.useRearCamera;
  }

  @if(!ModuleExists("ModSettingsModule"))
  private func FeedAllowed() -> Bool {
    return true;
  }

  private func RearFeed(enable: Bool) -> Void {
    let cam: ref<entRenderToTextureCameraComponent>;
    let panels: array<ref<IComponent>>;
    let panel: ref<IComponent>;
    let i: Int32;
    let complete: Bool;
    let show: Bool;
    if !IsDefined(this.car) { return; }
    if enable && this.viewCounter > 0 {
      this.viewCounter -= 1;
      return;
    }
    if !enable && !this.viewOn { this.viewCounter = 0; return; }
    enable = enable && this.FeedAllowed();
    if !enable && !this.viewOn { this.viewCounter = 5; return; }
    cam = this.car.FindComponentByName(n"lb35_rear_camera") as entRenderToTextureCameraComponent;
    panels = [
      this.car.FindComponentByName(n"lb35_display_middle"),
      this.car.FindComponentByName(n"lb35_display_left"),
      this.car.FindComponentByName(n"lb35_display_right"),
      this.car.FindComponentByName(n"lb35_feed_middle"),
      this.car.FindComponentByName(n"lb35_feed_left"),
      this.car.FindComponentByName(n"lb35_feed_right")
    ];
    complete = IsDefined(cam);
    for panel in panels {
      if !IsDefined(panel) { complete = false; }
    }
    enable = enable && complete;
    if IsDefined(cam) && NotEquals(cam.IsEnabled(), enable) { cam.Toggle(enable); }
    show = enable && IsDefined(cam) && cam.IsEnabled();
    i = 0;
    while i < ArraySize(panels) {
      panel = panels[show ? i : ArraySize(panels) - 1 - i];
      if IsDefined(panel) && NotEquals(panel.IsEnabled(), show) { panel.Toggle(show); }
      i += 1;
    }
    this.viewOn = enable;
    this.viewCounter = show ? 5 : 0;
  }

  public func Bind(v: ref<VehicleObject>) -> Void {
    this.car = v;
    this.lastBeamMode = -1;
    this.Later(.12);
  }

  private func Later(delay: Float) -> Void {
    GameInstance.GetDelaySystem(this.car.GetGame()).DelayCallback(this,delay,false);
  }

  public func Close() -> Void {
    this.RearFeed(false);
    this.car = null;
  }

  public func Call() -> Void {
    let v = this.car;
    let p: ref<PlayerPuppet>;
    let seated: Bool;
    let dist: Float;
    if !IsDefined(v) || !v.IsAttached() || v.IsDestroyed() { this.Close(); return; }
    p = GetPlayer(v.GetGame());
    if !IsDefined(p) || !p.IsAttached() { this.RearFeed(false); this.Later(.25); return; }
    seated = p.GetMountedVehicle() == v;
    this.RefreshHeight(v, seated);
    this.SyncHighBeams(v);
    this.RearFeed(seated && IsDefined(v.GetCameraManager()) && !v.GetCameraManager().IsTPPActive());
    dist = Vector4.Distance(p.GetWorldPosition(),v.GetWorldPosition());
    if !seated && dist > 70.0 {
      this.Later(.27);
      return;
    }
    if !v.IsEngineTurnedOn() {
      this.Later(.085);
      return;
    }
    this.Later(.028);
  }
}
