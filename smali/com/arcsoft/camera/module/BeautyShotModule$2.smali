.class Lcom/arcsoft/camera/module/BeautyShotModule$2;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Lcom/arcsoft/camera/utils/FpsStatistics$OnFpsChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V
    .locals 0

    .line 476
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFpsChanged(F)V
    .locals 3

    .line 479
    invoke-static {}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Beauty onFpsChanged: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 480
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->isShowFps()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 481
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$2;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mMyHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule$2$1;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule$2;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
