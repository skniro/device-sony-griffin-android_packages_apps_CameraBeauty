.class Lcom/arcsoft/camera/CameraActivity$4;
.super Landroid/app/KeyguardManager$KeyguardDismissCallback;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/CameraActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/CameraActivity;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$4;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissCancelled()V
    .locals 0

    .line 244
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissCancelled()V

    return-void
.end method

.method public onDismissError()V
    .locals 0

    .line 232
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissError()V

    return-void
.end method

.method public onDismissSucceeded()V
    .locals 2

    .line 237
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissSucceeded()V

    .line 238
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$4;->this$0:Lcom/arcsoft/camera/CameraActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arcsoft/camera/CameraActivity;->access$202(Lcom/arcsoft/camera/CameraActivity;Z)Z

    .line 239
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$4;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/CameraActivity;->access$300(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/app/AppControllerImpl;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/AppControllerImpl;->onResume()V

    return-void
.end method
