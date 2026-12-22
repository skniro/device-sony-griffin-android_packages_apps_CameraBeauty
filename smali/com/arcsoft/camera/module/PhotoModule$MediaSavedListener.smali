.class Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MediaSavedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaSaved(Landroid/net/Uri;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 302
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener$1;-><init>(Lcom/arcsoft/camera/module/PhotoModule$MediaSavedListener;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
