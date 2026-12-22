.class Lcom/arcsoft/camera/CameraActivity$1;
.super Ljava/lang/Object;
.source "CameraActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 85
    iput-object p1, p0, Lcom/arcsoft/camera/CameraActivity$1;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 88
    iget-object p0, p0, Lcom/arcsoft/camera/CameraActivity$1;->this$0:Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x701

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method
