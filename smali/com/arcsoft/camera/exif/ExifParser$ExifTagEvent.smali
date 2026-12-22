.class Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;
.super Ljava/lang/Object;
.source "ExifParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/exif/ExifParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExifTagEvent"
.end annotation


# instance fields
.field mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

.field mRequested:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/exif/ExifTag;Z)V
    .locals 0

    .line 660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 661
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;->mExifTag:Lcom/arcsoft/camera/exif/ExifTag;

    .line 662
    iput-boolean p2, p0, Lcom/arcsoft/camera/exif/ExifParser$ExifTagEvent;->mRequested:Z

    return-void
.end method
