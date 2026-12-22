.class public final enum Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
.super Ljava/lang/Enum;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "WhiteBalance"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum CLOUDY_DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum INCANDESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum SHADE:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum SUNSET:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum TWILIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

.field public static final enum WARM_FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 275
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->AUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 279
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v3, "CLOUDY_DAYLIGHT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 283
    new-instance v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v5, "DAYLIGHT"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->DAYLIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 287
    new-instance v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v7, "FLUORESCENT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 291
    new-instance v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v9, "INCANDESCENT"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->INCANDESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 295
    new-instance v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v11, "SHADE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->SHADE:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 299
    new-instance v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v13, "TWILIGHT"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->TWILIGHT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 303
    new-instance v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v15, "WARM_FLUORESCENT"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->WARM_FLUORESCENT:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 307
    new-instance v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v14, "SUNSET"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->SUNSET:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    .line 311
    new-instance v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const-string v12, "OFF"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->OFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    const/16 v12, 0xa

    new-array v12, v12, [Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    aput-object v0, v12, v2

    aput-object v1, v12, v4

    aput-object v3, v12, v6

    aput-object v5, v12, v8

    const/4 v0, 0x4

    aput-object v7, v12, v0

    const/4 v0, 0x5

    aput-object v9, v12, v0

    const/4 v0, 0x6

    aput-object v11, v12, v0

    const/4 v0, 0x7

    aput-object v13, v12, v0

    const/16 v0, 0x8

    aput-object v15, v12, v0

    aput-object v14, v12, v10

    .line 271
    sput-object v12, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 271
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
    .locals 1

    .line 271
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;
    .locals 1

    .line 271
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    invoke-virtual {v0}, [Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$WhiteBalance;

    return-object v0
.end method
