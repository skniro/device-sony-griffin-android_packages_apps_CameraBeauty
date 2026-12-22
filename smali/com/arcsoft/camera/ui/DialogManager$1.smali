.class Lcom/arcsoft/camera/ui/DialogManager$1;
.super Ljava/lang/Object;
.source "DialogManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$dontShowAgain:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/DialogManager;ILandroid/widget/CheckBox;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    iput p2, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->val$dialogNumber:I

    iput-object p3, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->val$dontShowAgain:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 151
    iget-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->this$0:Lcom/arcsoft/camera/ui/DialogManager;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/DialogManager;->access$000(Lcom/arcsoft/camera/ui/DialogManager;)Landroid/app/Activity;

    move-result-object p1

    const-string p2, "CameraPref"

    const v0, 0x8000

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 152
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 153
    iget p2, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->val$dialogNumber:I

    const/16 v0, 0x9

    if-ne p2, v0, :cond_0

    const-string p2, "skipTemperatureMessage"

    goto :goto_0

    :cond_0
    const-string p2, "skipBatteryMessage"

    .line 154
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager$1;->val$dontShowAgain:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    .line 153
    invoke-interface {p1, p2, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 155
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
