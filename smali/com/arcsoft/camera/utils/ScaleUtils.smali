.class public Lcom/arcsoft/camera/utils/ScaleUtils;
.super Ljava/lang/Object;
.source "ScaleUtils.java"


# static fields
.field private static SCALE_BASE_DPI:I = 0x140

.field private static SCALE_BASE_X:I = 0xa00

.field private static SCALE_BASE_Y:I = 0x5e0

.field private static SCREEN_DPI:I = 0x140

.field private static SCREEN_HEIGHT:I = 0x5e0

.field private static SCREEN_WIDTH:I = 0xa00


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDeviceDensity(Landroid/app/Activity;)F
    .locals 1

    .line 40
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    .line 41
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 42
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 43
    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 44
    iget p0, v0, Landroid/util/DisplayMetrics;->density:F

    return p0
.end method

.method public static getXScale()F
    .locals 2

    .line 57
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public static getYScale()F
    .locals 2

    .line 69
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public static scale(I)I
    .locals 3

    .line 81
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    mul-int/2addr v0, v1

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    sget v2, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    mul-int/2addr v1, v2

    if-lt v0, v1, :cond_0

    .line 82
    invoke-static {p0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleY(I)I

    move-result p0

    return p0

    .line 84
    :cond_0
    invoke-static {p0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleX(I)I

    move-result p0

    return p0
.end method

.method public static scaleFactor()F
    .locals 3

    .line 88
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    mul-int/2addr v0, v1

    sget v1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    sget v2, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    mul-int/2addr v1, v2

    if-lt v0, v1, :cond_0

    .line 89
    invoke-static {}, Lcom/arcsoft/camera/utils/ScaleUtils;->getYScale()F

    move-result v0

    return v0

    .line 91
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/utils/ScaleUtils;->getXScale()F

    move-result v0

    return v0
.end method

.method public static scaleInit(IIIIII)V
    .locals 0

    .line 48
    sput p0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    .line 49
    sput p1, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    .line 50
    sput p2, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_DPI:I

    .line 51
    sput p3, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    .line 52
    sput p4, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    .line 53
    sput p5, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_DPI:I

    return-void
.end method

.method public static scaleInit(Landroid/app/Activity;III)V
    .locals 8

    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    .line 21
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    .line 24
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    if-ge v1, v0, :cond_0

    move v2, v0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v0

    move v2, v1

    .line 33
    :goto_0
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 34
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 35
    iget v4, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    move v5, p1

    move v6, p2

    move v7, p3

    invoke-static/range {v2 .. v7}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleInit(IIIIII)V

    return-void
.end method

.method public static scaleX(I)I
    .locals 1

    .line 61
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    div-int/2addr p0, v0

    return p0
.end method

.method public static scaleXWithDPI(I)I
    .locals 1

    .line 65
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_WIDTH:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_DPI:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_X:I

    div-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_DPI:I

    div-int/2addr p0, v0

    return p0
.end method

.method public static scaleY(I)I
    .locals 1

    .line 73
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    div-int/2addr p0, v0

    return p0
.end method

.method public static scaleYWithDPI(I)I
    .locals 1

    .line 77
    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_HEIGHT:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_DPI:I

    mul-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCALE_BASE_Y:I

    div-int/2addr p0, v0

    sget v0, Lcom/arcsoft/camera/utils/ScaleUtils;->SCREEN_DPI:I

    div-int/2addr p0, v0

    return p0
.end method
