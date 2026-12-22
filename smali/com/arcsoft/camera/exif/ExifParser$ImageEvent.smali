.class Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;
.super Ljava/lang/Object;
.source "ExifParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/exif/ExifParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageEvent"
.end annotation


# instance fields
.field mStripIndex:I

.field mType:I


# direct methods
.method constructor <init>(I)V
    .locals 1

    .line 544
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 545
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mStripIndex:I

    .line 546
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mType:I

    return-void
.end method

.method constructor <init>(II)V
    .locals 0

    .line 539
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 540
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mType:I

    .line 541
    iput p2, p0, Lcom/arcsoft/camera/exif/ExifParser$ImageEvent;->mStripIndex:I

    return-void
.end method
