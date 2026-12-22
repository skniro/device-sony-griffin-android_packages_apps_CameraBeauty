.class Lcom/arcsoft/camera/module/VideoModule$8;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/VideoModule;->onVideoPreviewStarted()V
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

    .line 902
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$8;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 904
    iget-object p0, p0, Lcom/arcsoft/camera/module/VideoModule$8;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/VideoModule;->onShutterButtonClick()V

    return-void
.end method
