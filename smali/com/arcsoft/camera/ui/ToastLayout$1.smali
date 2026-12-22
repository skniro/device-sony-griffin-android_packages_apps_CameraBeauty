.class Lcom/arcsoft/camera/ui/ToastLayout$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ToastLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/ToastLayout;->startAnimator(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/ToastLayout;

.field final synthetic val$bClose:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/ToastLayout;Z)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/arcsoft/camera/ui/ToastLayout$1;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/ToastLayout$1;->val$bClose:Z

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    .line 63
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 64
    iget-boolean p1, p0, Lcom/arcsoft/camera/ui/ToastLayout$1;->val$bClose:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arcsoft/camera/ui/ToastLayout$1;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/ToastLayout;->access$000(Lcom/arcsoft/camera/ui/ToastLayout;)Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera/ui/ToastLayout$1;->this$0:Lcom/arcsoft/camera/ui/ToastLayout;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/ToastLayout;->access$000(Lcom/arcsoft/camera/ui/ToastLayout;)Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/arcsoft/camera/ui/ToastLayout$ToastLayoutCallback;->onToastClose()V

    :cond_0
    return-void
.end method
