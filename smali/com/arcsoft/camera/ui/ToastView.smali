.class public Lcom/arcsoft/camera/ui/ToastView;
.super Landroid/widget/RelativeLayout;
.source "ToastView.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mToastText:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 14
    iput-object v0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    .line 18
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ToastView;->mContext:Landroid/content/Context;

    .line 19
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/ToastView;->onCreate()V

    return-void
.end method

.method private onCreate()V
    .locals 4

    .line 25
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070436

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 26
    iget-object v1, p0, Lcom/arcsoft/camera/ui/ToastView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0602be

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 27
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/ToastView;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    .line 30
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 31
    iget-object v1, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 32
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 33
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/ToastView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public setCenterGravity()V
    .locals 1

    .line 49
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/16 v0, 0x11

    .line 50
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_0
    return-void
.end method

.method public setRightGravity()V
    .locals 1

    .line 55
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/4 v0, 0x5

    .line 56
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_0
    return-void
.end method

.method public setText(I)V
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 38
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastView;->mToastText:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 44
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
