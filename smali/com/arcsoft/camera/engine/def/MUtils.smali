.class public Lcom/arcsoft/camera/engine/def/MUtils;
.super Ljava/lang/Object;
.source "MUtils.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native CreateAMCM()I
.end method

.method public static native DestroyAMCM(I)I
.end method

.method public static GetAndroidVersion()I
    .locals 1

    .line 50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    return v0
.end method
