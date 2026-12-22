.class Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;
.super Ljava/lang/Object;
.source "ExifModifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/exif/ExifModifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ExifTagOffSet"
.end annotation


# instance fields
.field final mOffset:I

.field final mTag:Lcom/arcsoft/camera/exif/ExifTag;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/exif/ExifTag;I)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput p2, p0, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;->mOffset:I

    .line 57
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifModifier$ExifTagOffSet;->mTag:Lcom/arcsoft/camera/exif/ExifTag;

    return-void
.end method
