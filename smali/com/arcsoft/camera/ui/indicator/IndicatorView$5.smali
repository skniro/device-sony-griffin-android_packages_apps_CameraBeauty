.class Lcom/arcsoft/camera/ui/indicator/IndicatorView$5;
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

    .line 98
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$5;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(I)V
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$5;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorView;

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->access$500(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V

    return-void
.end method
