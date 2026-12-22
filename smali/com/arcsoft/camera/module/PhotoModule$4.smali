.class Lcom/arcsoft/camera/module/PhotoModule$4;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 356
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$4;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 359
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$4;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-virtual {p0}, Lcom/arcsoft/camera/module/PhotoModule;->onShutterButtonClick()V

    return-void
.end method
