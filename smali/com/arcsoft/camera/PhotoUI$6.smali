.class Lcom/arcsoft/camera/PhotoUI$6;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/PhotoUI;->setFaceResult(Lcom/arcsoft/camera/engine/def/MFaceResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;

.field final synthetic val$faceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/engine/def/MFaceResult;)V
    .locals 0

    .line 924
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    iput-object p2, p0, Lcom/arcsoft/camera/PhotoUI$6;->val$faceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 927
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/app/AppController;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->isPageOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 930
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->val$faceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    iget v0, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-eqz v0, :cond_2

    .line 931
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1700(Lcom/arcsoft/camera/PhotoUI;)V

    .line 932
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 933
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object v0

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$6;->val$faceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/ui/FaceView;->setFaces(Lcom/arcsoft/camera/engine/def/MFaceResult;I)V

    .line 935
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/FaceView;->setVisibility(I)V

    goto :goto_0

    .line 937
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 938
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/arcsoft/camera/ui/FaceView;->setFaces(Lcom/arcsoft/camera/engine/def/MFaceResult;I)V

    .line 939
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/FaceView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/FaceView;->setVisibility(I)V

    .line 941
    :cond_3
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$6;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$1900(Lcom/arcsoft/camera/PhotoUI;)V

    :goto_0
    return-void
.end method
