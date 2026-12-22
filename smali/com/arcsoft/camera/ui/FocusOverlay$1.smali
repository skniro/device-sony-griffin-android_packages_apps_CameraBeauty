.class Lcom/arcsoft/camera/ui/FocusOverlay$1;
.super Landroid/os/Handler;
.source "FocusOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/FocusOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/FocusOverlay;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/FocusOverlay;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 134
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 139
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->access$002(Lcom/arcsoft/camera/ui/FocusOverlay;I)I

    goto :goto_0

    .line 136
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->access$002(Lcom/arcsoft/camera/ui/FocusOverlay;I)I

    .line 144
    :goto_0
    invoke-static {}, Lcom/arcsoft/camera/ui/FocusOverlay;->access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage mState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/FocusOverlay;->access$000(Lcom/arcsoft/camera/ui/FocusOverlay;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/ui/FocusOverlay;->access$202(Lcom/arcsoft/camera/ui/FocusOverlay;Z)Z

    .line 146
    iget-object p0, p0, Lcom/arcsoft/camera/ui/FocusOverlay$1;->this$0:Lcom/arcsoft/camera/ui/FocusOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method
