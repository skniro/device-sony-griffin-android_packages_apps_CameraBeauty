.class Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;
.super Ljava/lang/Object;
.source "CaptureFeedbackView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DrawFrameTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V
    .locals 0

    .line 146
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 151
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$400(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->lock()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 153
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$400(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->clear()V

    .line 154
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$500(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 158
    iget-object v2, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v2}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$400(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    move-result-object v2

    iget-object v3, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v3}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$600(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/utils/ReferenceClock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/arcsoft/camera/utils/ReferenceClock;->elapsedTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;->draw(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationCanvas;J)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 172
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$400(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->unlock()V

    if-eqz v1, :cond_2

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$600(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/utils/ReferenceClock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arcsoft/camera/utils/ReferenceClock;->stop()V

    .line 176
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$700(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method
