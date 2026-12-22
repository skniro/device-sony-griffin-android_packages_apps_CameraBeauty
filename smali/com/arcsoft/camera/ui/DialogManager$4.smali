.class Lcom/arcsoft/camera/ui/DialogManager$4;
.super Ljava/lang/Object;
.source "DialogManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/DialogManager;

.field final synthetic val$dialogNumber:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/DialogManager;I)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager$4;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    iput p2, p0, Lcom/arcsoft/camera/ui/DialogManager$4;->val$dialogNumber:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 222
    iget-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager$4;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/DialogManager;->access$000(Lcom/arcsoft/camera/ui/DialogManager;)Landroid/app/Activity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arcsoft/camera/utils/CameraUtils;->setNavigationBarToLowProfileMode(Landroid/app/Activity;I)V

    .line 223
    iget p1, p0, Lcom/arcsoft/camera/ui/DialogManager$4;->val$dialogNumber:I

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    const/16 v0, 0xc

    if-ne p1, v0, :cond_1

    .line 226
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager$4;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/DialogManager;->access$000(Lcom/arcsoft/camera/ui/DialogManager;)Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    return-void
.end method
