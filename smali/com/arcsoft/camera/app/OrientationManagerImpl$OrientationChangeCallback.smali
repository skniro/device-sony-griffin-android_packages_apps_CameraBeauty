.class Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;
.super Ljava/lang/Object;
.source "OrientationManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/OrientationManagerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OrientationChangeCallback"
.end annotation


# instance fields
.field private final mOnOrientationChangeListener:Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

.field private final mThreadHandler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p2, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mOnOrientationChangeListener:Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

    .line 37
    iput-object p1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mThreadHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;)Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mOnOrientationChangeListener:Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 42
    instance-of v1, p1, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    if-eqz v1, :cond_0

    .line 43
    check-cast p1, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    .line 44
    iget-object v1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mThreadHandler:Landroid/os/Handler;

    iget-object v2, p1, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mThreadHandler:Landroid/os/Handler;

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mOnOrientationChangeListener:Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

    iget-object p1, p1, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mOnOrientationChangeListener:Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 54
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object v0

    const-string v1, "hashCode"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 55
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public postOrientationChangeCallback(I)V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->mThreadHandler:Landroid/os/Handler;

    new-instance v1, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;-><init>(Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
