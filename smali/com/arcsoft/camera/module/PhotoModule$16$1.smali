.class Lcom/arcsoft/camera/module/PhotoModule$16$1;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/PhotoModule$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/arcsoft/camera/module/PhotoModule$16;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule$16;)V
    .locals 0

    .line 3742
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$16$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3745
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$16$1;->this$1:Lcom/arcsoft/camera/module/PhotoModule$16;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$16;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mActivity:Landroid/app/Activity;

    const-string v0, "Decode file is finished. You can start capture now."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
