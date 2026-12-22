.class Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$ThreadFactoryImpl;
.super Ljava/lang/Object;
.source "CaptureFeedbackView.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThreadFactoryImpl"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$ThreadFactoryImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 197
    new-instance p0, Ljava/lang/Thread;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    const/16 p1, 0xa

    .line 198
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setPriority(I)V

    return-object p0
.end method
