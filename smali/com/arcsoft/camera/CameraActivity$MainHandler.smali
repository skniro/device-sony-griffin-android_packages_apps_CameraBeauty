.class Lcom/arcsoft/camera/CameraActivity$MainHandler;
.super Landroid/os/Handler;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final mActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/arcsoft/camera/CameraActivity;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/arcsoft/camera/CameraActivity;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/CameraActivity;Landroid/os/Looper;)V
    .locals 0

    .line 846
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    .line 847
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 848
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->mActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 853
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->mActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    if-nez v0, :cond_0

    return-void

    .line 857
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    goto :goto_1

    .line 874
    :cond_1
    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$400(Lcom/arcsoft/camera/CameraActivity;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 875
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/CameraActivity;->access$602(Lcom/arcsoft/camera/CameraActivity;Z)Z

    .line 876
    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    goto :goto_1

    .line 863
    :cond_2
    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$400(Lcom/arcsoft/camera/CameraActivity;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 864
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    const v0, 0x7f10003e

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/CameraActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 865
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$500(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object v0

    if-nez v0, :cond_3

    .line 866
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/OnScreenHint;->makeText(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/CameraActivity;->access$502(Lcom/arcsoft/camera/CameraActivity;Lcom/arcsoft/camera/OnScreenHint;)Lcom/arcsoft/camera/OnScreenHint;

    goto :goto_0

    .line 868
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$500(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/OnScreenHint;->setText(Ljava/lang/CharSequence;)V

    .line 870
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$MainHandler;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/CameraActivity;->access$500(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/OnScreenHint;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/OnScreenHint;->show()V

    goto :goto_1

    .line 859
    :cond_4
    invoke-static {v0}, Lcom/arcsoft/camera/CameraActivity;->access$400(Lcom/arcsoft/camera/CameraActivity;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 860
    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 p1, 0x80

    invoke-virtual {p0, p1}, Landroid/view/Window;->clearFlags(I)V

    :cond_5
    :goto_1
    return-void
.end method
