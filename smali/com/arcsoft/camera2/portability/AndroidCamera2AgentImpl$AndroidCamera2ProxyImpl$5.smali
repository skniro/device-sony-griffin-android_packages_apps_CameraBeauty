.class Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$5;
.super Ljava/lang/Object;
.source "AndroidCamera2AgentImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;->abortBurstRepeating(Landroid/os/Handler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;)V
    .locals 0

    .line 2005
    iput-object p1, p0, Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl$5;->this$1:Lcom/arcsoft/camera2/portability/AndroidCamera2AgentImpl$AndroidCamera2ProxyImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 2008
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->getInstance()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->unInit()V

    return-void
.end method
