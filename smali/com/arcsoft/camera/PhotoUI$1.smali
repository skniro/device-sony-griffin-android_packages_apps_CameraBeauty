.class Lcom/arcsoft/camera/PhotoUI$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PhotoUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/PhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$1;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 0

    .line 115
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$1;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/arcsoft/camera/PhotoController;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)V

    const/4 p0, 0x1

    return p0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 2

    .line 110
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$1;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0, p1}, Lcom/arcsoft/camera/PhotoController;->onLongPress(Ljava/lang/Object;II)V

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 104
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$1;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0, p1}, Lcom/arcsoft/camera/PhotoController;->onSingleTapUp(Landroid/view/View;II)V

    const/4 p0, 0x1

    return p0
.end method
