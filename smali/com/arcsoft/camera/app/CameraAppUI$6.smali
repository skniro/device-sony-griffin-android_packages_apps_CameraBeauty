.class Lcom/arcsoft/camera/app/CameraAppUI$6;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->setGalleryButtonEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;Z)V
    .locals 0

    .line 885
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$6;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    iput-boolean p2, p0, Lcom/arcsoft/camera/app/CameraAppUI$6;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 888
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$6;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    iget-boolean p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$6;->val$enabled:Z

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/BottomBar;->setGalleryButtonEnabled(Z)V

    return-void
.end method
