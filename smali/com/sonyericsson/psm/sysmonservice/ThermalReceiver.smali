.class public Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;
.super Landroid/content/BroadcastReceiver;
.source "ThermalReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;,
        Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;
    }
.end annotation


# static fields
.field private static final ACTION_CAMERA_COOLED_DOWN_NORMAL:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_COOLED_DOWN_NORMAL"

.field private static final ACTION_CAMERA_HEATED_CLOSE_TO_SHUTDOWN:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_HEATED_CLOSE_TO_SHUTDOWN"

.field private static final ACTION_CAMERA_HEATED_OVER_CRITICAL:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

.field private static final ACTION_CAMERA_HEATED_OVER_LOW_TEMP_BURN:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_LOW_TEMP_BURN"

.field public static final ACTION_CAMERA_HEATED_OVER_WARNING_EXTRA_FUNC:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_WARNING_EXTRA_FUNC"

.field private static final ACTION_CAMERA_LOW_TEMP_BURN_TIMER_RESET:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_RESET"

.field private static final ACTION_CAMERA_LOW_TEMP_BURN_TIMER_SET:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_SET"

.field public static final CAMERA_CRITICAL:I = 0x25c

.field public static final CAMERA_HEATED_CLOSE_TO_SHUTDOWN:I = 0x26c

.field public static final CAMERA_LOW_TEMP_BURN:I = 0x262

.field public static final CAMERA_NORMAL:I = 0x258

.field public static final CAMERA_WARNING:I = 0x25b

.field public static final CAMERA_WARNING_EXTRA:I = 0x259

.field private static final EXPLICIT_INTENT_SYSMON_SERVICE_CLASS_NAME:Ljava/lang/String; = "com.sonyericsson.psm.sysmonservice.SysmonService"

.field private static final EXPLICIT_INTENT_SYSMON_SERVICE_PACKAGE_NAME:Ljava/lang/String; = "com.sonyericsson.psm.sysmonservice"

.field private static final INVALID_LOW_TEMP_BURN_TIMEOUT_DURATION:I = -0x1

.field private static final KEY_LOW_TEMP_BURN_TIMER_DURATION_SEC:Ljava/lang/String; = "com.sonyericsson.psm.extra.TIMEOUT_SEC"

.field private static final LOW_TEMP_BURN_TIMER_LIMIT_MILLIS:I = 0x1b7740

.field private static final SYSMON_SERVICE:Ljava/lang/String; = "com.sonyericsson.psm.sysmonservice.ISysmonService"

.field private static final TAG:Ljava/lang/String; = "ThermalReceiver"

.field private static final VARIABLE_LOW_TEMP_BURN_TIMEOUT_DURATION_NOT_SUPPORTED:I


# instance fields
.field private mContext:Landroid/content/Context;

.field private mISysmonService:Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

.field private mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

.field private mIsSysmonService:Z

.field private final mLowTempBurnTimerFixedDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

.field private final mLowTempBurnTimerVariableDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

