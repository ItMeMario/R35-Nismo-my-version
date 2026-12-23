import Codeware.*

@if(ModuleExists("ModSettingsModule"))
public enum SkyLB35Vinyl {
  Plain = 0,
  Omori = 1,
  Circuit = 2,
  Bayside = 3,
  C1 = 4,
  Fuji = 5,
  Sakura = 6,
  Osaka = 7,
  Heritage = 8,
  Koi = 9
}

@if(ModuleExists("ModSettingsModule"))
public enum SkyLB35Plate {
  Blank = 0,
  Japan = 1,
  NightCity = 2
}

@if(ModuleExists("ModSettingsModule"))
public class SkyLB35RideHeight extends ScriptableService {
  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Suspension")
  @runtimeProperty("ModSettings.order", "0")
  @runtimeProperty("ModSettings.displayName", "Bronze 車高 / Ride height (mm)")
  @runtimeProperty("ModSettings.description", "套用後回到遊戲，場上的車身會同步升降。0 恢復原高度。視覺調整，保留原本懸吊。 Apply and resume to adjust the visible body. 0 restores stock height.")
  @runtimeProperty("ModSettings.min", "-10")
  @runtimeProperty("ModSettings.max", "20")
  @runtimeProperty("ModSettings.step", "5")
  public let bronzeHeightMM: Int32 = 0;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Suspension")
  @runtimeProperty("ModSettings.order", "1")
  @runtimeProperty("ModSettings.displayName", "NISMO 車高 / Ride height (mm)")
  @runtimeProperty("ModSettings.description", "套用後回到遊戲，場上的車身會同步升降。0 恢復原高度。視覺調整，保留原本懸吊。 Apply and resume to adjust the visible body. 0 restores stock height.")
  @runtimeProperty("ModSettings.min", "-20")
  @runtimeProperty("ModSettings.max", "20")
  @runtimeProperty("ModSettings.step", "5")
  public let nismoHeightMM: Int32 = 0;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Mirrors")
  @runtimeProperty("ModSettings.order", "2")
  @runtimeProperty("ModSettings.displayName", "第一人稱電子後視鏡 / Digital mirrors")
  @runtimeProperty("ModSettings.description", "中央及左右鏡共用車尾鏡頭。關閉後恢復反射材質。 One rear camera feeds three mirrors in first person. Turn off for reflective glass.")
  public let useRearCamera: Bool = true;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Decals & Plates")
  @runtimeProperty("ModSettings.order", "3")
  @runtimeProperty("ModSettings.displayName", "Bronze 車貼 / Decals")
  @runtimeProperty("ModSettings.description", "套用後回到遊戲。選素車可移除車身、引擎蓋及車尾貼紙。 Apply and resume. Off removes all race graphics.")
  @runtimeProperty("ModSettings.displayValues.Plain", "素車 / Off")
  @runtimeProperty("ModSettings.displayValues.Omori", "N24 Endurance 71")
  @runtimeProperty("ModSettings.displayValues.Circuit", "IMPUL Blue 12")
  @runtimeProperty("ModSettings.displayValues.Bayside", "MOTUL Sprint 23")
  @runtimeProperty("ModSettings.displayValues.C1", "HKS Oil Color")
  @runtimeProperty("ModSettings.displayValues.Fuji", "ADVAN Attack 24")
  @runtimeProperty("ModSettings.displayValues.Sakura", "FALKEN Drift 33")
  @runtimeProperty("ModSettings.displayValues.Osaka", "Pennzoil GT 1")
  @runtimeProperty("ModSettings.displayValues.Heritage", "GReddy 35RX")
  @runtimeProperty("ModSettings.displayValues.Koi", "NISMO Test 230")
  public let bronzeVinyl: SkyLB35Vinyl = SkyLB35Vinyl.Plain;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Decals & Plates")
  @runtimeProperty("ModSettings.order", "4")
  @runtimeProperty("ModSettings.displayName", "Bronze 後車牌 / Rear plate")
  @runtimeProperty("ModSettings.description", "僅變更後牌，保留前方進氣口。 Rear plate only. Apply and resume.")
  @runtimeProperty("ModSettings.displayValues.Blank", "無 / Off")
  @runtimeProperty("ModSettings.displayValues.Japan", "日規 / 横浜 35")
  @runtimeProperty("ModSettings.displayValues.NightCity", "Night City / R35-77")
  public let bronzePlate: SkyLB35Plate = SkyLB35Plate.Blank;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Decals & Plates")
  @runtimeProperty("ModSettings.order", "5")
  @runtimeProperty("ModSettings.displayName", "NISMO 車貼 / Decals")
  @runtimeProperty("ModSettings.description", "套用後回到遊戲。選素車可移除車身、引擎蓋及車尾貼紙。 Apply and resume. Off removes all race graphics.")
  @runtimeProperty("ModSettings.displayValues.Plain", "素車 / Off")
  @runtimeProperty("ModSettings.displayValues.Omori", "N24 Endurance 71")
  @runtimeProperty("ModSettings.displayValues.Circuit", "IMPUL Blue 12")
  @runtimeProperty("ModSettings.displayValues.Bayside", "MOTUL Sprint 23")
  @runtimeProperty("ModSettings.displayValues.C1", "HKS Oil Color")
  @runtimeProperty("ModSettings.displayValues.Fuji", "ADVAN Attack 24")
  @runtimeProperty("ModSettings.displayValues.Sakura", "FALKEN Drift 33")
  @runtimeProperty("ModSettings.displayValues.Osaka", "Pennzoil GT 1")
  @runtimeProperty("ModSettings.displayValues.Heritage", "GReddy 35RX")
  @runtimeProperty("ModSettings.displayValues.Koi", "NISMO Test 230")
  public let nismoVinyl: SkyLB35Vinyl = SkyLB35Vinyl.Plain;

