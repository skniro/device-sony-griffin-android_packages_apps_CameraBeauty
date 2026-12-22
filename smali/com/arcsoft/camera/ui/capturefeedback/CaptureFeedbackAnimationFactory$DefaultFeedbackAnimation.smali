.class Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;
.super Ljava/lang/Object;
.source "CaptureFeedbackAnimationFactory.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultFeedbackAnimation"
.end annotation


# static fields
.field private static final BLUE:F = 0.0f

.field private static final CONTROL_X1:F = 0.95f

.field private static final CONTROL_X2:F = 0.795f

.field private static final CONTROL_Y1:F = 0.05f

.field private static final CONTROL_Y2:F = 0.035f

.field private static final DURATION_MILLIS:J = 0xc8L

.field private static final END_ALPHA:F = 0.0f

.field private static final GREEN:F = 0.0f

.field private static final RED:F = 0.0f

.field private static final START_ALPHA:F = 1.0f


# instance fields
.field private final mInterpolator:Landroid/view/animation/Interpolator;


# direct methods
.method private constructor <init>()V
    .locals 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3f733333    # 0.95f

    const v2, 0x3d4ccccd    # 0.05f

    const v3, 0x3f4b851f    # 0.795f

    const v4, 0x3d0f5c29    # 0.035f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$1;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationCanvas;J)Z
    .locals 0

    long-to-float p2, p2

    const/high16 p3, 0x43480000    # 200.0f

    div-float/2addr p2, p3

    .line 41
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;->mInterpolator:Landroid/view/animation/Interpolator;

    invoke-interface {p0, p2}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result p0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    cmpl-float p2, p2, p3

    if-lez p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/high16 p2, -0x40800000    # -1.0f

    mul-float/2addr p0, p2

    add-float/2addr p0, p3

    const/4 p2, 0x0

    .line 45
    invoke-interface {p1, p0, p2, p2, p2}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationCanvas;->drawColor(FFFF)V

    const/4 p0, 0x1

    return p0
.end method
