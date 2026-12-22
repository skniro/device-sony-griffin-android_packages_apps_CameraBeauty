.class public Lcom/arcsoft/camera/app/LocationManager;
.super Ljava/lang/Object;
.source "LocationManager.java"


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mIsRecordLocation:Z

.field mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "LocationManager"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/LocationManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    sget-object v0, Lcom/arcsoft/camera/app/LocationManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Using legacy location provider."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 18
    new-instance v0, Lcom/arcsoft/camera/app/LegacyLocationProvider;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/app/LegacyLocationProvider;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    return-void
.end method


# virtual methods
.method public disconnect()V
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/LocationProvider;->disconnect()V

    return-void
.end method

.method public getCurrentLocation()Landroid/location/Location;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/LocationProvider;->getCurrentLocation()Landroid/location/Location;

    move-result-object p0

    return-object p0
.end method

.method public recordLocation(Z)V
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LocationManager;->mIsRecordLocation:Z

    .line 24
    iget-object p0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/LocationProvider;->recordLocation(Z)V

    return-void
.end method

.method public release()V
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/LocationProvider;->release()V

    return-void
.end method

.method public setIndicatorStateCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/app/LocationManager;->mLocationProvider:Lcom/arcsoft/camera/app/LocationProvider;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/app/LocationProvider;->setIndicatorStateCallback(Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;)V

    return-void
.end method