  @runtimeProperty("ModSettings.mod", "SKY LB35 GT-RR")
  @runtimeProperty("ModSettings.category", "Decals & Plates")
  @runtimeProperty("ModSettings.order", "6")
  @runtimeProperty("ModSettings.displayName", "NISMO 後車牌 / Rear plate")
  @runtimeProperty("ModSettings.description", "僅變更後牌，保留前方進氣口。 Rear plate only. Apply and resume.")
  @runtimeProperty("ModSettings.displayValues.Blank", "無 / Off")
  @runtimeProperty("ModSettings.displayValues.Japan", "日規 / 品川 23-35")
  @runtimeProperty("ModSettings.displayValues.NightCity", "Night City / R35-77")
  public let nismoPlate: SkyLB35Plate = SkyLB35Plate.Blank;

  private cb func OnInitialize() {
    ModSettings.RegisterListenerToClass(this);
  }

  private cb func OnUninitialize() {
    ModSettings.UnregisterListenerToClass(this);
  }
}


@if(ModuleExists("ModSettingsModule"))
public class SkyLB35HeightPose extends IScriptable {
  private let checked: Bool;
  private let lastMM: Int32;
  private let tick: Int32;
  private let sample: Int32;
  private let missing: Bool;
  private let active: Bool;
  private let waitSettings: Bool;
  private let slots: wref<SlotComponent>;
  private let wheel: wref<IPlacedComponent>;
  private let body: wref<IPlacedComponent>;
  private let prefs: wref<SkyLB35RideHeight>;

  private let trimKnown: Bool;
  private let trimCode: Int32;
  private let trimTick: Int32;
  private let trimWarning: Bool;


  private func Conceal(part: ref<MeshComponent>) -> Void {
    if !IsDefined(part) { return; }
    if part.chunkMask != 0ul { part.chunkMask = 0ul; }
    if part.IsEnabled() { part.Toggle(false); }
    if NotEquals(part.meshAppearance, n"default") { part.meshAppearance = n"default"; }
  }

