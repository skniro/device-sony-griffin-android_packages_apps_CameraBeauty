.class Lcom/arcsoft/camera/ui/indicator/IndicatorView$1;
.super Ljava/lang/Object;
.source "IndicatorView.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(I)V
    .locals 3

    .line 72
    invoke-static {}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[arc_debug] onSlenderfaceChanged(), value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 73
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$100(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V

    return-void
.end method
