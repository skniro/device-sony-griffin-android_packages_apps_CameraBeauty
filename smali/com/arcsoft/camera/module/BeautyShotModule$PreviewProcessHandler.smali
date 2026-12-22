.class Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;
.super Landroid/os/Handler;
.source "BeautyShotModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PreviewProcessHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/os/Looper;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    .line 114
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPaused:Z

    if-eqz v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    .line 122
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$PreviewProcessHandler;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/media/Image;

    invoke-static {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$100(Lcom/arcsoft/camera/module/BeautyShotModule;Landroid/media/Image;)V

    :cond_1
    return-void
.end method
