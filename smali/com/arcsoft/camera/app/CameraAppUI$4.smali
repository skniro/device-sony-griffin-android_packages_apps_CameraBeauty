.class Lcom/arcsoft/camera/app/CameraAppUI$4;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/app/CameraAppUI;->prepareModuleUI()V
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

    .line 510
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$4;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewAspectRatioChanged(F)V
    .locals 0

    .line 513
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$4;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$1000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/BottomBar;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->requestLayout()V

    return-void
.end method
