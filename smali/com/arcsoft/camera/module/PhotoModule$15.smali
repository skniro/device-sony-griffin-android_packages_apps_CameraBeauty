.class Lcom/arcsoft/camera/module/PhotoModule$15;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->dumpKpiLog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;

.field final synthetic val$bShow:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;Z)V
    .locals 0

    .line 3422
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$15;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iput-boolean p2, p0, Lcom/arcsoft/camera/module/PhotoModule$15;->val$bShow:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3425
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$15;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mCameraAppUI:Lcom/arcsoft/camera/app/CameraAppUI;

    iget-boolean p0, p0, Lcom/arcsoft/camera/module/PhotoModule$15;->val$bShow:Z

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/app/CameraAppUI;->showBenchmarkView(Z)V

    return-void
.end method
