.class Lcom/arcsoft/camera/PhotoUI$8;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/PhotoUI;->onMemoryInsufficient(JZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;

.field final synthetic val$freeMenory:J

.field final synthetic val$gallery:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PhotoUI;JZ)V
    .locals 0

    .line 1215
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    iput-wide p2, p0, Lcom/arcsoft/camera/PhotoUI$8;->val$freeMenory:J

    iput-boolean p4, p0, Lcom/arcsoft/camera/PhotoUI$8;->val$gallery:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1218
    iget-wide v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->val$freeMenory:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_7

    const-wide/16 v2, -0x3

    cmp-long v2, v0, v2

    if-eqz v2, :cond_7

    const-wide/16 v2, -0x2

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    long-to-double v0, v0

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr v0, v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    .line 1230
    sget-boolean v1, Lcom/arcsoft/camera/Storage;->bSDCard:Z

    const-wide v2, 0x4062c00000000000L    # 150.0

    const/4 v4, 0x0

    const-wide/high16 v5, 0x404e000000000000L    # 60.0

    const/4 v7, 0x1

    if-eqz v1, :cond_3

    int-to-double v0, v0

    cmpg-double v8, v0, v5

    if-gez v8, :cond_1

    .line 1235
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/DialogManager;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    .line 1236
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showSDCardMemoryView(Z)V

    goto :goto_1

    :cond_1
    cmpl-double v5, v0, v5

    if-lez v5, :cond_2

    cmpg-double v0, v0, v2

    if-gez v0, :cond_2

    .line 1241
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showSDCardMemoryView(Z)V

    goto :goto_0

    .line 1245
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showSDCardMemoryView(Z)V

    goto :goto_0

    :cond_3
    int-to-double v0, v0

    cmpg-double v8, v0, v5

    if-gez v8, :cond_4

    .line 1254
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showInternalMemoryView(Z)V

    .line 1255
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/DialogManager;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    goto :goto_1

    :cond_4
    cmpl-double v5, v0, v5

    if-lez v5, :cond_5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_5

    .line 1261
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showInternalMemoryView(Z)V

    goto :goto_0

    .line 1266
    :cond_5
    iget-object v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v0}, Lcom/arcsoft/camera/PhotoUI;->access$2100(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorWarningLayout;->showInternalMemoryView(Z)V

    :goto_0
    move v4, v7

    .line 1270
    :goto_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/PhotoUI$8;->val$gallery:Z

    if-eqz v0, :cond_6

    if-eqz v4, :cond_6

    .line 1272
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CameraActivity;->openGallery()V

    :cond_6
    return-void

    .line 1222
    :cond_7
    :goto_2
    sget-boolean v0, Lcom/arcsoft/camera/Storage;->bSDCard:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x5

    goto :goto_3

    :cond_8
    const/4 v0, 0x6

    .line 1223
    :goto_3
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$8;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$2000(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/ui/DialogManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/DialogManager;->showDialog(I)V

    return-void
.end method
