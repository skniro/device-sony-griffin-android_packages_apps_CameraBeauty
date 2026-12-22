.class final Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;
.super Ljava/lang/Object;
.source "BeautyShotModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$ArcCameraAutoPreviewDataCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/BeautyShotModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "AutoPreviewCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/BeautyShotModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/BeautyShotModule;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoPreview([BLcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 1

    .line 134
    invoke-static {}, Lcom/arcsoft/camera/module/BeautyShotModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p2

    const-string v0, "onAutoPreview <----"

    invoke-static {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 135
    iget-object p2, p0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;->this$0:Lcom/arcsoft/camera/module/BeautyShotModule;

    iget-boolean p2, p2, Lcom/arcsoft/camera/module/BeautyShotModule;->mPaused:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 139
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback$1;-><init>(Lcom/arcsoft/camera/module/BeautyShotModule$AutoPreviewCallback;[B)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 162
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method
