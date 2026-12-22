.class Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "CameraAppUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/CameraAppUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/app/CameraAppUI;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;->this$0:Lcom/arcsoft/camera/app/CameraAppUI;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/app/CameraAppUI;Lcom/arcsoft/camera/app/CameraAppUI$1;)V
    .locals 0

    .line 265
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/app/CameraAppUI$MyGestureListener;-><init>(Lcom/arcsoft/camera/app/CameraAppUI;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
