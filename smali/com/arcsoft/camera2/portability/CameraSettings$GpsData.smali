.class public Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;
.super Ljava/lang/Object;
.source "CameraSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/CameraSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GpsData"
.end annotation


# instance fields
.field public final dummyAltitude:D

.field public final dummyLatitude:D

.field public final dummyLongitude:D

.field public final methodProcessing:Ljava/lang/String;

.field public final stampTime:J


# direct methods
.method public constructor <init>(DDDJLjava/lang/String;)V
    .locals 6

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p9, :cond_1

    const-wide/16 v0, 0x0

    sub-double v2, p1, v0

    .line 142
    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3e112e0be826d695L    # 1.0E-9

    cmpl-double v2, v2, v4

    if-gtz v2, :cond_0

    sub-double v2, p3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    cmpl-double v2, v2, v4

    if-gtz v2, :cond_0

    sub-double v0, p5, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double v0, v0, v4

    if-lez v0, :cond_1

    .line 143
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera2/portability/CameraSettings;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "GpsData\'s nonzero data will be ignored due to null processingMethod"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 145
    :cond_1
    iput-wide p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLatitude:D

    .line 146
    iput-wide p3, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLongitude:D

    .line 147
    iput-wide p5, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyAltitude:D

    .line 148
    iput-wide p7, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->stampTime:J

    .line 149
    iput-object p9, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;)V
    .locals 2

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iget-wide v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLatitude:D

    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLatitude:D

    .line 155
    iget-wide v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLongitude:D

    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyLongitude:D

    .line 156
    iget-wide v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyAltitude:D

    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->dummyAltitude:D

    .line 157
    iget-wide v0, p1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->stampTime:J

    iput-wide v0, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->stampTime:J

    .line 158
    iget-object p1, p1, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    iput-object p1, p0, Lcom/arcsoft/camera2/portability/CameraSettings$GpsData;->methodProcessing:Ljava/lang/String;

    return-void
.end method
