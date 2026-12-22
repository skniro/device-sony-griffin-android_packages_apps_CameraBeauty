.class Lcom/arcsoft/camera/WizardActivity$1;
.super Ljava/lang/Object;
.source "WizardActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/WizardActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/WizardActivity;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/WizardActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/WizardActivity$1;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcom/arcsoft/camera/WizardActivity$1;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-static {p1}, Lcom/arcsoft/camera/WizardActivity;->access$000(Lcom/arcsoft/camera/WizardActivity;)Landroid/view/OrientationEventListener;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/OrientationEventListener;->disable()V

    .line 60
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$1;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-static {p0}, Lcom/arcsoft/camera/WizardActivity;->access$100(Lcom/arcsoft/camera/WizardActivity;)V

    return-void
.end method
