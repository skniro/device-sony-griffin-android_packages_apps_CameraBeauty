.class Lcom/arcsoft/camera/WizardActivity$4;
.super Ljava/lang/Object;
.source "WizardActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/WizardActivity;->showPermissionDialog()V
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

    .line 292
    iput-object p1, p0, Lcom/arcsoft/camera/WizardActivity$4;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 295
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$4;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/WizardActivity;->finish()V

    return-void
.end method
