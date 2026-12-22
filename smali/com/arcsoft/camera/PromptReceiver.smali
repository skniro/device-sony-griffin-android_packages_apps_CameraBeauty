.class public Lcom/arcsoft/camera/PromptReceiver;
.super Landroid/content/BroadcastReceiver;
.source "PromptReceiver.java"


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

.field private status:I


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V
    .locals 2

    .line 19
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 14
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "PromptReceiver"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/PromptReceiver;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/16 v0, 0x258

    .line 16
    iput v0, p0, Lcom/arcsoft/camera/PromptReceiver;->status:I

    .line 20
    iput-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 25
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.sonyericsson.psm.action.CAMERA_HEATED_CLOSE_TO_SHUTDOWN"

    .line 27
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 28
    iget-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "[arc_tag] CAMERA_HEATED_CLOSE_TO_SHUTDOWN"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 p1, 0x26c

    .line 29
    iput p1, p0, Lcom/arcsoft/camera/PromptReceiver;->status:I

    goto :goto_0

    :cond_0
    const-string p2, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

    .line 30
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 31
    iget-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "[arc_tag] CAMERA_HEATED_OVER_CRITICAL"

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 p1, 0x25c

    .line 32
    iput p1, p0, Lcom/arcsoft/camera/PromptReceiver;->status:I

    .line 35
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    if-eqz p1, :cond_2

    .line 37
    iget-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[arc_tag] onThermalChanged, status = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/arcsoft/camera/PromptReceiver;->status:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 38
    iget-object p1, p0, Lcom/arcsoft/camera/PromptReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    iget p0, p0, Lcom/arcsoft/camera/PromptReceiver;->status:I

    invoke-interface {p1, p0}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onThermalChanged(I)V

    :cond_2
    return-void
.end method
