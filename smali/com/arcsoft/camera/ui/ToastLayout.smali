.class public Lcom/arcsoft/camera/ui/ToastLayout;
.super Landroid/widget/RelativeLayout;
.source "ToastLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;
    }
.end annotation


# instance fields
.field private handler:Landroid/os/Handler;

.field private mCallback:Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;

.field private mContext:Landroid/content/Context;

.field runable:Ljava/lang/Runnable;

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->handler:Landroid/os/Handler;

    .line 74
    new-instance v0, Lcom/arcsoft/camera/ui/ToastLayout$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/ToastLayout$2;-><init>(Lcom/arcsoft/camera/ui/ToastLayout;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->runable:Ljava/lang/Runnable;

    .line 29
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ToastLayout;->mContext:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Lcom/arcsoft/camera/ui/ToastLayout;->mCallback:Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;

    const p2, 0x7f0c007d

    const/4 v0, 0x0

    .line 32
    invoke-static {p1, p2, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 33
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/ToastLayout;->addView(Landroid/view/View;)V

    const p2, 0x7f090213

    .line 35
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/ToastLayout;->textView:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/ToastLayout;)Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->mCallback:Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/ToastLayout;)Landroid/os/Handler;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/ToastLayout;Z)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/ToastLayout;->startAnimator(Z)V

    return-void
.end method

.method private startAnimator(Z)V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    const/4 v4, 0x0

    aput v3, v0, v4

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    aput v1, v0, v3

    const-string v1, "alpha"

    .line 56
    invoke-static {p0, v1, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v1, 0x320

    .line 57
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 58
    new-instance v1, Lcom/arcsoft/camera/ui/ToastLayout$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/ui/ToastLayout$1;-><init>(Lcom/arcsoft/camera/ui/ToastLayout;Z)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 71
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method


# virtual methods
.method public release()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->runable:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    .line 88
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public setText(I)V
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->textView:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->textView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showToast(I)V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout;->runable:Ljava/lang/Runnable;

    int-to-long v1, p1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
