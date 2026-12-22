.class Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;
.super Ljava/lang/Object;
.source "ExifParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/exif/ExifParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IfdEvent"
.end annotation


# instance fields
.field mIfd:I

.field mRequested:Z


# direct methods
.method constructor <init>(IZ)V
    .locals 0

    .line 650
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 651
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;->mIfd:I

    .line 652
    iput-boolean p2, p0, Lcom/arcsoft/camera/exif/ExifParser$IfdEvent;->mRequested:Z

    return-void
.end method
