.class Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/PhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 731
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/PhotoUI$1;)V
    .locals 0

    .line 731
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;-><init>(Lcom/arcsoft/camera/PhotoUI;)V

    return-void
.end method


# virtual methods
.method public onZoomEnd()V
    .locals 1

    .line 760
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1300(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 762
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1500(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 763
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$400(Lcom/arcsoft/camera/PhotoUI;)V

    :cond_1
    return-void
.end method

.method public onZoomStart()V
    .locals 3

    .line 735
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1300(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 736
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$1400(Lcom/arcsoft/camera/PhotoUI;)V

    return-void

    .line 740
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/PhotoController;->onZoomStarted()V

    .line 741
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1500(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 742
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

    .line 743
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/PhotoUI;->access$1600(Lcom/arcsoft/camera/PhotoUI;Z)V

    .line 744
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/PhotoUI;->showZoomBar(Z)V

    :cond_2
    return-void
.end method

.method public onZoomValueChanged(F)V
    .locals 1

    .line 750
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1300(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 752
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$1500(Lcom/arcsoft/camera/PhotoUI;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 753
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/PhotoUI;->updateZoomBar(F)V

    .line 755
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$ZoomChangeListener;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/PhotoController;->onZoomChanged(F)V

    return-void
.end method
