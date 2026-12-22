.class Lcom/arcsoft/camera/module/PhotoModule$MainHandler;
.super Landroid/os/Handler;
.source "PhotoModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MainHandler"
.end annotation


# instance fields
.field private final mModule:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/arcsoft/camera/module/PhotoModule;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 1

    .line 779
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 780
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$MainHandler;->mModule:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 761
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$MainHandler;->mModule:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/module/PhotoModule;

    if-eqz p0, :cond_2

    .line 763
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 765
    invoke-static {p0, p1}, Lcom/arcsoft/camera/module/PhotoModule;->access$2500(Lcom/arcsoft/camera/module/PhotoModule;I)V

    goto :goto_0

    .line 769
    :cond_1
    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2600(Lcom/arcsoft/camera/module/PhotoModule;)V

    :cond_2
    :goto_0
    return-void
.end method
