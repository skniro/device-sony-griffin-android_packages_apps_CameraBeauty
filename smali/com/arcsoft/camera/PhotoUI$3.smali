.class Lcom/arcsoft/camera/PhotoUI$3;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 156
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$3;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 159
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$3;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$200(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/ZoomBar;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 160
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$3;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$200(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/ZoomBar;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/ZoomBar;->setVisibility(I)V

    :cond_0
    return-void
.end method
