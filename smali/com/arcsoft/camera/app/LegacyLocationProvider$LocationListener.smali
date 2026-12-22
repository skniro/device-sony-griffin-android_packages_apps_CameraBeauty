.class Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;
.super Ljava/lang/Object;
.source "LegacyLocationProvider.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/LegacyLocationProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocationListener"
.end annotation


# instance fields
.field mLocationLast:Landroid/location/Location;

.field mProvider:Ljava/lang/String;

.field mValid:Z

.field final synthetic this$0:Lcom/arcsoft/camera/app/LegacyLocationProvider;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/app/LegacyLocationProvider;Ljava/lang/String;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->this$0:Lcom/arcsoft/camera/app/LegacyLocationProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 99
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    .line 103
    iput-object p2, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mProvider:Ljava/lang/String;

    .line 104
    new-instance p1, Landroid/location/Location;

    iget-object p2, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mProvider:Ljava/lang/String;

    invoke-direct {p1, p2}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mLocationLast:Landroid/location/Location;

    return-void
.end method


# virtual methods
.method public current()Landroid/location/Location;
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mLocationLast:Landroid/location/Location;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 6

    .line 118
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v4, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v0, v0, v4

    if-gez v0, :cond_0

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpg-double v0, v0, v4

    if-gez v0, :cond_0

    return-void

    .line 121
    :cond_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    if-nez v0, :cond_1

    .line 122
    invoke-static {}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "Got first location."

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 125
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mLocationLast:Landroid/location/Location;

    invoke-virtual {v0, p1}, Landroid/location/Location;->set(Landroid/location/Location;)V

    const/4 p1, 0x1

    .line 126
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->this$0:Lcom/arcsoft/camera/app/LegacyLocationProvider;

    invoke-static {v0}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->access$100(Lcom/arcsoft/camera/app/LegacyLocationProvider;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 128
    iget-object p0, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->this$0:Lcom/arcsoft/camera/app/LegacyLocationProvider;

    invoke-static {p0}, Lcom/arcsoft/camera/app/LegacyLocationProvider;->access$100(Lcom/arcsoft/camera/app/LegacyLocationProvider;)Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/CameraActivity$IndicatorStateCallback;->onGPSViewChanged(I)V

    :cond_2
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    .line 113
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p1, 0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 137
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/LegacyLocationProvider$LocationListener;->mValid:Z

    :goto_0
    return-void
.end method
