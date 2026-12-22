.class public Lcom/arcsoft/camera/app/LegacyLocationProvider;
.super Ljava/lang/Object;
.source "LegacyLocationProvider.java"

# interfaces
.implements Lcom/arcsoft/camera/app/LocationProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private callback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

.field private final mContext:Landroid/content/Context;

.field mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

.field private mLocMgr:Landroid/location/LocationManager;

.field private mRecordLoc:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "LegacyLocationProvider"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mRecordLoc:Z

    const/4 v1, 0x0

    .line 15
    iput-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    .line 16
    iput-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->callback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    .line 18
    new-instance v2, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    const-string v3, "network"

    invoke-direct {v2, p0, v3}, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;-><init>(Lcom/arcsoft/camera/app/LegacyLocationProvider;Ljava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    const-string v2, "gps"

    invoke-direct {v0, p0, v2}, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;-><init>(Lcom/arcsoft/camera/app/LegacyLocationProvider;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v0, v1, v2

    iput-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    .line 21
    iput-object p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 10
    sget-object v0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/app/LegacyLocationProvider;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;
    .locals 0

    .line 10
    iget-object p0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->callback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-object p0
.end method

.method private startLocationUpdates()V
    .locals 7

    .line 59
    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mContext:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    .line 66
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    const-string v2, "network"

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    const/4 v6, 0x0

    aget-object v6, v0, v6

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 70
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 68
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 73
    :goto_0
    :try_start_1
    iget-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-wide/16 v3, 0x3e8

    const/4 v5, 0x0

    iget-object p0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    const/4 v0, 0x1

    aget-object v6, p0, v0

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 77
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_1

    :catch_3
    move-exception p0

    .line 75
    invoke-virtual {p0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 80
    :goto_1
    sget-object p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "startReceivingLocationUpdates"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method private stopLocationUpdates()V
    .locals 4

    .line 84
    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 87
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 89
    :try_start_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mLocMgr:Landroid/location/LocationManager;

    aget-object v1, v1, v0

    invoke-virtual {v2, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 91
    sget-object v2, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v3, "fail to remove location listners, ignore"

    invoke-static {v2, v3, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 94
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "stopReceivingLocationUpdates"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public disconnect()V
    .locals 2

    .line 54
    sget-object v0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "disconnect"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->recordLocation(Z)V

    return-void
.end method

.method public getCurrentLocation()Landroid/location/Location;
    .locals 4

    .line 26
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mRecordLoc:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v0, 0x0

    .line 29
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 30
    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->current()Landroid/location/Location;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 35
    :cond_2
    sget-object p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "No location received yet."

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-object v1
.end method

.method public recordLocation(Z)V
    .locals 1

    .line 42
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mRecordLoc:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 44
    :cond_0
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mRecordLoc:Z

    if-eqz p1, :cond_1

    .line 46
    invoke-direct {p0}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->startLocationUpdates()V

    goto :goto_0

    .line 48
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->stopLocationUpdates()V

    :goto_0
    return-void
.end method

.method public release()V
    .locals 1

    const/4 v0, 0x0

    .line 158
    iput-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->callback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    .line 159
    iput-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->mListeners:[Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;

    return-void
.end method

.method public setIndicatorStateCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider;->callback:Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    return-void
.end method
