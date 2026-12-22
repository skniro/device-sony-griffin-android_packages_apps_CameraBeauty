.class Lcom/arcsoft/camera/app/CameraAppUI$1;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

    .line 123
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$1;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 11

    move-object v0, p0

    .line 126
    iget-object v1, v0, Lcom/arcsoft/camera/app/CameraAppUI$1;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v1}, Lcom/arcsoft/camera/app/CameraAppUI;->access$000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/PreviewStatusListener;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 127
    iget-object v0, v0, Lcom/arcsoft/camera/app/CameraAppUI$1;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$000(Lcom/arcsoft/camera/app/CameraAppUI;)Lcom/arcsoft/camera/ui/PreviewStatusListener;

    move-result-object v1

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-interface/range {v1 .. v10}, Lcom/arcsoft/camera/ui/PreviewStatusListener;->onPreviewLayoutChanged(Landroid/view/View;IIIIIIII)V

    :cond_0
    return-void
.end method
