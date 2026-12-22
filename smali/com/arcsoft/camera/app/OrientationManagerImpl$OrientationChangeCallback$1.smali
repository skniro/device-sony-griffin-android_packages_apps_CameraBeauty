.class Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;
.super Ljava/lang/Object;
.source "OrientationManagerImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->postOrientationChangeCallback(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

.field final synthetic val$orientation:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;I)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;->this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    iput p2, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;->val$orientation:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;->this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    invoke-static {v0}, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->access$100(Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;)Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback$1;->val$orientation:I

    invoke-interface {v0, p0}, Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;->onOrientationChanged(I)V

    return-void
.end method
