.class public Lcom/arcsoft/camera/app/CameraAppUI$ToolBarSpec;
.super Ljava/lang/Object;
.source "CameraAppUI.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/app/CameraAppUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ToolBarSpec"
.end annotation


# instance fields
.field public bottomBarClickCallback:Landroid/view/View$OnClickListener;

.field public bottomBarTouchCallback:Landroid/view/View$OnTouchListener;

.field public topBarCallback:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
