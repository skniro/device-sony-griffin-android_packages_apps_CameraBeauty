.class Lcom/arcsoft/camera/module/BeautyShotModule$7;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 989
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$7;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 992
    iget-object v0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$7;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/BeautyShotModule;->mPhotoUI:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/PhotoUI;->setProcessBarVisibility(I)V

    .line 993
    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule$7;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/BeautyShotModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->clearFocusUI()V

    return-void
.end method
