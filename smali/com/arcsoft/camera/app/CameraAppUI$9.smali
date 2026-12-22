.class Lcom/arcsoft/camera/app/CameraAppUI$9;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->enableGaussBlurView(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 1083
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$9;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1086
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$9;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1300(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1087
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$9;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1300(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1088
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$9;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1300(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/ImageView;->bringToFront()V

    :cond_0
    return-void
.end method
