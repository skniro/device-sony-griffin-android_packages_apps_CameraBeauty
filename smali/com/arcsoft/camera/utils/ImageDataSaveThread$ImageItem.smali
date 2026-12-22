.class public Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;
.super Ljava/lang/Object;
.source "ImageDataSaveThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/ImageDataSaveThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ImageItem"
.end annotation


# instance fields
.field public mData:[B

.field public mIndex:I

.field public mTimestamp:J

.field final synthetic this$0:Lcom/arcsoft/camera/utils/ImageDataSaveThread;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/utils/ImageDataSaveThread;[BIJ)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->this$0:Lcom/arcsoft/camera/utils/ImageDataSaveThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p2, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mData:[B

    .line 97
    iput-wide p4, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mTimestamp:J

    .line 98
    iput p3, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mIndex:I

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/utils/ImageDataSaveThread;[BJ)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->this$0:Lcom/arcsoft/camera/utils/ImageDataSaveThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p2, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mData:[B

    .line 92
    iput-wide p3, p0, Lcom/arcsoft/camera/utils/ImageDataSaveThread$ImageItem;->mTimestamp:J

    return-void
.end method
