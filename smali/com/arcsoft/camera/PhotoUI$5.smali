.class Lcom/arcsoft/camera/PhotoUI$5;
.super Ljava/lang/Object;
.source "PhotoUI.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/PhotoUI;->initAutoReviewLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PhotoUI;

.field final synthetic val$navigationBarHeight:I


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PhotoUI;I)V
    .locals 0

    .line 402
    iput-object p1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    iput p2, p0, Lcom/arcsoft/camera/PhotoUI$5;->val$navigationBarHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 4

    .line 405
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p1}, Lcom/arcsoft/camera/PhotoUI;->access$800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/app/AppController;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p1}, Lcom/arcsoft/camera/PhotoUI;->access$800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/app/AppController;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 408
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p1}, Lcom/arcsoft/camera/PhotoUI;->access$800(Lcom/arcsoft/camera/PhotoUI;)Lcom/arcsoft/camera/app/AppController;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    const-string v0, "default_scope"

    const-string v1, "pref_preview_ratio_front_key"

    invoke-virtual {p1, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 410
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/high16 v0, 0x42e00000    # 112.0f

    .line 414
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v0

    .line 418
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f100191

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/high16 p1, 0x43160000    # 150.0f

    .line 419
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p1

    goto :goto_0

    .line 420
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f10018e

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/high16 p1, 0x43480000    # 200.0f

    .line 421
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p1

    goto :goto_0

    .line 422
    :cond_3
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f100190

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    const p1, 0x43828000    # 261.0f

    .line 423
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p1

    goto :goto_0

    :cond_4
    move p1, v0

    .line 426
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$1000(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 427
    iput v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 428
    iput p1, v1, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 429
    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v2}, Lcom/arcsoft/camera/PhotoUI;->access$1000(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/ImageView;

    move-result-object v2

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 430
    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v2}, Lcom/arcsoft/camera/PhotoUI;->access$1000(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v1, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v1}, Lcom/arcsoft/camera/PhotoUI;->access$1100(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/RelativeLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x41c00000    # 24.0f

    .line 433
    iget-object v3, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v3}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v2

    add-int/2addr v0, v2

    .line 434
    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int/2addr p1, v2

    .line 435
    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 436
    invoke-static {}, Lcom/arcsoft/camera/ui/UIGlobalDef;->getScreenSize()Lcom/arcsoft/camera/utils/Size;

    move-result-object p1

    iget p1, p1, Lcom/arcsoft/camera/utils/Size;->width:I

    iget v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int/2addr p1, v0

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/16 p1, 0x50

    .line 437
    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 438
    iget p1, p0, Lcom/arcsoft/camera/PhotoUI$5;->val$navigationBarHeight:I

    const/high16 v0, 0x41400000    # 12.0f

    iget-object v2, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {v2}, Lcom/arcsoft/camera/PhotoUI;->access$900(Lcom/arcsoft/camera/PhotoUI;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 439
    iget-object p0, p0, Lcom/arcsoft/camera/PhotoUI$5;->this$0:Lcom/arcsoft/camera/PhotoUI;

    invoke-static {p0}, Lcom/arcsoft/camera/PhotoUI;->access$1100(Lcom/arcsoft/camera/PhotoUI;)Landroid/widget/RelativeLayout;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    :goto_1
    return-void
.end method
