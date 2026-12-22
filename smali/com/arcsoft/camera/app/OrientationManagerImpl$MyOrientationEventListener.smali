.class Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;
.super Landroid/view/OrientationEventListener;
.source "OrientationManagerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/OrientationManagerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyOrientationEventListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/app/OrientationManagerImpl;Landroid/content/Context;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;->this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    .line 159
    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;->this$0:Lcom/arcsoft/camera/app/OrientationManagerImpl;

    invoke-static {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->access$200(Lcom/arcsoft/camera/app/OrientationManagerImpl;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    .line 168
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;->postOrientationChangeCallback(I)V

    goto :goto_0

    :cond_1
    return-void
.end method