.field private final mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V
    .locals 0

    .line 100
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 101
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    .line 102
    iput-object p2, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    .line 103
    new-instance p1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;

    invoke-direct {p1, p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$ServiceConnectionSysmon;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)V

    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mServiceConnection:Landroid/content/ServiceConnection;

    .line 104
    new-instance p1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$1;)V

    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerFixedDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    .line 105
    new-instance p1, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    invoke-direct {p1, p0, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;-><init>(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$1;)V

    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerVariableDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    return-void
.end method

.method static synthetic access$100(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mISysmonService:Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    return-object p0
.end method

.method static synthetic access$102(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;Lcom/sonyericsson/psm/sysmonservice/ISysmonService;)Lcom/sonyericsson/psm/sysmonservice/ISysmonService;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mISysmonService:Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;ILjava/lang/String;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->checkStartupStatus(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;II)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->checkLowTempBurnTimeoutTimerDuration(II)V

    return-void
.end method

.method static synthetic access$500(Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-object p0
.end method

.method private bindThermalService()V
    .locals 4

    .line 168
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 170
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.sonyericsson.psm.sysmonservice"

    const-string v2, "com.sonyericsson.psm.sysmonservice.SysmonService"

    .line 171
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 172
    iget-object v1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIsSysmonService:Z

    goto :goto_0

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sonyericsson.psm.sysmonservice.ISysmonService"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIsSysmonService:Z

    .line 179
    :goto_0
    iget-boolean v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIsSysmonService:Z

    if-eqz v0, :cond_1

    .line 181
    invoke-direct {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->registerThermalReceiver()V

    goto :goto_1

    .line 185
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    :goto_1
    return-void
.end method

.method private checkLowTempBurnTimeoutTimerDuration(II)V
    .locals 0

    if-nez p2, :cond_0

    const/16 p2, 0x262

    if-ne p1, p2, :cond_1

    .line 252
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerFixedDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    const-wide/32 p1, 0x1b7740

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->requestTimeMillis(J)V

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-eq p2, p1, :cond_1

    .line 256
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerVariableDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long p1, p2

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->requestTimeMillis(J)V

    :cond_1
    :goto_0
    return-void
.end method

.method private checkStartupStatus(ILjava/lang/String;)V
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIndicatorCallback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    if-eqz p0, :cond_0

    .line 162
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onThermalChanged(I)V

    :cond_0
    return-void
.end method

.method private registerThermalReceiver()V
    .locals 3

    .line 201
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_COOLED_DOWN_NORMAL"

    .line 202
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_CLOSE_TO_SHUTDOWN"

    .line 203
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

    .line 204
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_LOW_TEMP_BURN"

    .line 205
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_RESET"

    .line 206
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_SET"

    .line 207
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_WARNING_EXTRA_FUNC"

    .line 208
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 210
    iget-object v1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method

.method private unbindThermalService()V
    .locals 2

    .line 191
    iget-boolean v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIsSysmonService:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 193
    iput-boolean v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mIsSysmonService:Z

    .line 194
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 195
    invoke-direct {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->unregisterThermalReceiver()V

    :cond_0
    return-void
.end method

.method private unregisterThermalReceiver()V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method


# virtual methods
.method public getThermalStatus()V
    .locals 2

    .line 122
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mISysmonService:Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    invoke-interface {v0}, Lcom/sonyericsson/psm/sysmonservice/ISysmonService;->getThermalLevelForCamera()I

    move-result v0

    const-string v1, "sysmon"

    invoke-direct {p0, v0, v1}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->checkStartupStatus(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 126
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 115
    invoke-direct {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->unbindThermalService()V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 136
    :try_start_0
    iget-object p1, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mISysmonService:Lcom/sonyericsson/psm/sysmonservice/ISysmonService;

    invoke-interface {p1}, Lcom/sonyericsson/psm/sysmonservice/ISysmonService;->getThermalLevelForCamera()I

    move-result p1

    const-string v0, "sysmon"

    .line 137
    invoke-direct {p0, p1, v0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->checkStartupStatus(ILjava/lang/String;)V

    .line 139
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_SET"

    .line 140
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p2, "com.sonyericsson.psm.extra.TIMEOUT_SEC"

    const/4 v0, -0x1

    .line 143
    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v0, :cond_1

    .line 145
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerVariableDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->requestTimeMillis(J)V

    goto :goto_0

    :cond_0
    const-string p2, "com.sonyericsson.psm.action.CAMERA_LOW_TEMP_BURN_TIMER_RESET"

    .line 148
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 149
    iget-object p0, p0, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->mLowTempBurnTimerVariableDuration:Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;

    invoke-virtual {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver$LowTempBurnTimeoutTimer;->cancel()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 154
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 110
    invoke-direct {p0}, Lcom/sonyericsson/psm/sysmonservice/ThermalReceiver;->bindThermalService()V

    return-void
.end method
