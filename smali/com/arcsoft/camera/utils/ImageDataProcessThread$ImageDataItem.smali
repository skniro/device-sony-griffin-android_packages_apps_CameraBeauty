.class public Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;
.super Ljava/lang/Object;
.source "ImageDataProcessThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/ImageDataProcessThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ImageDataItem"
.end annotation


# instance fields
.field mData:[B

.field mIndex:I

.field final synthetic this$0:Lcom/arcsoft/camera/utils/ImageDataProcessThread;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/utils/ImageDataProcessThread;[BI)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;->this$0:Lcom/arcsoft/camera/utils/ImageDataProcessThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    iput-object p2, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;->mData:[B

    .line 77
    iput p3, p0, Lcom/arcsoft/camera/utils/ImageDataProcessThread$ImageDataItem;->mIndex:I

    return-void
.end method
