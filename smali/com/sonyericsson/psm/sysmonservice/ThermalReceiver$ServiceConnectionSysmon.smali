.class Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;
.super Ljava/lang/Object;
.source "ThermalReceiver.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ServiceConnectionSysmon"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;


# direct methods
.method constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    .line 223
    iget-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p2}, Lcom/sonyericsson/psm/sysmonservice/ISysmonService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$102(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ISysmonService;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    .line 225
    iget-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$100(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 229
    :try_start_0
    iget-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$100(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonyericsson/psm/sysmonservice/ISysmonService;->getThermalLevelForCamera()I

    move-result p1

    .line 230
    iget-object p2, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    const-string v0, "sysmon"

    invoke-static {p2, p1, v0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$200(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;ILjava/lang/String;)V

    .line 232
    iget-object p2, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$100(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    move-result-object p2

    invoke-interface {p2}, Lcom/sonyericsson/psm/sysmonservice/ISysmonService;->getCameraLowTempBurnTimeoutSec()I

    move-result p2

    .line 233
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$300(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 237
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    .line 245
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$102(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ISysmonService;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    return-void
.end method
