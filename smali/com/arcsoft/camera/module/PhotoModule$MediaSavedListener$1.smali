.class Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;Landroid/net/Uri;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

    iput-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 305
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/module/PhotoModule;->onImageSaved(Landroid/net/Uri;)V

    .line 306
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->getMediaUriManager()Lcom/arcsoft/camera/systemmgr/MediaUriManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 308
    iget-object v1, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v1, v1, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;->val$uri:Landroid/net/Uri;

    invoke-static {v1, p0}, Lcom/arcsoft/camera/utils/JUtils;->getPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/systemmgr/MediaUriManager;->addPath(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
