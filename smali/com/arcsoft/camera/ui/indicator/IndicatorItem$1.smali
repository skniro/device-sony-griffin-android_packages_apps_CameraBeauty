.class Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;
.super Ljava/lang/Object;
.source "IndicatorItem.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItem;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 32
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem$1;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    move-result-object p0

    check-cast p1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-interface {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;->onClick(Landroid/widget/RelativeLayout;)V

    :cond_0
    return-void
.end method
