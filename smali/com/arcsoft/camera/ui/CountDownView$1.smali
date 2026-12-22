.class Lcom/arcsoft/camera/ui/CountDownView$1;
.super Ljava/lang/Object;
.source "CountDownView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/CountDownView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/CountDownView;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/CountDownView;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 306
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/CountDownView;->access$500(Lcom/arcsoft/camera/ui/CountDownView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/CountDownView;->access$402(Lcom/arcsoft/camera/ui/CountDownView;I)I

    .line 307
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/CountDownView;->access$500(Lcom/arcsoft/camera/ui/CountDownView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/CountDownView;->access$602(Lcom/arcsoft/camera/ui/CountDownView;I)I

    .line 309
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/CountDownView;->access$700(Lcom/arcsoft/camera/ui/CountDownView;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/CountDownView;->access$800(Lcom/arcsoft/camera/ui/CountDownView;)V

    .line 311
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView$1;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/ui/CountDownView;->access$702(Lcom/arcsoft/camera/ui/CountDownView;Z)Z

    return-void
.end method
