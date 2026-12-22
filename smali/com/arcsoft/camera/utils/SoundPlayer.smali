.class public Lcom/arcsoft/camera/utils/SoundPlayer;
.super Ljava/lang/Object;
.source "SoundPlayer.java"


# static fields
.field private static final ID_NOT_LOADED:I = 0x0

.field private static final ID_NOT_PLAYED:I = 0x0

.field private static final NUM_SOUND_STREAMS:I = 0x1

.field public static final SELF_TIMER_10SEC_SOUND:I = 0x2

.field public static final SELF_TIMER_3SEC_SOUND:I = 0x3

.field public static final SHUTTER_SOUND:I = 0x1

.field private static final SOUND_POOL_LOAD_PRIORITY:I = 0x1

.field public static final VIDEO_RECORD_SOUND:I

.field private static mSingleton:Lcom/arcsoft/camera/utils/SoundPlayer;


# instance fields
.field private mActionSound:Landroid/media/MediaActionSound;

.field private mContext:Landroid/content/Context;

.field private mPlayer:Landroid/media/MediaPlayer;

.field private mSoundId:I

.field private mSoundPool:Landroid/media/SoundPool;

.field private mSoundPoolMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPoolMap:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    .line 52
    invoke-static {}, Lcom/arcsoft/camera/app/CameraApp;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mContext:Landroid/content/Context;

    .line 53
    new-instance v0, Landroid/media/SoundPool$Builder;

    invoke-direct {v0}, Landroid/media/SoundPool$Builder;-><init>()V

    const/4 v1, 0x1

    .line 54
    invoke-virtual {v0, v1}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    move-result-object v0

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v3, 0xd

    .line 56
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 57
    invoke-virtual {v2, v1}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    const/4 v3, 0x4

    .line 58
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 59
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    .line 55
    invoke-virtual {v0, v2}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    .line 64
    iget-object v2, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mContext:Landroid/content/Context;

    const v3, 0x7f0f0003

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    .line 65
    iget-object v2, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    iget-object v2, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mContext:Landroid/content/Context;

    const v3, 0x7f0f0001

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    .line 68
    iget-object v2, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPoolMap:Ljava/util/HashMap;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    iget-object v2, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mContext:Landroid/content/Context;

    const v3, 0x7f0f0002

    invoke-virtual {v0, v2, v3, v1}, Landroid/media/SoundPool;->load(Landroid/content/Context;II)I

    move-result v0

    .line 71
    iget-object v1, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPoolMap:Ljava/util/HashMap;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    new-instance v1, Lcom/arcsoft/camera/utils/SoundPlayer$1;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/utils/SoundPlayer$1;-><init>(Lcom/arcsoft/camera/utils/SoundPlayer;)V

    invoke-virtual {v0, v1}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    return-void
.end method

.method public static declared-synchronized getInstance()Lcom/arcsoft/camera/utils/SoundPlayer;
    .locals 2

    const-class v0, Lcom/arcsoft/camera/utils/SoundPlayer;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lcom/arcsoft/camera/utils/SoundPlayer;->mSingleton:Lcom/arcsoft/camera/utils/SoundPlayer;

    if-nez v1, :cond_0

    .line 44
    new-instance v1, Lcom/arcsoft/camera/utils/SoundPlayer;

    invoke-direct {v1}, Lcom/arcsoft/camera/utils/SoundPlayer;-><init>()V

    sput-object v1, Lcom/arcsoft/camera/utils/SoundPlayer;->mSingleton:Lcom/arcsoft/camera/utils/SoundPlayer;

    .line 47
    :cond_0
    sget-object v1, Lcom/arcsoft/camera/utils/SoundPlayer;->mSingleton:Lcom/arcsoft/camera/utils/SoundPlayer;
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
.method public play(I)V
    .locals 7

    .line 83
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPoolMap:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 84
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual/range {v0 .. v6}, Landroid/media/SoundPool;->play(IFFIIF)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundId:I

    return-void
.end method

.method public release()V
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    invoke-virtual {p0}, Landroid/media/SoundPool;->release()V

    const/4 p0, 0x0

    .line 93
    sput-object p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSingleton:Lcom/arcsoft/camera/utils/SoundPlayer;

    return-void
.end method

.method public stop()V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundPool:Landroid/media/SoundPool;

    iget p0, p0, Lcom/arcsoft/camera/utils/SoundPlayer;->mSoundId:I

    invoke-virtual {v0, p0}, Landroid/media/SoundPool;->stop(I)V

    return-void
.end method
