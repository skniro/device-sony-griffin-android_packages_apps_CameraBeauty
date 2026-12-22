.class Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$Factory;
.super Ljava/lang/Object;
.source "PreviewBufferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Factory"
.end annotation


# static fields
.field private static final instance:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 65
    new-instance v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V

    sput-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$Factory;->instance:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
    .locals 1

    .line 64
    sget-object v0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$Factory;->instance:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    return-object v0
.end method
