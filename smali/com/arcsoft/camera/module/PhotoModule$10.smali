.class Lcom/arcsoft/camera/module/PhotoModule$10;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule;->checkDisplayRotation()V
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

    .line 818
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$10;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 821
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$10;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-static {p0}, Lcom/arcsoft/camera/module/PhotoModule;->access$2700(Lcom/arcsoft/camera/module/PhotoModule;)V

    return-void
.end method
