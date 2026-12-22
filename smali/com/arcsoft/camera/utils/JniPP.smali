.class public Lcom/arcsoft/camera/utils/JniPP;
.super Ljava/lang/Object;
.source "JniPP.java"


# static fields
.field public static final MPAF_16BITS:I = 0x5000000

.field public static final MPAF_32BITS:I = 0x7000000

.field public static final MPAF_BGR:I = 0x1000

.field public static final MPAF_OTHERS_NV21:I = 0x70000002

.field public static final MPAF_RGB16_R5G6B5:I

.field public static final MPAF_RGB32_A8R8G8B8:I

.field public static final MPAF_RGB32_B8G8R8A8:I

.field public static final MPAF_RGBA_BASE:I = 0x30000000

.field public static final MPAF_RGB_BASE:I = 0x10000000


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    .line 16
    invoke-static {v0}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_R(I)I

    move-result v1

    const/high16 v2, 0x15000000

    or-int/2addr v1, v2

    const/4 v2, 0x6

    invoke-static {v2}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_G(I)I

    move-result v2

    or-int/2addr v1, v2

    invoke-static {v0}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_B(I)I

    move-result v0

    or-int/2addr v0, v1

    sput v0, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB16_R5G6B5:I

    const/16 v0, 0x8

    .line 17
    invoke-static {v0}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_R(I)I

    move-result v1

    const/high16 v2, 0x37000000

    or-int/2addr v1, v2

    invoke-static {v0}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_G(I)I

    move-result v2

    or-int/2addr v1, v2

    invoke-static {v0}, Lcom/arcsoft/camera/utils/JniPP;->MPAF_MAKE_B(I)I

    move-result v0

    or-int/2addr v0, v1

    sput v0, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB32_A8R8G8B8:I

    or-int/lit16 v0, v0, 0x1000

    .line 18
    sput v0, Lcom/arcsoft/camera/utils/JniPP;->MPAF_RGB32_B8G8R8A8:I

    :try_start_0
    const-string v0, "mpbase"

    .line 34
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "pp"

    .line 35
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 37
    invoke-virtual {v0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native ConvertCS([BIIIIII)[B
.end method

.method private static native ConvertCS2Bitmap([BIIIIIIII)Landroid/graphics/Bitmap;
.end method

.method private static native ConvertCSEx([Ljava/nio/ByteBuffer;IIIIII)[B
.end method

.method private static native ConvertCSExx(JIII)[B
.end method

.method public static final MPAF_MAKE_B(I)I
    .locals 0

    add-int/lit8 p0, p0, -0x1

    shl-int/lit8 p0, p0, 0x0

    return p0
.end method

.method public static final MPAF_MAKE_G(I)I
    .locals 0

    add-int/lit8 p0, p0, -0x1

    shl-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public static final MPAF_MAKE_R(I)I
    .locals 0

    add-int/lit8 p0, p0, -0x1

    shl-int/lit8 p0, p0, 0x8

    return p0
.end method

.method private static native SetLogLevel(I)V
.end method

.method public static convertCS([BIIIIII)[B
    .locals 0

    .line 57
    invoke-static/range {p0 .. p6}, Lcom/arcsoft/camera/utils/JniPP;->ConvertCS([BIIIIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static convertCS2Bitmap([BIIIIIIII)Landroid/graphics/Bitmap;
    .locals 0

    .line 53
    invoke-static/range {p0 .. p8}, Lcom/arcsoft/camera/utils/JniPP;->ConvertCS2Bitmap([BIIIIIIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static convertCSEx([Ljava/nio/ByteBuffer;IIIIIIZ)[B
    .locals 0

    .line 49
    invoke-static/range {p0 .. p6}, Lcom/arcsoft/camera/utils/JniPP;->ConvertCSEx([Ljava/nio/ByteBuffer;IIIIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static convertCSExx(JIII)[B
    .locals 0

    .line 45
    invoke-static {p0, p1, p2, p3, p4}, Lcom/arcsoft/camera/utils/JniPP;->ConvertCSExx(JIII)[B

    move-result-object p0

    return-object p0
.end method
