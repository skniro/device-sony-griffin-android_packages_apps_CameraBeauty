.class Lcom/arcsoft/camera/module/PhotoModule$ResizeBundle;
.super Ljava/lang/Object;
.source "PhotoModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ResizeBundle"
.end annotation


# instance fields
.field exifInterface:Lcom/arcsoft/camera/exif/ExifInterface;

.field fTargetAspectRatio:F

.field jpgData:[B


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1338
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
