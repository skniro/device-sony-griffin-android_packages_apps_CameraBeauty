.class Lcom/arcsoft/camera/PhotoUI$7;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/PhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PhotoUI;)V
    .locals 0

    .line 1159
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$7;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1162
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$7;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-virtual {v0}, Lcom/arcsoft/camera/PhotoUI;->isAutoViewShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1163
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$7;->this$0:Lcom/arcsoft/camera/PhotoUI;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
