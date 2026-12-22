.class Lcom/arcsoft/camera/module/VideoModule$9;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/VideoModule;->unInit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 1754
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$9;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1757
    iget-object v0, p0, Lcom/arcsoft/camera/module/VideoModule$9;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    invoke-virtual {v0}, Landroid/media/MediaActionSound;->release()V

    .line 1758
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$9;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/arcsoft/camera/module/VideoModule;->mNoisemaker:Landroid/media/MediaActionSound;

    return-void
.end method
