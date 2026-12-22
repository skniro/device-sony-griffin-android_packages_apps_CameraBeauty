.class public Lcom/arcsoft/camera/ui/SwitchButton;
.super Landroid/widget/ImageView;
.source "SwitchButton.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;
    }
.end annotation


# instance fields
.field protected mChangedListener:Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;

.field protected mOffResId:I

.field protected mOnResId:I

.field mbOn:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 18
    invoke-virtual {p0, p0}, Lcom/arcsoft/camera/ui/SwitchButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    invoke-virtual {p0, p0}, Lcom/arcsoft/camera/ui/SwitchButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    invoke-virtual {p0, p0}, Lcom/arcsoft/camera/ui/SwitchButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public init(IIZLcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;)V
    .locals 0

    .line 32
    iput p1, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mOnResId:I

    .line 33
    iput p2, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mOffResId:I

    .line 34
    iput-object p4, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mChangedListener:Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;

    .line 35
    iput-boolean p3, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    .line 36
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButton;->refreshImage()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 58
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    .line 59
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButton;->refreshImage()V

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mChangedListener:Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;

    if-eqz v0, :cond_0

    .line 61
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    invoke-interface {v0, p1, p0}, Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;->onSwitchChanged(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method protected refreshImage()V
    .locals 1

    .line 49
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    if-eqz v0, :cond_0

    .line 50
    iget v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mOnResId:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButton;->setImageResource(I)V

    goto :goto_0

    .line 52
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mOffResId:I

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/SwitchButton;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method public setSwitch(Z)V
    .locals 0

    .line 40
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/SwitchButton;->mbOn:Z

    .line 41
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SwitchButton;->refreshImage()V

    return-void
.end method