  private func Showing(part: ref<MeshComponent>, wanted: CName) -> Bool {
    if !IsDefined(part) { return false; }
    return part.IsEnabled() && part.chunkMask != 0ul && Equals(part.meshAppearance, wanted) && IsDefined(part.meshResource);
  }


  private func Prepare(part: ref<MeshComponent>, wanted: CName) -> Bool {
    if !IsDefined(part) || Equals(wanted, n"default") { return false; }
    if part.chunkMask != 0ul {
      part.chunkMask = 0ul;
      if part.IsEnabled() { part.Toggle(false); }
    }

    if !part.IsEnabled() { part.Toggle(true); }
    if NotEquals(part.meshAppearance, wanted) {
      if !part.ChangeAppearance(wanted, false) {
        this.Conceal(part);
        return false;
      }
    }
    if !IsDefined(part.meshResource) { part.LoadAppearance(false); }
    return IsDefined(part.meshResource) && Equals(part.meshAppearance, wanted);
  }

  private func VinylSet(body: ref<MeshComponent>, left: ref<MeshComponent>, right: ref<MeshComponent>, wanted: CName) -> Bool {
    let a: Bool;
    let b: Bool;
    let c: Bool;
    let off = Equals(wanted, n"default");
    if off || !IsDefined(body) || !IsDefined(left) || !IsDefined(right) {
      this.Conceal(body);
      this.Conceal(left);
      this.Conceal(right);
      return off;
    }
    if this.Showing(body, wanted) && this.Showing(left, wanted) && this.Showing(right, wanted) { return true; }
    a = this.Prepare(body, wanted);
    b = this.Prepare(left, wanted);
    c = this.Prepare(right, wanted);
    if !a || !b || !c { return false; }
    body.chunkMask = 3ul;
    left.chunkMask = 3ul;
    right.chunkMask = 3ul;
    a = body.RefreshAppearance();
    b = left.RefreshAppearance();
    c = right.RefreshAppearance();
    if a && b && c { return true; }
    this.Conceal(body);
    this.Conceal(left);
    this.Conceal(right);
    return false;
  }

  private func PlateSet(part: ref<MeshComponent>, wanted: CName) -> Bool {
    if Equals(wanted, n"default") {
      this.Conceal(part);
      return true;
    }
    if this.Showing(part, wanted) { return true; }
    if !this.Prepare(part, wanted) { return false; }
    part.chunkMask = 7ul;
    if part.RefreshAppearance() { return true; }
    this.Conceal(part);
    return false;
  }

  private func Trim(v: ref<VehicleObject>, nismo: Bool) -> Void {
    let vinyl: Int32;
    let plate: Int32;
    let preset: Int32;
    let side: CName = n"default";
    let rear: CName = n"default";
    let ok: Bool;
    let shell: ref<MeshComponent>;
    let left: ref<MeshComponent>;
    let right: ref<MeshComponent>;
    let holder: ref<MeshComponent>;
    if nismo {
      vinyl = EnumInt(this.prefs.nismoVinyl);
      plate = EnumInt(this.prefs.nismoPlate);
    } else {
      vinyl = EnumInt(this.prefs.bronzeVinyl);
      plate = EnumInt(this.prefs.bronzePlate);
    }
    if vinyl < 0 || vinyl > 9 { vinyl = 0; }
    if plate < 0 || plate > 2 { plate = 0; }
    preset = vinyl * 3 + plate;
    if (this.trimKnown || this.trimWarning) && this.trimCode == preset && this.trimTick > 0 {
      this.trimTick -= 1;
      return;
    }
    if vinyl == 1 { side = n"omori"; }
    if vinyl == 2 { side = n"circuit"; }
    if vinyl == 3 { side = n"bayside"; }
    if vinyl == 4 { side = n"c1"; }
    if vinyl == 5 { side = n"fuji"; }
    if vinyl == 6 { side = n"sakura"; }
    if vinyl == 7 { side = n"osaka"; }
    if vinyl == 8 { side = n"heritage"; }
    if vinyl == 9 { side = n"koi"; }
    if plate == 1 { rear = n"yokohama"; }
    if plate == 1 && nismo { rear = n"shinagawa"; }
    if plate == 2 { rear = n"night_city"; }
    shell = v.FindComponentByName(n"lb35_vinyl_skin") as MeshComponent;
    left = v.FindComponentByName(n"lb35_vinyl_left") as MeshComponent;
    right = v.FindComponentByName(n"lb35_vinyl_right") as MeshComponent;
    holder = v.FindComponentByName(n"lb35_rear_tag") as MeshComponent;
    ok = this.VinylSet(shell, left, right, side);
    if !this.PlateSet(holder, rear) { ok = false; }
    if !ok {
      if !this.trimWarning { ModLog(n"SKY_LB35GTRR", "LB35 v16 waiting for decal or plate appearance"); }
      this.trimWarning = true;
      this.trimKnown = false;
      this.trimCode = preset;
      this.trimTick = 4;
      return;
    }
    if !this.trimKnown || this.trimCode != preset {
      ModLog(n"SKY_LB35GTRR", "LB35 v16 " + (nismo ? "NISMO" : "Bronze") + " decals=" + ToString(vinyl) + " plate=" + ToString(plate));
    }
    this.trimWarning = false;
    this.trimKnown = true;
    this.trimCode = preset;
    this.trimTick = 14;
  }

