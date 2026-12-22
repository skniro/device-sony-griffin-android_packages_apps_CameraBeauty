.class Lcom/arcsoft/camera/VideoUI$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "VideoUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/VideoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/VideoUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/VideoUI;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI$1;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 62
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI$1;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/VideoUI;->access$000(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/VideoController;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0, p1}, Lcom/arcsoft/camera/VideoController;->onSingleTapUp(Landroid/view/View;II)V

    const/4 p0, 0x1

    return p0
.end method
