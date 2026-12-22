.class Lcom/arcsoft/camera/app/AppControllerImpl$5;
.super Ljava/lang/Object;
.source "AppControllerImpl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 858
    iput-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$5;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 862
    iget-object p1, p0, Lcom/arcsoft/camera/app/AppControllerImpl$5;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p1}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$200(Lcom/arcsoft/camera/app/AppControllerImpl;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 863
    iget-object p0, p0, Lcom/arcsoft/camera/app/AppControllerImpl$5;->this$0:Lcom/arcsoft/camera/app/AppControllerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->access$300(Lcom/arcsoft/camera/app/AppControllerImpl;)Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI;->onPageChanged(Z)V

    :cond_0
    return-void
.end method
