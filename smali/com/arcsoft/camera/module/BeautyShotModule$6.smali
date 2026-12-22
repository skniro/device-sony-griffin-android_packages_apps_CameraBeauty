.class Lcom/arcsoft/camera/module/BeautyShotModule$6;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;->doDumpKpi(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

.field final synthetic val$beautyInfo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;Ljava/lang/String;)V
    .locals 0

    .line 942
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$6;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iput-object p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$6;->val$beautyInfo:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 945
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$6;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBenchmarkView()Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 946
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$6;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getBenchmarkView()Landroid/widget/TextView;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$6;->val$beautyInfo:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
