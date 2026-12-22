.class public Lcom/arcsoft/camera/app/OrientationConfig;
.super Ljava/lang/Object;
.source "OrientationConfig.java"


# static fields
.field public static final ORIENTATION_LANDSCAPE:I = 0x1

.field public static final ORIENTATION_LAND_REV:I = 0x3

.field public static final ORIENTATION_PORTRAIT:I = 0x0

.field public static final ORIENTATION_PORT_REV:I = 0x2

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static mOrientation:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 8
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "OrientationConfig"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/OrientationConfig;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, 0x0

    .line 20
    sput v0, Lcom/arcsoft/camera/app/OrientationConfig;->mOrientation:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getOrientationDirecton()I
    .locals 1

    .line 38
    sget v0, Lcom/arcsoft/camera/app/OrientationConfig;->mOrientation:I

    return v0
.end method

.method public static parseOrientationDirecton(I)I
    .locals 2

    .line 23
    sget v0, Lcom/arcsoft/camera/app/OrientationConfig;->mOrientation:I

    const/16 v1, 0x28

    if-ge p0, v1, :cond_0

    if-gtz p0, :cond_1

    :cond_0
    const/16 v1, 0x140

    if-le p0, v1, :cond_2

    :cond_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/16 v1, 0x8c

    if-le p0, v1, :cond_3

    const/16 v1, 0xdc

    if-ge p0, v1, :cond_3

    const/4 v0, 0x2

    goto :goto_0

    :cond_3
    const/16 v1, 0x32

    if-le p0, v1, :cond_4

    const/16 v1, 0x82

    if-ge p0, v1, :cond_4

    const/4 v0, 0x3

    goto :goto_0

    :cond_4
    const/16 v1, 0xe6

    if-le p0, v1, :cond_5

    const/16 v1, 0x136

    if-ge p0, v1, :cond_5

    const/4 v0, 0x1

    :cond_5
    :goto_0
    return v0
.end method

.method public static setOrientationDirecton(I)V
    .locals 0

    .line 42
    sput p0, Lcom/arcsoft/camera/app/OrientationConfig;->mOrientation:I

    return-void
.end method
