.class Lcom/arcsoft/camera/PhotoUI$DecodeTask;
.super Landroid/os/AsyncTask;
.source "PhotoUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/PhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private final mData:[B

.field private final mMirror:Z

.field private final mOrientation:I

.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/PhotoUI;[BIZ)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 233
    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mData:[B

    .line 234
    iput p3, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mOrientation:I

    .line 235
    iput-boolean p4, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mMirror:Z

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;
    .locals 8

    .line 241
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mData:[B

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->downSample([BI)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 242
    iget v0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mOrientation:I

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mMirror:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p1

    .line 243
    :cond_1
    :goto_0
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 244
    iget-boolean v0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mMirror:Z

    if-eqz v0, :cond_2

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 246
    invoke-virtual {v6, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 248
    :cond_2
    iget p0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->mOrientation:I

    int-to-float p0, p0

    invoke-virtual {v6, p0}, Landroid/graphics/Matrix;->preRotate(F)Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 249
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p1, :cond_3

    .line 250
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_3

    .line 251
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_3
    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 227
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI$DecodeTask;->doInBackground([Ljava/lang/Void;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method
