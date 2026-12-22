.class Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;
.super Lcom/arcsoft/camera/PhotoUI$DecodeTask;
.source "PhotoUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/PhotoUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecodeImageForReview"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/PhotoUI;[BIZ)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->this$0:Lcom/arcsoft/camera/PhotoUI;

    .line 212
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/arcsoft/camera/PhotoUI$DecodeTask;-><init>(Lcom/arcsoft/camera/PhotoUI;[BIZ)V

    .line 213
    invoke-static {p1, p3}, Lcom/arcsoft/camera/PhotoUI;->access$502(Lcom/arcsoft/camera/PhotoUI;I)I

    return-void
.end method


# virtual methods
.method protected onPostExecute(Landroid/graphics/Bitmap;)V
    .locals 2

    .line 218
    invoke-virtual {p0}, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/PhotoUI;->access$602(Lcom/arcsoft/camera/PhotoUI;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 222
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->this$0:Lcom/arcsoft/camera/PhotoUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/arcsoft/camera/PhotoUI;->updateIntentReview(ZLandroid/graphics/Bitmap;)V

    .line 223
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->this$0:Lcom/arcsoft/camera/PhotoUI;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/arcsoft/camera/PhotoUI;->access$702(Lcom/arcsoft/camera/PhotoUI;Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;)Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 210
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/PhotoUI$DecodeImageForReview;->onPostExecute(Landroid/graphics/Bitmap;)V

    return-void
.end method
