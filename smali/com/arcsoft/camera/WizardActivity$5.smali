.class Lcom/arcsoft/camera/WizardActivity$5;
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

    .line 299
    iput-object p1, p0, Lcom/arcsoft/camera/WizardActivity$5;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 302
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "package:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/arcsoft/camera/WizardActivity$5;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p2}, Lcom/arcsoft/camera/WizardActivity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 303
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 304
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$5;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/WizardActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