  private func Move(part: ref<IPlacedComponent>, x: Float, y: Float, z: Float) -> Void {
    let p = part.GetLocalPosition();
    if AbsF(p.X - x) > 0.00002 || AbsF(p.Y - y) > 0.00002 || AbsF(p.Z - z) > 0.00002 {
      part.SetLocalPosition(new Vector4(x, y, z, 1.0));
    }
  }

  private func Column(dz: Float) -> Void {
    let base: WorldTransform;
    let turn: WorldTransform;
    let axis: Vector4;
    if !IsDefined(this.slots) || !IsDefined(this.wheel) { return; }
    if AbsF(dz) < 0.00001 {
      this.Move(this.wheel, 0.0, 0.0, 0.0);
      return;
    }

    if this.slots.GetSlotTransform(n"Base", base) && this.slots.GetSlotTransform(n"steering_wheel", turn) {
      axis = Quaternion.TransformInverse(WorldTransform.GetOrientation(turn), Quaternion.GetUp(WorldTransform.GetOrientation(base)));
      this.Move(this.wheel, axis.X * dz, axis.Y * dz, axis.Z * dz);
    } else {
      this.Move(this.wheel, 0.0, 0.0, dz);
    }
  }

  private func Apply(v: ref<VehicleObject>, dz: Float) -> Bool {
    let part: ref<IPlacedComponent>;
    let i: Int32;
    let parts: array<ref<IPlacedComponent>>;
    this.slots = v.FindComponentByName(n"vehicle_slots") as SlotComponent;
    this.wheel = v.FindComponentByName(n"steering_wheel") as IPlacedComponent;
    this.body = v.FindComponentByName(n"body_01") as IPlacedComponent;
    if !IsDefined(this.body) || !IsDefined(this.wheel) || !IsDefined(this.slots) { return false; }

    parts = [
      this.body,
      v.FindComponentByName(n"interior_01") as IPlacedComponent,
      v.FindComponentByName(n"sgt_taillights") as IPlacedComponent,
      v.FindComponentByName(n"door_fl_a") as IPlacedComponent,
      v.FindComponentByName(n"door_fr_a") as IPlacedComponent,
      v.FindComponentByName(n"window_fl_a") as IPlacedComponent,
      v.FindComponentByName(n"window_fr_a") as IPlacedComponent,
      v.FindComponentByName(n"OccupantSlots") as IPlacedComponent,
      v.FindComponentByName(n"InteractionSlots") as IPlacedComponent,
      v.FindComponentByName(n"UI_slots") as IPlacedComponent
    ];

    i = 0;
    while i < 7 {
      if !IsDefined(parts[i]) { return false; }
      i += 1;
    }

    i = 0;
    while i < ArraySize(parts) {
      if IsDefined(parts[i]) {
        this.Move(parts[i], 0.0, 0.0, (i < 3 ? 18320.0 / 131072.0 : 0.0) + dz);
      }
      i += 1;
    }
    this.Column(dz);
    part = v.FindComponentByName(n"lb35_rear_camera") as IPlacedComponent;
    if IsDefined(part) { this.Move(part, 0.0, -338503.0 / 131072.0, 30200.0 / 131072.0 + dz); }
    return true;
  }

