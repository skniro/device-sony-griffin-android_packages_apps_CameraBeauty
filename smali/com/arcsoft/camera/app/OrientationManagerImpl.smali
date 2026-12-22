.class public Lcom/arcsoft/camera/app/OrientationManagerImpl;
.super Ljava/lang/Object;
.source "OrientationManagerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/app/OrientationManager;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;,
        Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final ORIENTATION_HYSTERESIS:I = 0x5


# instance fields
.field private final mArcActivity:Landroid/app/Activity;

.field private mCurrentOrientaiton:I

.field private mLockedOrientation:Z

.field private final mOrientationChangeCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mOrientationEventListener:Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;

.field private mOrientationPaused:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "OrientMgrImpl"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationPaused:Z

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationChangeCallbacks:Ljava/util/List;

    .line 69
    iput-object p1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    .line 70
    new-instance v0, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;-><init>(Lcom/arcsoft/camera/app/OrientationManagerImpl;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationEventListener:Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 17
    sget-object v0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/app/OrientationManagerImpl;)Ljava/util/List;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationChangeCallbacks:Ljava/util/List;

    return-object p0
.end method

.method private getCurrentScreenOrientation()I
    .locals 5

    .line 131
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->getDisplayRotation()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0xb4

    if-ge v0, v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    .line 133
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x2

    if-ne p0, v4, :cond_2

    if-eqz v3, :cond_1

    return v1

    :cond_1
    const/16 p0, 0x8

    return p0

    :cond_2
    const/16 p0, 0x5a

    if-eq v0, p0, :cond_3

    const/16 p0, 0x10e

    if-ne v0, p0, :cond_4

    :cond_3
    xor-int/lit8 v3, v3, 0x1

    :cond_4
    if-eqz v3, :cond_5

    return v2

    :cond_5
    const/16 p0, 0x9

    return p0
.end method

.method private static getDisplayRotation(Landroid/app/Activity;)I
    .locals 1

    .line 180
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 p0, 0x10e

    return p0

    :cond_1
    const/16 p0, 0xb4

    return p0

    :cond_2
    const/16 p0, 0x5a

    return p0
.end method


# virtual methods
.method public addOnOrientationChangeListener(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V
    .locals 1

    .line 99
    new-instance v0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    invoke-direct {v0, p1, p2}, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V

    .line 100
    iget-object p1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationChangeCallbacks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 103
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationChangeCallbacks:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public getDisplayRotation()I
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    invoke-static {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->getDisplayRotation(Landroid/app/Activity;)I

    move-result p0

    return p0
.end method

.method public isOrientationLocked()Z
    .locals 0

    .line 153
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    return p0
.end method

.method public isPause()Z
    .locals 0

    .line 74
    iget-boolean p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationPaused:Z

    return p0
.end method

.method public lockOrientation()V
    .locals 2

    .line 118
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    if-eqz v0, :cond_0

    return-void

    .line 120
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "lockOrientation"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mCurrentOrientaiton:I

    const/16 v0, 0xe

    .line 123
    sget-boolean v1, Lcom/arcsoft/camera/utils/ApiHelper;->PARAM_HAS_ORIENTATION_LOCK:Z

    if-nez v1, :cond_1

    .line 124
    invoke-direct {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl;->getCurrentScreenOrientation()I

    move-result v0

    .line 126
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    return-void
.end method

.method public pause()V
    .locals 1

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationPaused:Z

    .line 79
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationEventListener:Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;->disable()V

    return-void
.end method

.method public removeOnOrientationChangeListener(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V
    .locals 1

    .line 91
    new-instance v0, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;

    invoke-direct {v0, p1, p2}, Lcom/arcsoft/camera/app/OrientationManagerImpl$OrientationChangeCallback;-><init>(Landroid/os/Handler;Lcom/arcsoft/camera/app/OrientationManager$OnOrientationChangeListener;)V

    .line 92
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationChangeCallbacks:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 93
    sget-object p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Removing non-existing listener."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public resume()V
    .locals 1

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationPaused:Z

    .line 86
    iget-object p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mOrientationEventListener:Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;

    invoke-virtual {p0}, Lcom/arcsoft/camera/app/OrientationManagerImpl$MyOrientationEventListener;->enable()V

    return-void
.end method

.method public unlockOrientation()V
    .locals 2

    .line 109
    iget-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mLockedOrientation:Z

    .line 112
    sget-object v0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "unlock orientation"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 113
    iget-object v0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mArcActivity:Landroid/app/Activity;

    iget p0, p0, Lcom/arcsoft/camera/app/OrientationManagerImpl;->mCurrentOrientaiton:I

    invoke-virtual {v0, p0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-void
.end method
