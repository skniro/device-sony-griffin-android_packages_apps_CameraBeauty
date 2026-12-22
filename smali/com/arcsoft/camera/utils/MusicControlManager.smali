.class public Lcom/arcsoft/camera/utils/MusicControlManager;
.super Ljava/lang/Object;
.source "MusicControlManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;
    }
.end annotation


# static fields
.field private static mSingleton:Lcom/arcsoft/camera/utils/MusicControlManager;


# instance fields
.field private final TAG:Ljava/lang/String;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mContext:Landroid/content/Context;

.field private mListener:Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "MusicControlManager"

    .line 16
    iput-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->TAG:Ljava/lang/String;

    .line 36
    invoke-static {}, Lcom/arcsoft/camera/app/CameraApp;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    .line 37
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mAudioManager:Landroid/media/AudioManager;

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/utils/MusicControlManager;)Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mListener:Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcom/arcsoft/camera/utils/MusicControlManager;
    .locals 2

    const-class v0, Lcom/arcsoft/camera/utils/MusicControlManager;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v1, Lcom/arcsoft/camera/utils/MusicControlManager;->mSingleton:Lcom/arcsoft/camera/utils/MusicControlManager;

    if-nez v1, :cond_0

    .line 28
    new-instance v1, Lcom/arcsoft/camera/utils/MusicControlManager;

    invoke-direct {v1}, Lcom/arcsoft/camera/utils/MusicControlManager;-><init>()V

    sput-object v1, Lcom/arcsoft/camera/utils/MusicControlManager;->mSingleton:Lcom/arcsoft/camera/utils/MusicControlManager;

    .line 31
    :cond_0
    sget-object v1, Lcom/arcsoft/camera/utils/MusicControlManager;->mSingleton:Lcom/arcsoft/camera/utils/MusicControlManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public abandonAudioFocus()V
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mListener:Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    if-eqz v0, :cond_0

    .line 44
    iget-object v1, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mListener:Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    :cond_0
    return-void
.end method

.method public requestAudioFocus()V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 53
    new-instance v0, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;-><init>(Lcom/arcsoft/camera/utils/MusicControlManager;Lcom/arcsoft/camera/utils/MusicControlManager$1;)V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mListener:Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    .line 55
    iget-object p0, p0, Lcom/arcsoft/camera/utils/MusicControlManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x3

    const/4 v2, 0x2

    invoke-virtual {p0, v0, v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    :cond_0
    return-void
.end method
