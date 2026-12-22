.class public Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;
.super Ljava/lang/Object;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Stringifier"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 405
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "_"

    const-string v1, "-"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 416
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "-"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public antibandingFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
    .locals 2

    const-string p0, "antibanding"

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 575
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0

    .line 578
    :cond_0
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 579
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 581
    :cond_1
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 583
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0
.end method

.method public colorEffectFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
    .locals 0

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 537
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0

    .line 540
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 542
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0
.end method

.method public flashModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;
    .locals 0

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 468
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0

    .line 471
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 473
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0
.end method

.method public focusModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;
    .locals 0

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 439
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0

    .line 442
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 444
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0
.end method

.method public isoFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;
    .locals 2

    const-string p0, "iso"

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 557
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0

    .line 560
    :cond_0
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 561
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 563
    :cond_1
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 565
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;

    move-result-object p0

    aget-object p0, p0, v0

    return-object p0
.end method

.method public sceneModeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;
    .locals 0

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 497
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0

    .line 500
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 502
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;)Ljava/lang/String;
    .locals 0

    .line 570
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;)Ljava/lang/String;
    .locals 0

    .line 547
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;)Ljava/lang/String;
    .locals 0

    .line 456
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FlashMode;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;)Ljava/lang/String;
    .locals 0

    .line 427
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$FocusMode;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;)Ljava/lang/String;
    .locals 0

    .line 551
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ISO;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;)Ljava/lang/String;
    .locals 0

    .line 485
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$SceneMode;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public stringify(Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;)Ljava/lang/String;
    .locals 0

    .line 514
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toApiCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public whiteBalanceFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
    .locals 0

    const/4 p0, 0x0

    if-nez p1, :cond_0

    .line 526
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0

    .line 529
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Stringifier;->toEnumCaseFunc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 531
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    move-result-object p1

    aget-object p0, p1, p0

    return-object p0
.end method
