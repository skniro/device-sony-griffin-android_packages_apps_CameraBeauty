.class public Lcom/arcsoft/camera/utils/StreamPreviewGL;
.super Landroid/opengl/GLSurfaceView;
.source "StreamPreviewGL.java"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final mTexCoord_0:[F

.field private static final mTexCoord_0_MIRROR:[F

.field private static final mTexCoord_180:[F

.field private static final mTexCoord_180_MIRROR:[F

.field private static final mTexCoord_270:[F

.field private static final mTexCoord_270_MIRROR:[F

.field private static final mTexCoord_90:[F

.field private static final mTexCoord_90_MIRROR:[F


# instance fields
.field private NV21:Z

.field private mContext:Landroid/content/Context;

.field private final mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

.field private mNeedDrawBlackScreen:Z

.field private mOldPreviewHeight:I

.field private mOldPreviewWidth:I

.field private final mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

.field private mOrientation:I

.field private mPitch:I

.field private mPositionHandle:I

.field private mPreviewArea:Landroid/graphics/RectF;

.field private mPreviewBuffer:[Ljava/nio/ByteBuffer;

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private mProgram:I

.field private mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

.field private mStrFragmentShader:Ljava/lang/String;

.field private mStrVertexShader:Ljava/lang/String;

.field private mSurfaceHeight:I

.field private mSurfaceWidth:I

.field private mTexCoordBuffer:Ljava/nio/FloatBuffer;

.field private mTexCoordHandle:I

.field private mTexUVHandle:I

.field private mTexYHandle:I

.field private mTextureDataUVBuffer:Ljava/nio/ByteBuffer;

.field private mTextureIds:[I

.field private mVerticesBuffer:Ljava/nio/FloatBuffer;

.field private mbMirror:Z

.field private mbOrinetationMirrorChanged:Z

.field private mbPreviewAreaChanged:Z

.field private mbSurfaceChanged:Z

.field private uNV12Handle:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "StreamPreviewGL"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/16 v0, 0x8

    new-array v1, v0, [F

    .line 47
    fill-array-data v1, :array_0

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_0:[F

    new-array v1, v0, [F

    .line 48
    fill-array-data v1, :array_1

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_90:[F

    new-array v1, v0, [F

    .line 49
    fill-array-data v1, :array_2

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_180:[F

    new-array v1, v0, [F

    .line 50
    fill-array-data v1, :array_3

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_270:[F

    new-array v1, v0, [F

    .line 52
    fill-array-data v1, :array_4

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_0_MIRROR:[F

    new-array v1, v0, [F

    .line 53
    fill-array-data v1, :array_5

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_90_MIRROR:[F

    new-array v1, v0, [F

    .line 54
    fill-array-data v1, :array_6

    sput-object v1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_180_MIRROR:[F

    new-array v0, v0, [F

    .line 55
    fill-array-data v0, :array_7

    sput-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_270_MIRROR:[F

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_5
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_7
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 86
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 27
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mNeedDrawBlackScreen:Z

    const/4 v1, 0x0

    .line 43
    iput-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureDataUVBuffer:Ljava/nio/ByteBuffer;

    .line 44
    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOldPreviewWidth:I

    .line 45
    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOldPreviewHeight:I

    .line 57
    iput-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

    .line 64
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbPreviewAreaChanged:Z

    .line 65
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbSurfaceChanged:Z

    .line 72
    new-instance v0, Lcom/arcsoft/camera/utils/StreamPreviewGL$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL$1;-><init>(Lcom/arcsoft/camera/utils/StreamPreviewGL;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    .line 79
    new-instance v1, Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-direct {v1, v0}, Lcom/arcsoft/camera/utils/FpsStatistics;-><init>(Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;)V

    iput-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    const/16 v1, 0x5a

    .line 81
    iput v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    .line 82
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbOrinetationMirrorChanged:Z

    .line 87
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 91
    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 27
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mNeedDrawBlackScreen:Z

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureDataUVBuffer:Ljava/nio/ByteBuffer;

    .line 44
    iput p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOldPreviewWidth:I

    .line 45
    iput p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOldPreviewHeight:I

    .line 57
    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

    .line 64
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbPreviewAreaChanged:Z

    .line 65
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbSurfaceChanged:Z

    .line 72
    new-instance p2, Lcom/arcsoft/camera/utils/StreamPreviewGL$1;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL$1;-><init>(Lcom/arcsoft/camera/utils/StreamPreviewGL;)V

    iput-object p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOnFpsChangeListener:Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;

    .line 79
    new-instance v0, Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-direct {v0, p2}, Lcom/arcsoft/camera/utils/FpsStatistics;-><init>(Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    const/4 p2, 0x1

    .line 80
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    const/16 v0, 0x5a

    .line 81
    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    .line 82
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbOrinetationMirrorChanged:Z

    .line 92
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->init(Landroid/content/Context;)V

    return-void
.end method

.method private drawTexture()V
    .locals 14

    .line 259
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    if-nez v0, :cond_0

    return-void

    .line 262
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 264
    iget v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPositionHandle:I

    const/4 v2, 0x3

    const/16 v3, 0x1406

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mVerticesBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 265
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPositionHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    .line 266
    iget v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordHandle:I

    const/4 v2, 0x2

    iget-object v6, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordBuffer:Ljava/nio/FloatBuffer;

    invoke-static/range {v1 .. v6}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    .line 267
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const v0, 0x84c0

    .line 269
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 270
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/16 v2, 0xde1

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 271
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPitch:I

    const/16 v3, 0xcf2

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    const/16 v4, 0xde1

    const/16 v6, 0x1909

    .line 272
    iget v7, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewWidth:I

    iget v8, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewHeight:I

    const/4 v9, 0x0

    const/16 v10, 0x1909

    const/16 v11, 0x1401

    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v12

    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 273
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexYHandle:I

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const v0, 0x84c1

    .line 275
    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    .line 276
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    const/4 v4, 0x1

    aget v0, v0, v4

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 277
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPitch:I

    div-int/lit8 v0, v0, 0x2

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    const/16 v5, 0xde1

    const/4 v6, 0x0

    const/16 v7, 0x190a

    .line 279
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewWidth:I

    div-int/lit8 v8, v0, 0x2

    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewHeight:I

    div-int/lit8 v9, v0, 0x2

    const/4 v10, 0x0

    const/16 v11, 0x190a

    const/16 v12, 0x1401

    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    aget-object v0, v0, v4

    .line 280
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v13

    .line 279
    invoke-static/range {v5 .. v13}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    .line 282
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexUVHandle:I

    invoke-static {v0, v4}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/4 v0, 0x5

    const/4 v3, 0x4

    .line 284
    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 286
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPositionHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 287
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordHandle:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    .line 288
    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 289
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->uNV12Handle:I

    iget-boolean p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->NV21:Z

    xor-int/2addr p0, v4

    invoke-static {v0, p0}, Landroid/opengl/GLES20;->glUniform1i(II)V

    return-void
.end method

.method private getTexCoord0()[F
    .locals 0

    .line 245
    iget-boolean p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_0_MIRROR:[F

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_0:[F

    :goto_0
    return-object p0
.end method

.method private getTexCoord180()[F
    .locals 0

    .line 251
    iget-boolean p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_180_MIRROR:[F

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_180:[F

    :goto_0
    return-object p0
.end method

.method private getTexCoord270()[F
    .locals 0

    .line 255
    iget-boolean p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_270_MIRROR:[F

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_270:[F

    :goto_0
    return-object p0
.end method

.method private getTexCoord90()[F
    .locals 0

    .line 248
    iget-boolean p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    if-eqz p0, :cond_0

    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_90_MIRROR:[F

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_90:[F

    :goto_0
    return-object p0
.end method

.method private initShader()V
    .locals 3

    .line 203
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "beauty/vertex.sh"

    invoke-static {v1, v0}, Lcom/arcsoft/camera/utils/ShaderUtils;->loadFromAssetsFile(Ljava/lang/String;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mStrVertexShader:Ljava/lang/String;

    .line 204
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "beauty/frag.sh"

    invoke-static {v1, v0}, Lcom/arcsoft/camera/utils/ShaderUtils;->loadFromAssetsFile(Ljava/lang/String;Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mStrFragmentShader:Ljava/lang/String;

    .line 205
    iget-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mStrVertexShader:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/utils/ShaderUtils;->createProgram(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    .line 206
    sget-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initShader, mProgram = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 208
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    const-string v1, "aPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPositionHandle:I

    .line 209
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    const-string v1, "aTexCoord"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordHandle:I

    .line 210
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    const-string v1, "uTextureY"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexYHandle:I

    .line 211
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    const-string v1, "uTextureUV"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexUVHandle:I

    .line 212
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mProgram:I

    const-string v1, "uNV12"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->uNV12Handle:I

    return-void
.end method

.method private initTexCoord()V
    .locals 3

    .line 216
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbOrinetationMirrorChanged:Z

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initTexCoord, mOrientation: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mbMirror: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 221
    sget-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoord_0:[F

    .line 222
    iget v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    if-eqz v1, :cond_4

    const/16 v2, 0x5a

    if-eq v1, v2, :cond_3

    const/16 v2, 0xb4

    if-eq v1, v2, :cond_2

    const/16 v2, 0x10e

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 233
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getTexCoord270()[F

    move-result-object v0

    goto :goto_0

    .line 230
    :cond_2
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getTexCoord180()[F

    move-result-object v0

    goto :goto_0

    .line 227
    :cond_3
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getTexCoord90()[F

    move-result-object v0

    goto :goto_0

    .line 224
    :cond_4
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->getTexCoord0()[F

    move-result-object v0

    .line 239
    :goto_0
    array-length v1, v0

    mul-int/lit8 v1, v1, 0x4

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTexCoordBuffer:Ljava/nio/FloatBuffer;

    .line 240
    invoke-virtual {v1, v0}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 242
    iput-boolean v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbOrinetationMirrorChanged:Z

    return-void
.end method

.method private initTexture()V
    .locals 9

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 183
    iput-object v1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    const/4 v2, 0x0

    .line 184
    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 186
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    aget v0, v0, v2

    const/16 v1, 0xde1

    invoke-static {v1, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v0, 0x2801

    const/high16 v2, 0x46180000    # 9728.0f

    .line 187
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v3, 0x2800

    const v4, 0x46180400    # 9729.0f

    .line 188
    invoke-static {v1, v3, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v5, 0x2802

    const v6, 0x47012f00    # 33071.0f

    .line 189
    invoke-static {v1, v5, v6}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 v7, 0x2803

    .line 190
    invoke-static {v1, v7, v6}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 192
    iget-object p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    const/4 v8, 0x1

    aget p0, p0, v8

    invoke-static {v1, p0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 193
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 194
    invoke-static {v1, v3, v4}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 195
    invoke-static {v1, v5, v6}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    .line 196
    invoke-static {v1, v7, v6}, Landroid/opengl/GLES20;->glTexParameterf(IIF)V

    const/16 p0, 0xcf5

    .line 199
    invoke-static {p0, v8}, Landroid/opengl/GLES20;->glPixelStorei(II)V

    return-void
.end method

.method private initVertexCoord()V
    .locals 8

    .line 105
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    if-nez v0, :cond_0

    return-void

    .line 108
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbPreviewAreaChanged:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mVerticesBuffer:Ljava/nio/FloatBuffer;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbSurfaceChanged:Z

    if-eqz v0, :cond_3

    .line 110
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v0

    const/high16 v1, 0x44340000    # 720.0f

    const/high16 v2, 0x40000000    # 2.0f

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float/2addr v0, v2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float/2addr v0, v1

    iget-object v3, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v0, v3

    .line 111
    :goto_0
    sget-object v3, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initVertexCoord previewWidth: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", previewHeight: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 112
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initVertexCoord surfaceWidth: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", surfaceHeight: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 114
    iget v4, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceWidth:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    mul-float/2addr v1, v2

    .line 115
    iget v4, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceHeight:I

    int-to-float v4, v4

    div-float/2addr v0, v4

    mul-float/2addr v0, v2

    const/high16 v2, -0x40800000    # -1.0f

    .line 116
    iget-object v4, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceWidth:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float/2addr v4, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 117
    iget-object v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget v6, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceHeight:I

    int-to-float v6, v6

    div-float/2addr v5, v6

    sub-float/2addr v2, v5

    add-float/2addr v1, v4

    sub-float v0, v2, v0

    .line 120
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initVertexCoord left: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", right: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", top: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", bottom: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v3, 0xc

    new-array v3, v3, [F

    const/4 v5, 0x0

    aput v4, v3, v5

    const/4 v6, 0x1

    aput v2, v3, v6

    const/4 v6, 0x2

    const/4 v7, 0x0

    aput v7, v3, v6

    const/4 v6, 0x3

    aput v4, v3, v6

    const/4 v4, 0x4

    aput v0, v3, v4

    const/4 v4, 0x5

    aput v7, v3, v4

    const/4 v4, 0x6

    aput v1, v3, v4

    const/4 v4, 0x7

    aput v2, v3, v4

    const/16 v2, 0x8

    aput v7, v3, v2

    const/16 v2, 0x9

    aput v1, v3, v2

    const/16 v1, 0xa

    aput v0, v3, v1

    const/16 v0, 0xb

    aput v7, v3, v0

    const/16 v0, 0x30

    .line 123
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mVerticesBuffer:Ljava/nio/FloatBuffer;

    .line 124
    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 125
    iput-boolean v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbPreviewAreaChanged:Z

    .line 126
    iput-boolean v5, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbSurfaceChanged:Z

    :cond_3
    return-void
.end method


# virtual methods
.method public drawBlackScreen()V
    .locals 1

    const/4 v0, 0x1

    .line 306
    iput-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mNeedDrawBlackScreen:Z

    .line 307
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->requestRender()V

    .line 308
    iget-object p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

    if-eqz p0, :cond_0

    .line 309
    invoke-interface {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;->onRenderNotify()V

    :cond_0
    return-void
.end method

.method public drawPreviewFrame([Ljava/nio/ByteBuffer;III)Z
    .locals 0

    .line 293
    iput-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    .line 294
    iput p4, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPitch:I

    const/4 p1, 0x0

    .line 296
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mNeedDrawBlackScreen:Z

    .line 297
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->requestRender()V

    .line 298
    iget-object p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

    if-eqz p2, :cond_0

    .line 299
    invoke-interface {p2}, Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;->onRenderNotify()V

    .line 302
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    :cond_1
    return p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mContext:Landroid/content/Context;

    const/4 p1, 0x2

    .line 133
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setEGLContextClientVersion(I)V

    .line 134
    invoke-virtual {p0, p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    const/4 p1, 0x0

    .line 135
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->setRenderMode(I)V

    return-void
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 159
    iget-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/FpsStatistics;->start()V

    .line 160
    iget-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mFpsStatistics:Lcom/arcsoft/camera/utils/FpsStatistics;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/FpsStatistics;->onFrameAvailable()V

    const/16 p1, 0x4100

    .line 162
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    .line 164
    iget-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mNeedDrawBlackScreen:Z

    if-eqz p1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    const/4 p1, 0x0

    .line 165
    invoke-static {p1, p1, p1, p0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    goto :goto_0

    .line 167
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->initTexCoord()V

    .line 168
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->initVertexCoord()V

    .line 169
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->drawTexture()V

    :goto_0
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2

    .line 148
    sget-object p1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSurfaceChanged, width = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 149
    invoke-static {p1, p1, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 150
    iget p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceWidth:I

    if-ne p1, p2, :cond_0

    iget p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceHeight:I

    if-eq p1, p3, :cond_1

    .line 151
    :cond_0
    iput p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceWidth:I

    .line 152
    iput p3, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mSurfaceHeight:I

    const/4 p1, 0x1

    .line 153
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbSurfaceChanged:Z

    :cond_1
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 0

    .line 140
    sget-object p1, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "onSurfaceCreated"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/high16 p2, 0x3f800000    # 1.0f

    .line 141
    invoke-static {p1, p1, p1, p2}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 142
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->initTexture()V

    .line 143
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/StreamPreviewGL;->initShader()V

    return-void
.end method

.method public releaseGLView()V
    .locals 2

    .line 327
    iget-object p0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mTextureIds:[I

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 328
    invoke-static {v0, p0, v1}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    :cond_0
    return-void
.end method

.method public setDataFormat(Z)V
    .locals 0

    .line 323
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->NV21:Z

    return-void
.end method

.method public setOrientationMirror(IZ)V
    .locals 3

    .line 314
    sget-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setOrientation, orientation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 315
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    if-ne v0, p1, :cond_0

    iget-boolean v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    if-eq v0, p2, :cond_1

    .line 316
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mOrientation:I

    .line 317
    iput-boolean p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbMirror:Z

    const/4 p1, 0x1

    .line 318
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbOrinetationMirrorChanged:Z

    :cond_1
    return-void
.end method

.method public setPreviewArea(Landroid/graphics/RectF;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewArea:Landroid/graphics/RectF;

    const/4 p1, 0x1

    .line 101
    iput-boolean p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mbPreviewAreaChanged:Z

    return-void
.end method

.method public setPreviewSize(II)V
    .locals 3

    .line 174
    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewWidth:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewHeight:I

    if-eq v0, p2, :cond_1

    .line 175
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPreviewSize, previewWidth = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", previewHeight = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 176
    iput p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewWidth:I

    .line 177
    iput p2, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewHeight:I

    const/4 p1, 0x0

    .line 178
    iput-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mPreviewBuffer:[Ljava/nio/ByteBuffer;

    :cond_1
    return-void
.end method

.method public setRenderListener(Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/arcsoft/camera/utils/StreamPreviewGL;->mRenderListener:Lcom/arcsoft/camera/utils/StreamPreviewGL$OnRenderListener;

    return-void
.end method
