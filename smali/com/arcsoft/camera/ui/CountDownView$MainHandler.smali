.class Lcom/arcsoft/camera/ui/CountDownView$MainHandler;
.super Landroid/os/Handler;
.source "CountDownView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/CountDownView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/CountDownView;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/CountDownView;)V
    .locals 0

    .line 224
    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/CountDownView;Lcom/arcsoft/camera/ui/CountDownView$1;)V
    .locals 0

    .line 224
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;-><init>(Lcom/arcsoft/camera/ui/CountDownView;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 229
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 231
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/CountDownView;->access$100(Lcom/arcsoft/camera/ui/CountDownView;)I

    move-result p1

    sub-int/2addr p1, v1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->access$200(Lcom/arcsoft/camera/ui/CountDownView;I)V

    goto :goto_0

    .line 232
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 234
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/CountDownView;->access$300(Lcom/arcsoft/camera/ui/CountDownView;)Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 235
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;->this$0:Lcom/arcsoft/camera/ui/CountDownView;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/CountDownView;->access$300(Lcom/arcsoft/camera/ui/CountDownView;)Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;->onCountDownFinished()V

    :cond_1
    :goto_0
    return-void
.end method
