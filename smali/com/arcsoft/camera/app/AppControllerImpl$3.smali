.class Lcom/arcsoft/camera/app/AppControllerImpl$3;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/AppControllerImpl;->showResetDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/AppControllerImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/AppControllerImpl;)V
    .locals 0

    .line 796
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 800
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$202(Lcom/arcsoft/camera/app/AppControllerImpl;Z)Z

    .line 801
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$400(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/module/CameraModule;

    move-result-object p2

    invoke-virtual {p2}, Lcom/arcsoft/camera/module/CameraModule;->removeSettingListener()V

    .line 802
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$500(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/arcsoft/camera/settings/SettingsManager;->removeAll()V

    .line 803
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->getIsLittleModeOn()Z

    move-result v1

    invoke-static {p2, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$602(Lcom/arcsoft/camera/app/AppControllerImpl;Z)Z

    .line 804
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$600(Lcom/arcsoft/camera/app/AppControllerImpl;)Z

    move-result p2

    invoke-static {p2}, Lcom/arcsoft/camera/ArcGlobalDef;->setCameraIsLittleMode(Z)V

    .line 805
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$700(Lcom/arcsoft/camera/app/AppControllerImpl;Z)V

    .line 806
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$802(Lcom/arcsoft/camera/app/AppControllerImpl;F)F

    .line 807
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 808
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModeIndexAfterReset()I

    move-result p1

    .line 809
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$900(Lcom/arcsoft/camera/app/AppControllerImpl;)I

    move-result p2

    if-eq p1, p2, :cond_0

    .line 810
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onModeSelected(I)V

    goto :goto_0

    .line 812
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$400(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/module/CameraModule;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/CameraModule;->resetConfirm()V

    .line 814
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$3;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$300(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->onPageChanged(Z)V

    return-void
.end method
