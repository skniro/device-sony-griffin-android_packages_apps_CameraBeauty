.class Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;
.super Ljava/lang/Object;
.source "FacialAdaptor.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraFaceDetectionCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/facial/FacialAdaptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "FaceDetectionCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/facial/FacialAdaptor;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFaceDetection([Landroid/hardware/Camera$Face;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 5

    .line 42
    new-instance p2, Lcom/arcsoft/camera/engine/def/MFaceResult;

    invoke-direct {p2}, Lcom/arcsoft/camera/engine/def/MFaceResult;-><init>()V

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 43
    array-length v1, p1

    if-eqz v1, :cond_1

    .line 44
    array-length v1, p1

    iput v1, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    .line 45
    array-length v1, p1

    new-array v1, v1, [Landroid/graphics/Rect;

    iput-object v1, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    .line 46
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    .line 47
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->featureType:[I

    .line 48
    array-length v1, p1

    new-array v1, v1, [I

    iput-object v1, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    move v1, v0

    .line 50
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 51
    aget-object v2, p1, v1

    .line 52
    iget-object v3, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    const/4 v4, 0x3

    aput v4, v3, v1

    .line 53
    iget-object v3, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    new-instance v4, Landroid/graphics/Rect;

    iget-object v2, v2, Landroid/hardware/Camera$Face;->rect:Landroid/graphics/Rect;

    invoke-direct {v4, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    aput-object v4, v3, v1

    .line 54
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {v4}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$000(Lcom/arcsoft/camera/facial/FacialAdaptor;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->left:I

    .line 55
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget v3, v2, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {v4}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$000(Lcom/arcsoft/camera/facial/FacialAdaptor;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    .line 56
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget v3, v2, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {v4}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$100(Lcom/arcsoft/camera/facial/FacialAdaptor;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->top:I

    .line 57
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v2, v2, v1

    iget v3, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {v4}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$100(Lcom/arcsoft/camera/facial/FacialAdaptor;)F

    move-result v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    .line 58
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->featureType:[I

    aput v0, v2, v1

    .line 59
    array-length v2, p1

    div-int/lit8 v2, v2, 0x2

    if-ne v1, v2, :cond_0

    .line 60
    iget-object v2, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    const/4 v3, 0x1

    aput v3, v2, v1

    .line 62
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {v2}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$200(Lcom/arcsoft/camera/facial/FacialAdaptor;)Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Tag Face: Number = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "orientation = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    aget v4, v4, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", left ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v4, v4, v1

    iget v4, v4, Landroid/graphics/Rect;->left:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", top ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v4, v4, v1

    iget v4, v4, Landroid/graphics/Rect;->top:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", right ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v4, v4, v1

    iget v4, v4, Landroid/graphics/Rect;->right:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", bottom ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v4, v4, v1

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 65
    :cond_1
    iput v0, p2, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    .line 68
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/facial/FacialAdaptor$FaceDetectionCallback;->this$0:Lcom/arcsoft/camera/facial/FacialAdaptor;

    invoke-static {p0}, Lcom/arcsoft/camera/facial/FacialAdaptor;->access$300(Lcom/arcsoft/camera/facial/FacialAdaptor;)Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/arcsoft/camera/facial/FacialAdaptor$IFacialAdaptorCallback;->onFaceResultCallback(Lcom/arcsoft/camera/engine/def/MFaceResult;)V

    return-void
.end method
