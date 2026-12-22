.class public Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory;
.super Ljava/lang/Object;
.source "CaptureFeedbackAnimationFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createDefaultAnimation()Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;
    .locals 2

    .line 15
    new-instance v0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$DefaultFeedbackAnimation;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimationFactory$1;)V

    return-object v0
.end method
