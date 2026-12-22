.class public Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;
.super Lcom/arcsoft/camera/ui/SwitchButton;
.source "SwitchButtonForFrontAngel.java"


# instance fields
.field private currentOrientation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/SwitchButton;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->currentOrientation:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/ui/SwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->currentOrientation:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/arcsoft/camera/ui/SwitchButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->currentOrientation:I

    return-void
.end method


# virtual methods
.method protected refreshImage()V
    .locals 3

    .line 34
    iget v0, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->currentOrientation:I

    const v1, 0x7f10005e

    const v2, 0x7f100081

    if-nez v0, :cond_1

    .line 35
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->mbOn:Z

    if-eqz v0, :cond_0

    .line 36
    iget v0, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->mOnResId:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setImageResource(I)V

    .line 37
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 39
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->mOffResId:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setImageResource(I)V

    .line 40
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 43
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->mbOn:Z

    if-eqz v0, :cond_2

    const v0, 0x7f080093

    .line 44
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setImageResource(I)V

    .line 45
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_2
    const v0, 0x7f080091

    .line 47
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setImageResource(I)V

    .line 48
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public rotateFrontAngel(I)V
    .locals 0

    .line 28
    iput p1, p0, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->currentOrientation:I

    .line 29
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->refreshImage()V

    return-void
.end method
