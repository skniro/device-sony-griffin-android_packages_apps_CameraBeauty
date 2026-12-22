.class Lcom/arcsoft/camera/WizardActivity$3;
.super Landroid/view/OrientationEventListener;
.source "WizardActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/WizardActivity;->onStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/WizardActivity;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/WizardActivity;Landroid/content/Context;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x15e

    if-gt p1, v1, :cond_3

    const/16 v1, 0xa

    if-ge p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x50

    if-le p1, v1, :cond_1

    const/16 v1, 0x64

    if-lt p1, v1, :cond_2

    :cond_1
    const/16 v1, 0x104

    if-le p1, v1, :cond_4

    const/16 v1, 0x118

    if-ge p1, v1, :cond_4

    .line 142
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    const/16 v1, 0x5a

    invoke-static {p1, v1}, Lcom/arcsoft/camera/WizardActivity;->access$302(Lcom/arcsoft/camera/WizardActivity;I)I

    .line 143
    iget-object p1, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p1}, Lcom/arcsoft/camera/WizardActivity;->getRequestedOrientation()I

    move-result p1

    if-eqz p1, :cond_4

    .line 144
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->setRequestedOrientation(I)V

    goto :goto_1

    .line 137
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-static {p1, v0}, Lcom/arcsoft/camera/WizardActivity;->access$302(Lcom/arcsoft/camera/WizardActivity;I)I

    .line 138
    iget-object p1, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p1}, Lcom/arcsoft/camera/WizardActivity;->getRequestedOrientation()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    .line 139
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity$3;->this$0:Lcom/arcsoft/camera/WizardActivity;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->setRequestedOrientation(I)V

    :cond_4
    :goto_1
    return-void
.end method
