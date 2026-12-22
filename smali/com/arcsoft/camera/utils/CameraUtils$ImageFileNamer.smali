.class Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;
.super Ljava/lang/Object;
.source "CameraUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/CameraUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ImageFileNamer"
.end annotation


# instance fields
.field private mDateLast:J

.field private final mFormat:Ljava/text/SimpleDateFormat;

.field private mSecCount:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 856
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 857
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-direct {v0, p1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;->mFormat:Ljava/text/SimpleDateFormat;

    return-void
.end method


# virtual methods
.method public generateName(J)Ljava/lang/String;
    .locals 1

    .line 872
    iget-object p0, p0, Lcom/arcsoft/camera/utils/CameraUtils$ImageFileNamer;->mFormat:Ljava/text/SimpleDateFormat;

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
