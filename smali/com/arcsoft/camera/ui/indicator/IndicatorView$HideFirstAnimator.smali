.class Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;
.super Ljava/lang/Object;
.source "IndicatorView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HideFirstAnimator"
.end annotation


# instance fields
.field final mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 0

    .line 661
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 662
    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    return-void
.end method

.method private handleClickKey()V
    .locals 3

    .line 691
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$700(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 703
    :pswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1200(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V

    goto :goto_0

    .line 693
    :pswitch_1
    invoke-static {}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v2, "[arc_debug] handleClickKey(), showSlenderfaceBar & hideIndicatorDelay"

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 694
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$900(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V

    goto :goto_0

    .line 700
    :pswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1100(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V

    goto :goto_0

    .line 697
    :pswitch_3
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1000(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V

    goto :goto_0

    .line 706
    :pswitch_4
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1300(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V

    :goto_0
    return-void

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
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 687
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 673
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 674
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    .line 675
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$702(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)I

    return-void

    .line 678
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->resetItemsPosition()V

    .line 679
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->setVisibility(I)V

    .line 680
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$800(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->mLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 681
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    .line 682
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->handleClickKey()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 666
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void
.end method
