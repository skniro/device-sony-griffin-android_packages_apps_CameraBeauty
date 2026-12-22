.class Lcom/arcsoft/camera/ui/DialogManager$5;
.super Ljava/lang/Thread;
.source "DialogManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/DialogManager;->readOutContent(Landroid/view/accessibility/AccessibilityManager;Landroid/view/accessibility/AccessibilityEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/DialogManager;

.field final synthetic val$e:Landroid/view/accessibility/AccessibilityEvent;

.field final synthetic val$manager:Landroid/view/accessibility/AccessibilityManager;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/DialogManager;Landroid/view/accessibility/AccessibilityManager;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager$5;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    iput-object p2, p0, Lcom/arcsoft/camera/ui/DialogManager$5;->val$manager:Landroid/view/accessibility/AccessibilityManager;

    iput-object p3, p0, Lcom/arcsoft/camera/ui/DialogManager$5;->val$e:Landroid/view/accessibility/AccessibilityEvent;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 266
    :try_start_0
    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/DialogManager$5;->sleep(J)V

    .line 267
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager$5;->val$manager:Landroid/view/accessibility/AccessibilityManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager$5;->val$e:Landroid/view/accessibility/AccessibilityEvent;

    invoke-virtual {v0, p0}, Landroid/view/accessibility/AccessibilityManager;->sendAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 269
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method
