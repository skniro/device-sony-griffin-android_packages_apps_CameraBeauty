.class public final enum Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;
.super Ljava/lang/Enum;
.source "ConfigManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ConfigManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "LOAD_FILE_TYPE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum ANTISHAKING:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum BURST_PMK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum DLIGHT:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum HDR:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum NIGHTHAWK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum NIGHT_SHOT:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

.field public static final enum SMART_DENOISE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 102
    new-instance v0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NONE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v1, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v3, "NIGHT_SHOT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NIGHT_SHOT:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v3, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v5, "HDR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->HDR:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v5, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v7, "BURST_PMK"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->BURST_PMK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v7, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v9, "NIGHTHAWK"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->NIGHTHAWK:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v9, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v11, "SMART_DENOISE"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->SMART_DENOISE:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v11, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v13, "DLIGHT"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->DLIGHT:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    new-instance v13, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const-string v15, "ANTISHAKING"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->ANTISHAKING:Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    const/16 v15, 0x8

    new-array v15, v15, [Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    .line 101
    sput-object v15, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->$VALUES:[Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;
    .locals 1

    .line 101
    const-class v0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;
    .locals 1

    .line 101
    sget-object v0, Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->$VALUES:[Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    invoke-virtual {v0}, [Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera/ConfigManager$LOAD_FILE_TYPE;

    return-object v0
.end method
