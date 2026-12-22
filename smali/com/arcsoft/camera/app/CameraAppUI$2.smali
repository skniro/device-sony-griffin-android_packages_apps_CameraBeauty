.class Lcom/arcsoft/camera/app/CameraAppUI$2;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/CameraAppUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$2;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 360
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$2;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$802(Lcom/arcsoft/camera/app/CameraAppUI;Z)Z

    return-void
.end method
