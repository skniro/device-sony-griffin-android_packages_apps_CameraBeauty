.class Lcom/arcsoft/camera/app/CameraAppUI$13;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->closeTouchCaptureListView(Z)V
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

    .line 1352
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$13;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 1368
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$13;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->access$2000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->unint()V

    .line 1369
    iget-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$13;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p1}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1500(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$13;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$2000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/SettingListViewLayout;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1370
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$13;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1600(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/module/PageStateChangeListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera/module/PageStateChangeListener;->onPageClosed()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
