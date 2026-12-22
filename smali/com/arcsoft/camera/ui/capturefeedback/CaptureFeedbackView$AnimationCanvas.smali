.class Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;
.super Ljava/lang/Object;
.source "CaptureFeedbackView.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationCanvas;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AnimationCanvas"
.end annotation


# instance fields
.field private mCanvas:Landroid/graphics/Canvas;

.field final synthetic this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 110
    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->mCanvas:Landroid/graphics/Canvas;

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 115
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->mCanvas:Landroid/graphics/Canvas;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 118
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public drawColor(FFFF)V
    .locals 1

    .line 124
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->mCanvas:Landroid/graphics/Canvas;

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    mul-float/2addr p2, v0

    float-to-int p2, p2

    mul-float/2addr p3, v0

    float-to-int p3, p3

    mul-float/2addr p4, v0

    float-to-int p4, p4

    .line 127
    invoke-static {p1, p2, p3, p4}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public lock()Z
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public unlock()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->mCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    .line 141
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;->this$0:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method
