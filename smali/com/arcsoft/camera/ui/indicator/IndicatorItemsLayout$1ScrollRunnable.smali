.class Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;
.super Ljava/lang/Object;
.source "IndicatorItemsLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->scrollToVisible()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ScrollRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

.field final synthetic val$isLandscape:Z

.field final synthetic val$select:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    iput p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->val$select:I

    iput-boolean p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->val$isLandscape:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 90
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->val$select:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 91
    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->getLocationInWindow([I)V

    .line 92
    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v2

    .line 93
    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    .line 94
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;->val$isLandscape:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    aget v1, v0, p0

    add-int/2addr v1, v2

    .line 95
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v2

    invoke-virtual {v2}, Lcom/arcsoft/camera/utils/Size;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_1

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    aget v2, v0, p0

    add-int/2addr v2, v1

    .line 101
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object v1

    invoke-virtual {v1}, Lcom/arcsoft/camera/utils/Size;->getWidth()I

    move-result v1

    if-gt v2, v1, :cond_1

    aget p0, v0, p0

    :cond_1
    :goto_0
    return-void
.end method
