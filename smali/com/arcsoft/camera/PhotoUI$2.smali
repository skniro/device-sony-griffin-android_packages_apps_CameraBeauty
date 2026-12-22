.class Lcom/arcsoft/camera/PhotoUI$2;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 120
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 124
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 125
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    .line 126
    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v2}, Lcom/arcsoft/camera/PhotoUI;->access$100(Lcom/arcsoft/camera/PhotoUI;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->left:I

    if-lt v0, v2, :cond_1

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v2}, Lcom/arcsoft/camera/PhotoUI;->access$100(Lcom/arcsoft/camera/PhotoUI;)Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->right:I

    if-gt v0, v2, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$100(Lcom/arcsoft/camera/PhotoUI;)Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-lt v1, v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$100(Lcom/arcsoft/camera/PhotoUI;)Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-le v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 130
    :goto_1
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$2;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object p0

    invoke-interface {p0, p1, p2, v0}, Lcom/arcsoft/camera/PhotoController;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;Z)Z

    move-result p0

    return p0
.end method
