.class Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask$1;
.super Ljava/lang/Object;
.source "ThermalReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;


# direct methods
.method constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask$1;->this$2:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 323
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask$1;->this$2:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;

    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->this$1:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->this$0:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;

    invoke-static {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->access$500(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object p0

    const/16 v0, 0x262

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onThermalChanged(I)V

    return-void
.end method
