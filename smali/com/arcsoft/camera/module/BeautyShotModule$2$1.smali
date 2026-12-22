.class Lcom/arcsoft/camera/module/BeautyShotModule$2$1;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule$2;->onFpsChanged(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/module/BeautyShotModule$2;

.field final synthetic val$fps:F


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule$2;F)V
    .locals 0

    .line 481
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$2;

    iput p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;->val$fps:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 484
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$2;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule$2;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBenchmarkView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 485
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;->this$1:Lcom/arcsoft/camera/module/BeautyShotModule$2;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule$2;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBenchmarkView()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;->val$fps:F

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " fps"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
