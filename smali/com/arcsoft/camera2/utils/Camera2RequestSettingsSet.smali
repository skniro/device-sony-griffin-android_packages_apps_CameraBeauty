.class public Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;
.super Ljava/lang/Object;
.source "Camera2RequestSettingsSet.java"


# static fields
.field private static final RECEIVE_NULL_KEY_STRING:Ljava/lang/String; = "Received a null key"


# instance fields
.field private final mDictionaryMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mRevisionNum:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    const-wide/16 v0, 0x0

    .line 48
    iput-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)V
    .locals 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Tried to copy null Camera2RequestSettingsSet"

    .line 62
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p1, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    .line 66
    iget-wide v0, p1, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    iput-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    return-void
.end method

.method private setRequestFieldIfNonNull(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;)V"
        }
    .end annotation

    .line 263
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 265
    invoke-virtual {p1, p2, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public contains(Landroid/hardware/camera2/CaptureRequest$Key;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;)Z"
        }
    .end annotation

    const-string v0, "Received a null key"

    .line 162
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 164
    iget-object p0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public varargs createRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/hardware/camera2/CameraAccessException;
        }
    .end annotation

    const-string v0, "Tried to create request using null CameraDevice"

    .line 238
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 241
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object p1

    .line 242
    iget-object p2, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 243
    invoke-direct {p0, p1, v0}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->setRequestFieldIfNonNull(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)V

    goto :goto_0

    .line 245
    :cond_0
    array-length p0, p3

    const/4 p2, 0x0

    :goto_1
    if-ge p2, p0, :cond_1

    aget-object v0, p3, p2

    const-string v1, "Tried to add null Surface as request target"

    .line 247
    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 249
    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 251
    :cond_1
    invoke-virtual {p1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    return-object p0
.end method

.method public get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "Received a null key"

    .line 141
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 143
    iget-object p0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getRevision()J
    .locals 2

    .line 195
    iget-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    return-wide v0
.end method

.method public matches(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)Z"
        }
    .end annotation

    .line 182
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)Z"
        }
    .end annotation

    const-string v0, "Received a null key"

    .line 88
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 91
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 94
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    iget-wide p1, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const/4 p0, 0x1

    return p0
.end method

.method public setupRequestBuilder(Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 257
    invoke-direct {p0, p1, v1}, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->setRequestFieldIfNonNull(Landroid/hardware/camera2/CaptureRequest$Builder;Landroid/hardware/camera2/CaptureRequest$Key;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public union(Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;)Z
    .locals 4

    if-eqz p1, :cond_1

    if-ne p1, p0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    iget-object p1, p1, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 215
    iget-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public unset(Landroid/hardware/camera2/CaptureRequest$Key;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "*>;)Z"
        }
    .end annotation

    const-string v0, "Received a null key"

    .line 117
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 120
    iget-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mDictionaryMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    iget-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/arcsoft/camera2/utils/Camera2RequestSettingsSet;->mRevisionNum:J

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
