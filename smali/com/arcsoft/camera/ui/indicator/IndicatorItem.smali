.class public Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
.super Landroid/widget/RelativeLayout;
.source "IndicatorItem.java"


# instance fields
.field private mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private mImageView:Landroid/widget/ImageView;

.field private mIsFirstLevel:Z

.field private mItemKey:I

.field private mItemResId:I

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 38
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mIsFirstLevel:Z

    .line 25
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCurrentOrientation:I

    .line 27
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mClickListener:Landroid/view/View$OnClickListener;

    .line 39
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 23
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mIsFirstLevel:Z

    .line 25
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCurrentOrientation:I

    .line 27
    new-instance p2, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mClickListener:Landroid/view/View$OnClickListener;

    .line 44
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mContext:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    return-object p0
.end method

.method private getContentDescription(I)Ljava/lang/CharSequence;
    .locals 1

    .line 72
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    packed-switch p1, :pswitch_data_0

    return-object v0

    :pswitch_0
    const p1, 0x7f100059

    .line 85
    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_1
    const p1, 0x7f100076

    .line 83
    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_2
    const p1, 0x7f100075

    .line 81
    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_3
    const p1, 0x7f100077

    .line 79
    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_4
    const p1, 0x7f100041

    .line 77
    invoke-virtual {p0, p1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x2010
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public getImageView()Landroid/widget/ImageView;
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method public getItemKey()I
    .locals 0

    .line 113
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemKey:I

    return p0
.end method

.method public getItemText()Ljava/lang/String;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 118
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method public init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V
    .locals 2

    .line 49
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mContext:Landroid/content/Context;

    const v1, 0x7f0c0035

    invoke-static {v0, v1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 51
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemKey:I

    .line 52
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemResId:I

    const p1, 0x7f0900fd

    .line 54
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mImageView:Landroid/widget/ImageView;

    .line 55
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, 0x7f090101

    .line 57
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mTextView:Landroid/widget/TextView;

    .line 58
    instance-of p2, p3, Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 59
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 61
    :cond_0
    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    .line 64
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mImageView:Landroid/widget/ImageView;

    iget p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemKey:I

    invoke-direct {p0, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getContentDescription(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 66
    iput-object p4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    .line 68
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public isFirstLevel()Z
    .locals 0

    .line 109
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mIsFirstLevel:Z

    return p0
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 4

    .line 94
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getItemText()Ljava/lang/String;

    move-result-object p1

    .line 95
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->isSelected()Z

    move-result v0

    .line 97
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->removeAllViews()V

    .line 99
    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemKey:I

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mItemResId:I

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    invoke-virtual {p0, v1, v2, p1, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    .line 101
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->setSelect(Z)V

    return-void
.end method

.method public rotateUI(IZ)V
    .locals 2

    const/16 p2, -0x5a

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_4

    :cond_0
    move p2, v0

    goto :goto_0

    .line 150
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCurrentOrientation:I

    if-ne p1, p2, :cond_2

    const/16 p2, -0xb4

    goto :goto_0

    :cond_2
    const/16 p2, 0xb4

    goto :goto_0

    :cond_3
    const/16 p2, 0x5a

    .line 163
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mImageView:Landroid/widget/ImageView;

    int-to-float v0, p2

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setRotation(F)V

    .line 165
    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mCurrentOrientation:I

    return-void
.end method

.method public setFirstLevel(Z)V
    .locals 0

    .line 105
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mIsFirstLevel:Z

    return-void
.end method

.method public setItemText(Ljava/lang/String;)V
    .locals 0

    .line 124
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 125
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setSelect(Z)V
    .locals 1

    .line 130
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 131
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 132
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->setSelected(Z)V

    return-void
.end method
