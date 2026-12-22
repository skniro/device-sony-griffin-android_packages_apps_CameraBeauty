.class Lcom/arcsoft/camera/app/CameraAppUI$5;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->setShutterButtonState(Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;

.field final synthetic val$state:Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V
    .locals 0

    .line 876
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$5;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    iput-object p2, p0, Lcom/arcsoft/camera/app/CameraAppUI$5;->val$state:Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 879
    iget-object v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$5;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$5;->val$state:Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonState(Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V

    return-void
.end method
