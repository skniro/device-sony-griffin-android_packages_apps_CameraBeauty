.class public Lcom/arcsoft/camera/utils/NamedImages;
.super Ljava/lang/Object;
.source "NamedImages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field final mNameEntityQueue:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 8
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "NamedImages"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/utils/NamedImages;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 94
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 95
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {p0}, Ljava/util/Vector;->clear()V

    .line 96
    sget-object p0, Lcom/arcsoft/camera/utils/NamedImages;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "clear ---"

    invoke-static {p0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 98
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getNameEntityById(I)Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 80
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    .line 81
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 82
    iget-object v2, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {v2, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    .line 83
    iget v3, v2, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->id:I

    if-ne p1, v3, :cond_0

    .line 84
    monitor-exit v0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 88
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getNextNameEntity()Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;
    .locals 2

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 72
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/Vector;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    monitor-exit v0

    return-object p0

    .line 74
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public nameNewImage(J)V
    .locals 2

    .line 39
    sget-object v0, Lcom/arcsoft/camera/utils/NamedImages;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, " nameNewImage ---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 40
    new-instance v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;-><init>(Lcom/arcsoft/camera/utils/NamedImages;)V

    .line 41
    invoke-static {p1, p2}, Lcom/arcsoft/camera/utils/CameraUtils;->createJpegName(J)Ljava/lang/String;

    move-result-object v1

    .line 42
    iput-object v1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->title:Ljava/lang/String;

    const/4 v1, 0x0

    .line 43
    iput v1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->id:I

    .line 44
    iput-wide p1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->mDate:J

    .line 45
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public nameNewImage(JI)V
    .locals 2

    .line 60
    sget-object v0, Lcom/arcsoft/camera/utils/NamedImages;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, " nameNewImage ---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 61
    new-instance v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;-><init>(Lcom/arcsoft/camera/utils/NamedImages;)V

    .line 62
    invoke-static {p1, p2}, Lcom/arcsoft/camera/utils/CameraUtils;->createJpegName(J)Ljava/lang/String;

    move-result-object v1

    .line 63
    iput-object v1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->title:Ljava/lang/String;

    .line 64
    iput p3, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->id:I

    .line 65
    iput-wide p1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->mDate:J

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public nameNewImage(JLjava/lang/String;)V
    .locals 3

    .line 49
    sget-object v0, Lcom/arcsoft/camera/utils/NamedImages;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, " nameNewImage ---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 50
    new-instance v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;-><init>(Lcom/arcsoft/camera/utils/NamedImages;)V

    .line 51
    invoke-static {p1, p2}, Lcom/arcsoft/camera/utils/CameraUtils;->createJpegName(J)Ljava/lang/String;

    move-result-object v1

    .line 52
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->title:Ljava/lang/String;

    const/4 p3, 0x0

    .line 53
    iput p3, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->id:I

    .line 54
    iput-wide p1, v0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->mDate:J

    .line 55
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages;->mNameEntityQueue:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method
