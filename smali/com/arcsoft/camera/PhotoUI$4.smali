.class Lcom/arcsoft/camera/PhotoUI$4;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/ZoomBar$OnValueChangeListener;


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

    .line 165
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$4;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChange(F)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$4;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$300(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/PreviewOverlay;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->setZoom(F)V

    .line 169
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$4;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/PhotoController;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/arcsoft/camera/PhotoController;->onZoomChanged(F)V

    .line 170
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$4;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$400(Lcom/arcsoft/camera/PhotoUI;)V

    return-void
.end method
