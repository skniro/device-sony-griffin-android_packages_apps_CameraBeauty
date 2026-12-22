.class public final enum Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
.super Ljava/lang/Enum;
.source "CameraCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Antibanding"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

.field public static final enum ANTIBANDING50HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

.field public static final enum ANTIBANDING60HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

.field public static final enum ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

.field public static final enum ANTIBANDINGOFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 334
    new-instance v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    const-string v1, "ANTIBANDINGOFF"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGOFF:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    .line 335
    new-instance v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    const-string v3, "ANTIBANDING50HZ"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING50HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    new-instance v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    const-string v5, "ANTIBANDING60HZ"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDING60HZ:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    new-instance v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    const-string v7, "ANTIBANDINGAUTO"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->ANTIBANDINGAUTO:Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 333
    sput-object v7, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 333
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
    .locals 1

    .line 333
    const-class v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;
    .locals 1

    .line 333
    sget-object v0, Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->$VALUES:[Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    invoke-virtual {v0}, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera2/portability/CameraCapabilities$Antibanding;

    return-object v0
.end method
