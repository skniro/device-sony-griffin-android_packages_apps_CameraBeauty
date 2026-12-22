.class Lcom/arcsoft/camera/app/CameraApp$1;
.super Ljava/lang/Object;
.source "CameraApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraApp;->loadRes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraApp;

.field final synthetic val$cl:Ljava/lang/ClassLoader;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraApp;Ljava/lang/ClassLoader;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraApp$1;->this$0:Lcom/arcsoft/camera/app/CameraApp;

    iput-object p2, p0, Lcom/arcsoft/camera/app/CameraApp$1;->val$cl:Ljava/lang/ClassLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraApp$1;->this$0:Lcom/arcsoft/camera/app/CameraApp;

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraApp$1;->val$cl:Ljava/lang/ClassLoader;

    const-string v1, "data.zip"

    invoke-static {v0, p0, v1}, Lcom/arcsoft/camera/app/CameraApp;->access$000(Lcom/arcsoft/camera/app/CameraApp;Ljava/lang/ClassLoader;Ljava/lang/String;)V

    return-void
.end method
