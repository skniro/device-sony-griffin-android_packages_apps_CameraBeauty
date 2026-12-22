.class Lcom/arcsoft/camera/CameraActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CameraActivity;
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

    .line 119
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$2;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 123
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 124
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity$2;->this$0:Lcom/arcsoft/camera/CameraActivity;

    const/4 v0, 0x0

    const-string v1, "level"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lcom/arcsoft/camera/CameraActivity;->access$002(Lcom/arcsoft/camera/CameraActivity;I)I

    .line 125
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity$2;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p1}, Lcom/arcsoft/camera/CameraActivity;->access$100(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 126
    iget-object p1, p0, Lcom/arcsoft/camera/CameraActivity$2;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p1}, Lcom/arcsoft/camera/CameraActivity;->access$100(Lcom/arcsoft/camera/CameraActivity;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object p1

    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$2;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/CameraActivity;->access$000(Lcom/arcsoft/camera/CameraActivity;)I

    move-result p0

    invoke-interface {p1, p0}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onBatteryChanged(I)V

    :cond_0
    return-void
.end method
