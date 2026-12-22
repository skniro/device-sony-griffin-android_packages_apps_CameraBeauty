.class public Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;
.super Ljava/lang/Object;
.source "MediaManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/MediaManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MediaItem"
.end annotation


# instance fields
.field private date:J

.field private duration:J

.field private fullpath:Ljava/lang/String;

.field private height:I

.field private id:J

.field private isVideo:Z

.field private isfromcamera:Z

.field private mimetype:Ljava/lang/String;

.field private modifiedTime:J

.field private name:Ljava/lang/String;

.field private orientation:I

.field private resolution:Ljava/lang/String;

.field private size:J

.field private tag:Ljava/lang/String;

.field private type:I

.field private uri:Landroid/net/Uri;

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->id:J

    return-wide p1
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->fullpath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->height:I

    return p0
.end method

.method static synthetic access$1002(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->height:I

    return p1
.end method

.method static synthetic access$102(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->fullpath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->mimetype:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Landroid/net/Uri;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->uri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->uri:Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Z
    .locals 0

    .line 56
    iget-boolean p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->isVideo:Z

    return p0
.end method

.method static synthetic access$1302(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->isVideo:Z

    return p1
.end method

.method static synthetic access$1402(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->duration:J

    return-wide p1
.end method

.method static synthetic access$1502(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->tag:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->orientation:I

    return p0
.end method

.method static synthetic access$1602(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->orientation:I

    return p1
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->size:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->size:J

    return-wide p1
.end method

.method static synthetic access$302(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->date:J

    return-wide p1
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->modifiedTime:J

    return-wide v0
.end method

.method static synthetic access$402(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;J)J
    .locals 0

    .line 56
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->modifiedTime:J

    return-wide p1
.end method

.method static synthetic access$502(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Z)Z
    .locals 0

    .line 56
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->isfromcamera:Z

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->type:I

    return p0
.end method

.method static synthetic access$702(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->type:I

    return p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->resolution:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->resolution:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;)I
    .locals 0

    .line 56
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->width:I

    return p0
.end method

.method static synthetic access$902(Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;I)I
    .locals 0

    .line 56
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->width:I

    return p1
.end method


# virtual methods
.method public getUri()Landroid/net/Uri;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/arcsoft/camera/systemmgr/MediaManager$MediaItem;->uri:Landroid/net/Uri;

    return-object p0
.end method
