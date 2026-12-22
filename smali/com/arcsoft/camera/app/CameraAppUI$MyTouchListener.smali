.class Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;
.super Ljava/lang/Object;
.source "CameraAppUI.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/CameraAppUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyTouchListener"
.end annotation


# instance fields
.field private mIsScaleStarted:Z

.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 251
    iput-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->mIsScaleStarted:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/app/CameraAppUI$1;)V
    .locals 0

    .line 250
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 255
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 256
    iput-boolean v1, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->mIsScaleStarted:Z

    goto :goto_0

    .line 257
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x5

    if-ne p1, v2, :cond_1

    .line 258
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->mIsScaleStarted:Z

    .line 260
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->mIsScaleStarted:Z

    if-nez p1, :cond_2

    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyTouchListener;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-static {p0}, Lcom/arcsoft/camera/app/CameraAppUI;->access$200(Lcom/arcsoft/camera/app/CameraAppUI;)Landroid/view/GestureDetector;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    return v0
.end method
