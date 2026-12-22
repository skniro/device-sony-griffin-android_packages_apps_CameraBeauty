.class Lcom/arcsoft/camera/ui/ToastLayout$2;
.super Ljava/lang/Object;
.source "ToastLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/ToastLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/ToastLayout;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/ToastLayout;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ToastLayout$2;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/ui/ToastLayout$2;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/ToastLayout;->access$100(Lcom/arcsoft/camera/ui/ToastLayout;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/ToastLayout$2;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    iget-object v1, v1, Lcom/arcsoft/camera/ui/ToastLayout;->runable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 80
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout$2;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/arcsoft/camera/ui/ToastLayout;->access$200(Lcom/arcsoft/camera/ui/ToastLayout;Z)V

    return-void
.end method
