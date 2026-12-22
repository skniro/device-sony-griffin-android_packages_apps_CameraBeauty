.class public final Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;
.super Ljava/lang/Object;
.source "CaptureLayoutHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/CaptureLayoutHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PositionConfiguration"
.end annotation


# instance fields
.field public final mPreviewAreaRect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    return-void
.end method
