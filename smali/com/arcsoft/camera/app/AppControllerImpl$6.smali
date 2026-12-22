.class Lcom/arcsoft/camera/app/AppControllerImpl$6;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/AppControllerImpl;->showAppModeDialog()V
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

    .line 840
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 843
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->getActivity()Landroid/app/Activity;

    move-result-object p2

    check-cast p2, Lcom/arcsoft/camera/CameraActivity;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/arcsoft/camera/CameraActivity;->changeAppMode(Z)V

    .line 844
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->getIsLittleModeOn()Z

    move-result v1

    invoke-static {p2, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$602(Lcom/arcsoft/camera/app/AppControllerImpl;Z)Z

    .line 845
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 846
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$900(Lcom/arcsoft/camera/app/AppControllerImpl;)I

    move-result p1

    .line 847
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$600(Lcom/arcsoft/camera/app/AppControllerImpl;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 848
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->getModeAfterChange()I

    move-result p1

    .line 850
    :cond_0
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$600(Lcom/arcsoft/camera/app/AppControllerImpl;)Z

    move-result p2

    invoke-static {p2}, Lcom/arcsoft/camera/ArcGlobalDef;->setCameraIsLittleMode(Z)V

    .line 851
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p2}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$900(Lcom/arcsoft/camera/app/AppControllerImpl;)I

    move-result p2

    iget-object v1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$100(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/CameraActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/CameraActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0014

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    if-ne p2, v1, :cond_1

    .line 852
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    const/4 v1, -0x1

    invoke-static {p2, v1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$902(Lcom/arcsoft/camera/app/AppControllerImpl;I)I

    .line 854
    :cond_1
    iget-object p2, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-virtual {p2, p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->onModeSelected(I)V

    .line 855
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$700(Lcom/arcsoft/camera/app/AppControllerImpl;Z)V

    .line 856
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$6;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$300(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->onPageChanged(Z)V

    return-void
.end method
