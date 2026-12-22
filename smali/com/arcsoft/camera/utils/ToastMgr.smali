.class public Lcom/arcsoft/camera/utils/ToastMgr;
.super Ljava/lang/Object;
.source "ToastMgr.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mMainlayout:Landroid/widget/RelativeLayout;

.field private mQuickToast:Landroid/widget/Toast;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    .line 35
    iput-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    .line 36
    iput-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    .line 42
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    .line 44
    new-instance p1, Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    .line 45
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 46
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    const v2, 0x7f0801a1

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 47
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    new-instance p1, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    .line 50
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {p1, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xd

    .line 51
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 52
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, -0x1000000

    invoke-virtual {v1, v2, v2, v2, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 55
    iget-object v1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 56
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    const/16 v1, 0x28

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 57
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 58
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    const/16 v1, 0x14

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleX(I)I

    move-result v3

    invoke-static {v1}, Lcom/arcsoft/camera/utils/ScaleUtils;->scaleX(I)I

    move-result v1

    invoke-virtual {v0, v3, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 59
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    iget-object p0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p0, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public cancelLongMessage(Landroid/widget/TextView;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 186
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x4

    .line 187
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public cancelQuickMessage()V
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 139
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    const/4 v0, 0x0

    .line 140
    iput-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    :cond_0
    return-void
.end method

.method public showLongMessage(Landroid/widget/TextView;I)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 173
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 174
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public showLongMessage(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 156
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 157
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public showQuickMessage(IIZ)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    if-eqz p3, :cond_0

    .line 82
    :try_start_0
    new-instance p1, Landroid/widget/Toast;

    iget-object p3, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    .line 83
    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 84
    iget-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    iget-object p2, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 85
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 87
    :cond_0
    new-instance p1, Landroid/widget/Toast;

    iget-object p3, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 89
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 90
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 93
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public showQuickMessage(Ljava/lang/String;IZ)V
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    .line 118
    :try_start_0
    new-instance p1, Landroid/widget/Toast;

    iget-object p3, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    .line 119
    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 120
    iget-object p1, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    iget-object p2, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 121
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mQuickToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 123
    :cond_0
    new-instance p1, Landroid/widget/Toast;

    iget-object p3, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mContext:Landroid/content/Context;

    invoke-direct {p1, p3}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {p1, p2}, Landroid/widget/Toast;->setDuration(I)V

    .line 125
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ToastMgr;->mMainlayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, p0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 126
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 129
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