  private func Report(car: String) -> Void {
    let base: WorldTransform;
    let origin: Vector4;
    let bodyPos: Vector4;
    let worldMM: Int32;
    let localMM: Int32;
    let text: String;
    if !IsDefined(this.body) || !IsDefined(this.slots) { return; }
    localMM = RoundF((this.body.GetLocalPosition().Z - 18320.0 / 131072.0) * 1000.0);
    text = "LB35 v16 " + car + " requested_mm=" + ToString(this.lastMM) + " mesh_local_mm=" + ToString(localMM);
    if this.slots.GetSlotTransform(n"Base", base) {
      origin = WorldPosition.ToVector4(WorldTransform.GetWorldPosition(base));
      bodyPos = Matrix.GetTranslation(this.body.GetLocalToWorld());
      worldMM = RoundF((Vector4.Dot(bodyPos - origin, Quaternion.GetUp(WorldTransform.GetOrientation(base))) - 18320.0 / 131072.0) * 1000.0);
      text = text + " mesh_vs_base_mm=" + ToString(worldMM);
    }
    ModLog(n"SKY_LB35GTRR", text);
  }

  public func Update(v: ref<VehicleObject>, seated: Bool) -> Void {
    let mm: Int32;
    let dz: Float;
    let nismo: Bool;
    let changed: Bool;
    if !IsDefined(this.prefs) {
      this.prefs = GameInstance.GetScriptableServiceContainer().GetService(n"SkyLB35RideHeight") as SkyLB35RideHeight;
      if !IsDefined(this.prefs) {
        if !this.waitSettings { ModLog(n"SKY_LB35GTRR", "LB35 v16 waiting for height settings service"); }
        this.waitSettings = true;
        return;
      }
      this.waitSettings = false;
    }
    nismo = Equals(v.GetRecordID(), t"Vehicle.sky_lb35gtrr_nismo");
    if nismo {
      mm = Clamp(this.prefs.nismoHeightMM, -20, 20);
    } else {
      if NotEquals(v.GetRecordID(), t"Vehicle.sky_lb35gtrr_bronze") { return; }
      mm = Clamp(this.prefs.bronzeHeightMM, -10, 20);
    }
    this.Trim(v, nismo);
    mm = RoundF(Cast<Float>(mm) / 5.0) * 5;
    dz = Cast<Float>(mm) / 1000.0;
    changed = !this.checked || this.lastMM != mm || NotEquals(this.active, seated);
    if changed || this.tick <= 0 || !IsDefined(this.body) || !IsDefined(this.wheel) || !IsDefined(this.slots) {
      if !this.Apply(v, dz) {
        if !this.missing {
          ModLog(n"SKY_LB35GTRR", "LB35 v16 waiting for complete appearance");
          this.missing = true;
        }
        this.checked = false;
        return;
      }
      if changed { this.sample = 3; }
      this.active = seated;
      this.lastMM = mm;
      this.checked = true;
      this.missing = false;
      this.tick = seated ? 7 : 3;
    } else {
      this.tick -= 1;
      if mm != 0 { this.Column(dz); }
    }
    if this.sample > 0 {
      this.sample -= 1;
      if this.sample == 0 { this.Report(nismo ? "NISMO" : "Bronze"); }
    }
  }
}
