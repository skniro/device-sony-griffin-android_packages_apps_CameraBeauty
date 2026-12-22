.class public Lcom/arcsoft/camera/ui/GalleryThumbnail;
.super Landroid/widget/RelativeLayout;
.source "GalleryThumbnail.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;
    }
.end annotation


# static fields
.field private static final DECODE_IMAGE_TASK_STRING:Ljava/lang/String; = "DecodeImageTask"

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

.field private mBtnGalleryForeground:Landroid/widget/ImageView;

.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mContext:Landroid/content/Context;

.field private mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

.field private mImageHeight:I

.field private mImageWidth:I

.field private mbCapturing:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 27
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "GalleryThumbnail"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 30
    iput p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageWidth:I

    .line 31
    iput p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageHeight:I

    .line 33
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mbCapturing:Z

    const/4 p2, 0x0

    .line 35
    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    .line 36
    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    .line 37
    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mClickListener:Landroid/view/View$OnClickListener;

    .line 38
    iput-object p2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 46
    iput-object p1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    .line 47
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->initializeScaling()V

    .line 48
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->layout()V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/GalleryThumbnail;)Landroid/content/Context;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private initializeScaling()V
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    const v1, 0x7f070119

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageWidth:I

    .line 65
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    const v1, 0x7f070118

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageHeight:I

    return-void
.end method

.method private layout()V
    .locals 4

    .line 70
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    const/4 v1, 0x1

    .line 71
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 72
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    const v1, 0x7f08008e

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 74
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    const v1, 0x3e99999a    # 0.3f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 75
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 76
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    const v1, 0x8000001

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 77
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    const v2, 0x7f100062

    invoke-virtual {v1, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    const v1, 0x7f070113

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v0

    .line 80
    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    const v2, 0x7f070112

    invoke-static {v1, v2}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v1

    .line 81
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0xd

    .line 82
    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 83
    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v2}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    new-instance v1, Lcom/arcsoft/camera/ui/ImageViewEx;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/ImageViewEx;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    .line 87
    sget-object v2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/ImageViewEx;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 89
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v2, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageWidth:I

    iget v3, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mImageHeight:I

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 90
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 91
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public enableButton(Z)V
    .locals 0

    .line 174
    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void
.end method

.method public onCapturing(Z)V
    .locals 0

    .line 159
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mbCapturing:Z

    .line 160
    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGalleryForeground:Landroid/widget/ImageView;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 165
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mbCapturing:Z

    if-eqz v0, :cond_0

    return-void

    .line 168
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x8000001

    if-ne v0, v1, :cond_1

    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mClickListener:Landroid/view/View$OnClickListener;

    if-eqz p0, :cond_1

    .line 169
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public refreshGallery(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 109
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->updateGalleryThumbnail(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public refreshGallery(Landroid/os/Handler;JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V
    .locals 8

    .line 95
    sget-object v0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "refreshGallery<----"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-nez v1, :cond_0

    .line 97
    new-instance v1, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    invoke-direct {v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    .line 98
    invoke-virtual {v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->start()V

    .line 101
    :cond_0
    new-instance v1, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;

    move-object v2, v1

    move-object v3, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/ui/GalleryThumbnail$DecodeImageTask2;-><init>(Lcom/arcsoft/camera/ui/GalleryThumbnail;Landroid/os/Handler;JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V

    .line 102
    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    .line 103
    invoke-virtual {p0, v1, p1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->addTask(Lcom/arcsoft/camera/systemmgr/MyRunable;Z)Z

    :cond_1
    const-string p0, "refreshGallery---->"

    .line 105
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public releaseThread()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/systemmgr/TaskQueueThread;->stop(Z)V

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mDecodeImageThread:Lcom/arcsoft/camera/systemmgr/TaskQueueThread;

    :cond_0
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public updateGalleryThumbnail(Landroid/graphics/Bitmap;)V
    .locals 1

    if-nez p1, :cond_0

    .line 120
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/ImageViewEx;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x4

    .line 121
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    return-void

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 126
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    .line 127
    iget-object v0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/BitmapUtil;->recycleBitmap(Landroid/widget/ImageView;)V

    .line 128
    iget-object p0, p0, Lcom/arcsoft/camera/ui/GalleryThumbnail;->mBtnGallery:Lcom/arcsoft/camera/ui/ImageViewEx;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ImageViewEx;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_1
    return-void
.end method
