.class Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;
.super Ljava/lang/Object;
.source "IndicatorView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorView;->hideSecondLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "HideSecondAnimator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

.field final synthetic val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 721
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 743
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 731
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 732
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void

    .line 735
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->resetItemsPosition()V

    .line 736
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->setVisibility(I)V

    .line 737
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$800(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)Landroid/widget/FrameLayout;

    move-result-object p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->val$layout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 738
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1400(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$1500(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    .line 739
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 724
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void
.end method
