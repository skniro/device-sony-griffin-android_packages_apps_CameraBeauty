.class Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;
.super Landroid/os/Handler;
.source "AnimationTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/AnimationTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProcessHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 42
    iget v0, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->removeMessages(I)V

    .line 44
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 55
    :pswitch_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$400(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V

    goto :goto_0

    .line 52
    :pswitch_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$300(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V

    goto :goto_0

    .line 49
    :pswitch_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$200(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V

    goto :goto_0

    .line 46
    :pswitch_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$100(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;I)V

    .line 61
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$008(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    .line 62
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$000(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$500(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 63
    iget p1, p1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$600(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->this$0:Lcom/arcsoft/camera/ui/indicator/AnimationTextView;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView;->access$500(Lcom/arcsoft/camera/ui/indicator/AnimationTextView;)I

    move-result v1

    div-int/2addr v0, v1

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/arcsoft/camera/ui/indicator/AnimationTextView$ProcessHandler;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
