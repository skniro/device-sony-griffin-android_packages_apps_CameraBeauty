.class Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;
.super Landroid/content/BroadcastReceiver;
.source "VideoModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyBroadcastReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 354
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/module/VideoModule;Lcom/arcsoft/camera/module/VideoModule$1;)V
    .locals 0

    .line 354
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;-><init>(Lcom/arcsoft/camera/module/VideoModule;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 357
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.action.MEDIA_SCANNER_STARTED"

    .line 358
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 359
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p1, p1, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p2, 0x7f100244

    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x1

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    const-string p2, "android.intent.action.MEDIA_EJECT"

    .line 360
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 361
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->doStopVideoRecording()V

    .line 362
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$MyBroadcastReceiver;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->exitVideoMode()V

    :cond_1
    :goto_0
    return-void
.end method
