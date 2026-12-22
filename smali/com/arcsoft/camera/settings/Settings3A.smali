.class public Lcom/arcsoft/camera/settings/Settings3A;
.super Ljava/lang/Object;
.source "Settings3A.java"


# static fields
.field private static final CAMERA_AE_REGION_BOX:F = 0.3f

.field private static final CAMERA_AF_REGION_BOX:F = 0.2f

.field private static final CAMERA_FOCUS_HOLD_MILLIS:I = 0xbb8

.field private static final CAMERA_REGION_WEIGHT:F = 0.022f


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAutoFocusRegionWidth()F
    .locals 1

    const v0, 0x3e4ccccd    # 0.2f

    return v0
.end method

.method public static getFocusHoldMillis()I
    .locals 1

    const/16 v0, 0xbb8

    return v0
.end method

.method public static getMeteringRegionWeight()F
    .locals 1

    const v0, 0x3cb43958    # 0.022f

    return v0
.end method

.method public static getMeteringRegionWidth()F
    .locals 1

    const v0, 0x3e99999a    # 0.3f

    return v0
.end method
