.class Lcom/arcsoft/camera/FocusOverlayManager$1;
.super Ljava/lang/Object;
.source "FocusOverlayManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/FocusOverlayManager;->helpAutoFocusMoving(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/FocusOverlayManager;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/FocusOverlayManager;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lcom/arcsoft/camera/FocusOverlayManager$1;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 315
    iget-object p0, p0, Lcom/arcsoft/camera/FocusOverlayManager$1;->this$0:Lcom/arcsoft/camera/FocusOverlayManager;

    invoke-static {p0}, Lcom/arcsoft/camera/FocusOverlayManager;->access$000(Lcom/arcsoft/camera/FocusOverlayManager;)Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;->clearFocus()V

    return-void
.end method
