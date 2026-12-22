.class public final enum Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
.super Ljava/lang/Enum;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ColorEffect"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum AQUA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum BLACKBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum BROWN:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum MONO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum NEGATIVE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum POSTERIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum SEPIA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum SOLARIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

.field public static final enum WHITEBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 318
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NONE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v3, "MONO"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->MONO:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v5, "NEGATIVE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->NEGATIVE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v7, "BROWN"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BROWN:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v9, "SEPIA"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SEPIA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v11, "AQUA"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->AQUA:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v13, "WHITEBOARD"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->WHITEBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v15, "BLACKBOARD"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->BLACKBOARD:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v14, "SOLARIZE"

    const/16 v12, 0x8

    invoke-direct {v15, v14, v12}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v15, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->SOLARIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    new-instance v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const-string v12, "POSTERIZE"

    const/16 v10, 0x9

    invoke-direct {v14, v12, v10}, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;-><init>(Ljava/lang/String;I)V

    sput-object v14, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->POSTERIZE:Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    const/16 v12, 0xa

    new-array v12, v12, [Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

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

    .line 317
    sput-object v12, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 317
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
    .locals 1

    .line 317
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;
    .locals 1

    .line 317
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    invoke-virtual {v0}, [Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$ColorEffect;

    return-object v0
.end method
