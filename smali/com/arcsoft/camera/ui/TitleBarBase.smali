.class public Lcom/arcsoft/camera/ui/TitleBarBase;
.super Landroid/widget/RelativeLayout;
.source "TitleBarBase.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field protected mBtnBack:Landroid/widget/ImageView;

.field protected mContext:Landroid/content/Context;

.field protected mListener:Lcom/arcsoft/camera/systemmgr/UiCmdListener;

.field protected mNotifyArray:[I

.field protected mResArray:[I

.field protected mRightButtons:[Landroid/widget/ImageView;

.field protected mRightLayout:Landroid/widget/RelativeLayout;

.field protected mTextTitle:Landroid/widget/TextView;

.field protected mTotalNum:I

.field protected mVisableNum:I


# direct methods
.method protected constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/systemmgr/UiCmdListener;)V
    .locals 1

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    .line 22
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    .line 23
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    .line 24
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    .line 26
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mResArray:[I

    .line 27
    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mNotifyArray:[I

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTotalNum:I

    .line 36
    iput v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    .line 40
    iput-object p1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mListener:Lcom/arcsoft/camera/systemmgr/UiCmdListener;

    return-void
.end method

.method private onButtonClick(I)V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mListener:Lcom/arcsoft/camera/systemmgr/UiCmdListener;

    if-eqz v0, :cond_0

    .line 182
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mNotifyArray:[I

    aget p0, p0, p1

    const/4 p1, 0x0

    invoke-interface {v0, p0, p1}, Lcom/arcsoft/camera/systemmgr/UiCmdListener;->onUiCmd(ILjava/lang/Object;)I

    :cond_0
    return-void
.end method


# virtual methods
.method protected init([I[I)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-nez p2, :cond_1

    return-void

    .line 51
    :cond_1
    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_2

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 55
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/TitleBarBase;->setClickable(Z)V

    .line 58
    array-length v0, p1

    iput v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTotalNum:I

    const/4 v1, 0x4

    if-le v0, v1, :cond_3

    .line 60
    iput v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    goto :goto_0

    .line 62
    :cond_3
    iput v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    .line 66
    :goto_0
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mResArray:[I

    const/4 v2, 0x0

    .line 67
    invoke-static {p1, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    iget p1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTotalNum:I

    new-array v0, p1, [I

    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mNotifyArray:[I

    .line 71
    invoke-static {p2, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 74
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->startLeftLayout()V

    .line 75
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->startRightLayout()V

    return-void
.end method

.method protected loadMenuItems()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 136
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    new-array v1, v0, [Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_4

    .line 138
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    new-instance v2, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aput-object v2, v1, v0

    .line 139
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 140
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    iget v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    iget v2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTotalNum:I

    if-eq v1, v2, :cond_1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_2

    .line 143
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    iget-object v2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mResArray:[I

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 145
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    const v2, 0x7c00100

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setId(I)V

    .line 147
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    sget-object v2, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    iget v2, v2, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v2

    sget-object v3, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    iget v3, v3, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    invoke-static {v3}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xf

    .line 148
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 150
    iget v2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    add-int/lit8 v2, v2, -0x1

    if-ne v0, v2, :cond_3

    const/16 v2, 0xb

    .line 151
    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    const v3, 0x7c00200

    add-int/2addr v3, v0

    add-int/lit8 v3, v3, 0x1

    .line 153
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 155
    :goto_1
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method protected onBackButtonClick()V
    .locals 2

    .line 176
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mListener:Lcom/arcsoft/camera/systemmgr/UiCmdListener;

    if-eqz p0, :cond_0

    const v0, 0x7020022

    const/4 v1, 0x0

    .line 177
    invoke-interface {p0, v0, v1}, Lcom/arcsoft/camera/systemmgr/UiCmdListener;->onUiCmd(ILjava/lang/Object;)I

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 161
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7c00001

    if-ne v0, v1, :cond_0

    .line 162
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->onBackButtonClick()V

    goto :goto_0

    .line 164
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7c00100

    sub-int/2addr p1, v0

    if-ltz p1, :cond_2

    .line 165
    iget v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    if-ge p1, v0, :cond_2

    add-int/lit8 v1, v0, -0x1

    if-ne p1, v1, :cond_1

    .line 166
    iget v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTotalNum:I

    if-eq v0, v1, :cond_1

    return-void

    .line 169
    :cond_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/TitleBarBase;->onButtonClick(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected setBackBtnLayout()V
    .locals 3

    .line 79
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    .line 80
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    const v1, 0x7f080083

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 82
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 83
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    const v1, 0x7c00001

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setId(I)V

    .line 84
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    sget-object v1, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    iget v1, v1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    sget-object v2, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    iget v2, v2, Lcom/arcsoft/camera/engine/def/MSize;->height:I

    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xf

    .line 85
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x9

    .line 86
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x3c

    .line 87
    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 88
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/ui/TitleBarBase;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setBtnClickable(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 211
    :goto_0
    iget v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    if-ge v0, v1, :cond_0

    .line 212
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 214
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    return-void
.end method

.method public setButtonEnabled(Z)V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mBtnBack:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    const/4 v0, 0x0

    .line 205
    :goto_0
    iget v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    if-ge v0, v1, :cond_0

    .line 206
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightButtons:[Landroid/widget/ImageView;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected setTitleLayout()V
    .locals 3

    .line 92
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, -0x1000000

    .line 94
    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 95
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 99
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 100
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    const v1, 0x7c00002

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setId(I)V

    .line 101
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0x96

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xf

    .line 102
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/4 v1, 0x1

    const v2, 0x7c00001

    .line 103
    invoke-virtual {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/16 v1, 0x3c

    .line 104
    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleX(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 105
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/ui/TitleBarBase;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setTitleText(I)V
    .locals 1

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TitleBarBase;->setTitleText(Ljava/lang/String;)V

    return-void
.end method

.method public setTitleText(Ljava/lang/String;)V
    .locals 0

    .line 186
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 187
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setTitleTextVisible(Z)V
    .locals 0

    .line 195
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mTextTitle:Landroid/widget/TextView;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 197
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 199
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected startLeftLayout()V
    .locals 0

    .line 110
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->removeAllViews()V

    .line 113
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->setBackBtnLayout()V

    .line 116
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->setTitleLayout()V

    return-void
.end method

.method protected startRightLayout()V
    .locals 3

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_0

    .line 122
    new-instance v0, Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    .line 123
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    sget-object v1, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    iget v1, v1, Lcom/arcsoft/camera/engine/def/MSize;->width:I

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    iget v2, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mVisableNum:I

    mul-int/2addr v1, v2

    const/16 v2, 0x96

    invoke-static {v2}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xf

    .line 124
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xb

    .line 125
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x3c

    .line 126
    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleX(I)I

    move-result v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 127
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TitleBarBase;->mRightLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/ui/TitleBarBase;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TitleBarBase;->loadMenuItems()V

    return-void
.end method
