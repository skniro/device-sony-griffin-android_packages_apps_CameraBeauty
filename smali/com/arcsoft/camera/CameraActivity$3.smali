.class Lcom/arcsoft/camera/CameraActivity$3;
.super Landroid/content/BroadcastReceiver;
.source "CameraActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CameraActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/CameraActivity;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/CameraActivity;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$3;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$3;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->finish()V

    return-void
.end method
