.class public Lcom/arcsoft/camera/facial/FacialEngine;
.super Ljava/lang/Object;
.source "FacialEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/facial/FacialEngine$FacialEngineCallback;
    }
.end annotation


# static fields
.field public static final FACE_STATUS_LOCKED:I = 0x2

.field public static final FACE_STATUS_NORMAL:I = 0x0

.field public static final FACE_STATUS_SELECTED:I = 0x1

.field public static final VALUE_FACE_FEATURE_BLINK:I = 0x2

.field public static final VALUE_FACE_FEATURE_BLINK_SMILE:I = 0x3

.field public static final VALUE_FACE_FEATURE_FACE:I = 0x0

.field public static final VALUE_FACE_FEATURE_HAND_WAVE:I = 0x10

.field public static final VALUE_FACE_FEATURE_PET:I = 0x4

.field public static final VALUE_FACE_FEATURE_SMILE:I = 0x1

.field public static final VALUE_FACE_FEATURE_VSIGN:I = 0x8

.field public static final VALUE_FACE_TRACK_MAX_NUMBER:I = 0xa

.field private static final mCameraId:I


# instance fields
.field private mArcSoftFaceDetectHandler:I

.field private mCallback:Lcom/arcsoft/camera/facial/FacialEngine$FacialEngineCallback;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/facial/FacialEngine$FacialEngineCallback;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialEngine;->mArcSoftFaceDetectHandler:I

    .line 46
    iput-object p1, p0, Lcom/arcsoft/camera/facial/FacialEngine;->mCallback:Lcom/arcsoft/camera/facial/FacialEngine$FacialEngineCallback;

    return-void
.end method

.method private arcsoftFace2UIFace(Lcom/arcsoft/camera/engine/def/MFaceResult;II)V
    .locals 3

    .line 81
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/facial/FacialEngine;->checkMFaceResult(Lcom/arcsoft/camera/engine/def/MFaceResult;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_3

    if-nez p3, :cond_1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    move v0, p3

    .line 88
    :goto_0
    iget v1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-ge v0, v1, :cond_3

    .line 89
    iget-object v1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    .line 90
    iget-object v1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v1, v1, v0

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-direct {p0, v1, v2, p2, p3}, Lcom/arcsoft/camera/facial/FacialEngine;->scaleRect(Landroid/graphics/Rect;IIZ)V

    .line 91
    iget-object v1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v1, v1, v0

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/facial/FacialEngine;->checkRectMargin(Landroid/graphics/Rect;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private calMargin(III)I
    .locals 0

    add-int p0, p1, p2

    if-gt p0, p3, :cond_0

    goto :goto_0

    :cond_0
    sub-int p1, p3, p2

    :goto_0
    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1
.end method

.method private checkMFaceResult(Lcom/arcsoft/camera/engine/def/MFaceResult;)Z
    .locals 0

    if-eqz p1, :cond_1

    .line 74
    iget-object p0, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    if-eqz p0, :cond_1

    iget p0, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-eqz p0, :cond_1

    iget-object p0, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    array-length p0, p0

    iget p1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-ge p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private checkRectMargin(Landroid/graphics/Rect;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-lt v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 141
    :goto_0
    iget v1, p1, Landroid/graphics/Rect;->left:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-direct {p0, v1, v0, v2}, Lcom/arcsoft/camera/facial/FacialEngine;->calMargin(III)I

    move-result v1

    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 142
    iget v1, p1, Landroid/graphics/Rect;->top:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    iget v2, v2, Lcom/arcsoft/camera/utils/Size;->height:I

    invoke-direct {p0, v1, v0, v2}, Lcom/arcsoft/camera/facial/FacialEngine;->calMargin(III)I

    move-result p0

    iput p0, p1, Landroid/graphics/Rect;->top:I

    .line 143
    iget p0, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr p0, v0

    iput p0, p1, Landroid/graphics/Rect;->right:I

    .line 144
    iget p0, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr p0, v0

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private scaleRect(Landroid/graphics/Rect;IIZ)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object p0

    iget p0, p0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->height:I

    if-ge p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_3

    if-eqz p4, :cond_2

    .line 104
    iget p0, p1, Landroid/graphics/Rect;->left:I

    mul-int/2addr p0, p2

    div-int/2addr p0, p3

    sub-int p0, p2, p0

    .line 105
    iget p4, p1, Landroid/graphics/Rect;->right:I

    mul-int/2addr p4, p2

    div-int/2addr p4, p3

    sub-int p4, p2, p4

    goto :goto_1

    .line 107
    :cond_2
    iget p0, p1, Landroid/graphics/Rect;->left:I

    mul-int/2addr p0, p2

    div-int/2addr p0, p3

    .line 108
    iget p4, p1, Landroid/graphics/Rect;->right:I

    mul-int/2addr p4, p2

    div-int/2addr p4, p3

    .line 111
    :goto_1
    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    mul-int/2addr v0, p2

    div-int/2addr v0, p3

    sub-int v0, p2, v0

    .line 112
    iget v1, p1, Landroid/graphics/Rect;->top:I

    mul-int/2addr v1, p2

    div-int/2addr v1, p3

    sub-int/2addr p2, v1

    .line 114
    iput v0, p1, Landroid/graphics/Rect;->left:I

    .line 115
    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 116
    iput p0, p1, Landroid/graphics/Rect;->top:I

    .line 117
    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_3

    :cond_3
    if-eqz p4, :cond_4

    .line 120
    iget p0, p1, Landroid/graphics/Rect;->right:I

    mul-int/2addr p0, p2

    div-int/2addr p0, p3

    sub-int p0, p2, p0

    .line 121
    iget p4, p1, Landroid/graphics/Rect;->left:I

    mul-int/2addr p4, p2

    div-int/2addr p4, p3

    sub-int p4, p2, p4

    goto :goto_2

    .line 123
    :cond_4
    iget p0, p1, Landroid/graphics/Rect;->left:I

    mul-int/2addr p0, p2

    div-int/2addr p0, p3

    .line 124
    iget p4, p1, Landroid/graphics/Rect;->right:I

    mul-int/2addr p4, p2

    div-int/2addr p4, p3

    .line 126
    :goto_2
    iget v0, p1, Landroid/graphics/Rect;->top:I

    mul-int/2addr v0, p2

    div-int/2addr v0, p3

    .line 127
    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    mul-int/2addr v1, p2

    div-int/2addr v1, p3

    .line 129
    iput p0, p1, Landroid/graphics/Rect;->left:I

    .line 130
    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 131
    iput v0, p1, Landroid/graphics/Rect;->top:I

    .line 132
    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    :goto_3
    return-void
.end method


# virtual methods
.method public declared-synchronized FaceDetect([BII)V
    .locals 0

    monitor-enter p0

    .line 72
    monitor-exit p0

    return-void
.end method

.method public startFaceDetection()V
    .locals 0

    return-void
.end method

.method public stopFaceDetection()V
    .locals 1

    .line 56
    iget v0, p0, Lcom/arcsoft/camera/facial/FacialEngine;->mArcSoftFaceDetectHandler:I

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 58
    iput v0, p0, Lcom/arcsoft/camera/facial/FacialEngine;->mArcSoftFaceDetectHandler:I

    :cond_0
    return-void
.end method
