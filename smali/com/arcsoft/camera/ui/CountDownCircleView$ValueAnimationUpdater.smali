.class Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;
.super Ljava/lang/Object;
.source "CountDownCircleView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/CountDownCircleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ValueAnimationUpdater"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/CountDownCircleView;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/CountDownCircleView;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;->this$0:Lcom/arcsoft/camera/ui/CountDownCircleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/CountDownCircleView;Lcom/arcsoft/camera/ui/CountDownCircleView$1;)V
    .locals 0

    .line 117
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;-><init>(Lcom/arcsoft/camera/ui/CountDownCircleView;)V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownCircleView$ValueAnimationUpdater;->this$0:Lcom/arcsoft/camera/ui/CountDownCircleView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->invalidate()V

    return-void
.end method
