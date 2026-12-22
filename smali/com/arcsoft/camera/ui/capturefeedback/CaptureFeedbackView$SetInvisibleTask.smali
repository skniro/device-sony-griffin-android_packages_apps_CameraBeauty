.class Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;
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
    name = "SetInvisibleTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V
    .locals 0

    .line 182
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->setVisibility(I)V

    .line 188
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->access$800(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v0}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    return-void
.end method
