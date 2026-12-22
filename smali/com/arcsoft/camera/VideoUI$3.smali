.class Lcom/arcsoft/camera/VideoUI$3;
.super Ljava/lang/Object;
.source "VideoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;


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

    .line 82
    iput-object p1, p0, Lcom/arcsoft/camera/VideoUI$3;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(F)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$3;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/VideoUI;->access$200(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/ui/PreviewOverlay;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setZoom(F)V

    .line 86
    iget-object v0, p0, Lcom/arcsoft/camera/VideoUI$3;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/VideoUI;->access$000(Lcom/arcsoft/camera/VideoUI;)Lcom/arcsoft/camera/VideoController;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/arcsoft/camera/VideoController;->onZoomChanged(F)V

    .line 87
    iget-object p0, p0, Lcom/arcsoft/camera/VideoUI$3;->this$0:Lcom/arcsoft/camera/VideoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/VideoUI;->access$300(Lcom/arcsoft/camera/VideoUI;)V

    return-void
.end method
