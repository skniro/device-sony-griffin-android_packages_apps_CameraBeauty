.class Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;
.super Ljava/lang/Object;
.source "IndicatorSeekBar.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SeekbarListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 39
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;)Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 40
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$SeekbarListener;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;)Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;->onChanged(I)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
