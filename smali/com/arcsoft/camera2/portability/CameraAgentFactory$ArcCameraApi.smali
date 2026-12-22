.class public final enum Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
.super Ljava/lang/Enum;
.source "CameraAgentFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraAgentFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ArcCameraApi"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

.field public static final enum API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

.field public static final enum API_2:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

.field public static final enum AUTO:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 36
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->AUTO:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 39
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const-string v3, "API_1"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_1:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    .line 42
    new-instance v3, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const-string v5, "API_2"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->API_2:Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 34
    sput-object v5, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
    .locals 1

    .line 34
    const-class v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;
    .locals 1

    .line 34
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    invoke-virtual {v0}, [Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera2/portability/CameraAgentFactory$ArcCameraApi;

    return-object v0
.end method
