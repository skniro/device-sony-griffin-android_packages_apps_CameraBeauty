.class Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;
.super Ljava/lang/Object;
.source "VideoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/VideoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/VideoUI;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/VideoUI;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/VideoUI;Lcom/arcsoft/camera/VideoUI$1;)V
    .locals 0

    .line 115
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;-><init>(Lcom/arcsoft/camera/VideoUI;)V

    return-void
.end method


# virtual methods
.method public onZoomEnd()V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/VideoUI;->access$400(Lcom/arcsoft/camera/VideoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 137
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/VideoUI;->access$300(Lcom/arcsoft/camera/VideoUI;)V

    return-void
.end method

.method public onZoomStart()V
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/VideoUI;->access$400(Lcom/arcsoft/camera/VideoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v0

    iget v0, v0, Lcom/arcsoft/camera/utils/Size;->width:I

    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    iget v1, v1, Lcom/arcsoft/camera/utils/Size;->height:I

    const/4 v2, 0x1

    if-le v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 129
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/VideoUI;->access$500(Lcom/arcsoft/camera/VideoUI;Z)V

    .line 130
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/VideoUI;->showZoomBar(Z)V

    return-void
.end method

.method public onZoomValueChanged(F)V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/VideoUI;->access$400(Lcom/arcsoft/camera/VideoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/VideoUI;->updateZoomBar(F)V

    .line 121
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/VideoUI;->access$000(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/VideoController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/VideoController;->onZoomChanged(F)V

    return-void
.end method
