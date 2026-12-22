.class Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;
.super Ljava/util/TimerTask;
.source "ThermalReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LowTempBurnTimerTask"
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field final synthetic this$1:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;


# direct methods
.method private constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;)V
    .locals 1

    .line 314
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->this$1:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 315
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$1;)V
    .locals 0

    .line 314
    invoke-direct {p0, p1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 319
    invoke-virtual {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->cancel()Z

    .line 320
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask$1;

    invoke-direct {v1, p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask$1;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer$LowTempBurnTimerTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
