.class Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;
.super Landroid/os/Handler;
.source "FocusOverlayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/FocusOverlayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/FocusOverlayManager;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/FocusOverlayManager;Landroid/os/Looper;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    .line 90
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    .line 95
    iget p1, p1, Landroid/os/Message;->what:I

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$000(Lcom/arcsoft/camera/FocusOverlayManager;)Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    .line 103
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$000(Lcom/arcsoft/camera/FocusOverlayManager;)Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    move-result-object v0

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$100(Lcom/arcsoft/camera/FocusOverlayManager;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$100(Lcom/arcsoft/camera/FocusOverlayManager;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    const/4 v3, 0x1

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$200(Lcom/arcsoft/camera/FocusOverlayManager;)I

    move-result v4

    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p1}, Lcom/arcsoft/camera/FocusOverlayManager;->access$300(Lcom/arcsoft/camera/FocusOverlayManager;)I

    move-result v5

    invoke-interface/range {v0 .. v5}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->setFocusPosition(IIZII)V

    .line 104
    iget-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->access$402(Lcom/arcsoft/camera/FocusOverlayManager;Ljava/util/List;)Ljava/util/List;

    .line 105
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/FocusOverlayManager;->access$502(Lcom/arcsoft/camera/FocusOverlayManager;Ljava/util/List;)Ljava/util/List;

    goto :goto_0

    .line 97
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager$MyHandler;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->cancelAutoFocus()V

    :goto_0
    return-void
.end method
