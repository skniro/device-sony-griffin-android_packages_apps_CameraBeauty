.class Lcom/arcsoft/camera/module/VideoModule$MainHandler;
.super Landroid/os/Handler;
.source "VideoModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 2081
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/module/VideoModule;Lcom/arcsoft/camera/module/VideoModule$1;)V
    .locals 0

    .line 2081
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule$MainHandler;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 2084
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    .line 2105
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unhandled message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 2102
    :pswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mSwitchingCamera:Z

    goto :goto_0

    .line 2099
    :pswitch_1
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/VideoModule;->access$100(Lcom/arcsoft/camera/module/VideoModule;)V

    goto :goto_0

    .line 2089
    :pswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iput-boolean v1, p0, Lcom/arcsoft/camera/module/VideoModule;->mPostDelayShuttonClick:Z

    goto :goto_0

    .line 2086
    :pswitch_3
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/AppController;->setCameraShutterEnabled(Z)V

    goto :goto_0

    .line 2092
    :pswitch_4
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/VideoModule;->access$700(Lcom/arcsoft/camera/module/VideoModule;)V

    goto :goto_0

    .line 2095
    :pswitch_5
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MainHandler;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/VideoModule;->access$900(Lcom/arcsoft/camera/module/VideoModule;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
