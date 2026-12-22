.class public final enum Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;
.super Ljava/lang/Enum;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Feature"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum DENOISE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum HDR_BURST:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

.field public static final enum ZSL:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 345
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v1, "ZOOM"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZOOM:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 349
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v3, "VIDEO_SNAPSHOT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_SNAPSHOT:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 353
    new-instance v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v5, "FOCUS_AREA"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FOCUS_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 357
    new-instance v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v7, "METERING_AREA"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->METERING_AREA:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 361
    new-instance v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v9, "AUTO_EXPOSURE_LOCK"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_EXPOSURE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 365
    new-instance v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v11, "AUTO_WHITE_BALANCE_LOCK"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->AUTO_WHITE_BALANCE_LOCK:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 369
    new-instance v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v13, "VIDEO_STABILIZATION"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->VIDEO_STABILIZATION:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 373
    new-instance v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v15, "EXPOSURE"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->EXPOSURE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 377
    new-instance v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v14, "ZSL"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->ZSL:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 381
    new-instance v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v12, "DENOISE"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->DENOISE:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 385
    new-instance v12, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v10, "FLIP"

    const/16 v8, 0xa

    invoke-direct {v12, v10, v8}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v12, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->FLIP:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    .line 390
    new-instance v10, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const-string v8, "HDR_BURST"

    const/16 v6, 0xb

    invoke-direct {v10, v8, v6}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;-><init>(Ljava/lang/String;I)V

    sput-object v10, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->HDR_BURST:Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    const/16 v8, 0xc

    new-array v8, v8, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    aput-object v0, v8, v2

    aput-object v1, v8, v4

    const/4 v0, 0x2

    aput-object v3, v8, v0

    const/4 v0, 0x3

    aput-object v5, v8, v0

    const/4 v0, 0x4

    aput-object v7, v8, v0

    const/4 v0, 0x5

    aput-object v9, v8, v0

    const/4 v0, 0x6

    aput-object v11, v8, v0

    const/4 v0, 0x7

    aput-object v13, v8, v0

    const/16 v0, 0x8

    aput-object v15, v8, v0

    const/16 v0, 0x9

    aput-object v14, v8, v0

    const/16 v0, 0xa

    aput-object v12, v8, v0

    aput-object v10, v8, v6

    .line 341
    sput-object v8, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 341
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;
    .locals 1

    .line 341
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;
    .locals 1

    .line 341
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    invoke-virtual {v0}, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Feature;

    return-object v0
.end method
