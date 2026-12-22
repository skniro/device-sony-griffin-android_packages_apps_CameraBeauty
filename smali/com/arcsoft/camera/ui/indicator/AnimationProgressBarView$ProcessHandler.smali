.class Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;
.super Landroid/os/Handler;
.source "AnimationProgressBarView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProcessHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 42
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x7

    if-eq p1, v0, :cond_1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->removeMessages(I)V

    .line 54
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$008(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    .line 55
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->doVerticalAnimations(I)V

    .line 56
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$100(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    if-ge p1, v1, :cond_2

    .line 57
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$200(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    .line 58
    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$100(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    div-int/2addr p1, v1

    int-to-long v1, p1

    .line 57
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 44
    :cond_1
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->removeMessages(I)V

    .line 45
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$008(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    .line 46
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->doHorizontalAnimations(I)V

    .line 47
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$100(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    if-ge p1, v1, :cond_2

    .line 48
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$200(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result p1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;

    .line 49
    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;->access$100(Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView;)I

    move-result v1

    div-int/2addr p1, v1

    int-to-long v1, p1

    .line 48
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/ui/indicator/AnimationProgressBarView$ProcessHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    :goto_0
    return-void
.end method
