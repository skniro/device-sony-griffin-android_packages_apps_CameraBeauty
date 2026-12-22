.class Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;
.super Ljava/lang/Object;
.source "IndicatorView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSecondLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ShowSecondAnimator"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V
    .locals 0

    .line 635
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    .line 649
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 645
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 638
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z

    return-void
.end method
