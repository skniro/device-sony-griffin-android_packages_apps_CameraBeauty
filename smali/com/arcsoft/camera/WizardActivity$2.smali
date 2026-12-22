.class Lcom/arcsoft/camera/WizardActivity$2;
.super Landroid/app/KeyguardManager$KeyguardDismissCallback;
.source "WizardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/WizardActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 77
    iput-object p1, p0, Lcom/arcsoft/camera/WizardActivity$2;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismissCancelled()V
    .locals 0

    .line 91
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissCancelled()V

    return-void
.end method

.method public onDismissError()V
    .locals 0

    .line 80
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissError()V

    return-void
.end method

.method public onDismissSucceeded()V
    .locals 1

    .line 85
    invoke-super {p0}, Landroid/app/KeyguardManager$KeyguardDismissCallback;->onDismissSucceeded()V

    .line 86
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$2;->this$0:Lcom/arcsoft/camera/WizardActivity;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->access$202(Lcom/arcsoft/camera/WizardActivity;Z)Z

    return-void
.end method
