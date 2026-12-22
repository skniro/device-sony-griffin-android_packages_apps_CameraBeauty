.class Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TopBarClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-boolean v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mPaused:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraProvider()Lcom/arcsoft/camera/app/CameraProvider;

    move-result-object v0

    invoke-interface {v0}, Lcom/arcsoft/camera/app/CameraProvider;->waitingForCamera()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09006b

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 216
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p1}, Lcom/arcsoft/camera/module/VideoModule;->closePage()V

    .line 218
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$TopBarClickListener;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/VideoModule;->access$100(Lcom/arcsoft/camera/module/VideoModule;)V

    :cond_2
    :goto_0
    return-void
.end method
