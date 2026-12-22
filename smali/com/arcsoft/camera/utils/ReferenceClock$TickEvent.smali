.class Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;
.super Ljava/lang/Object;
.source "ReferenceClock.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/ReferenceClock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TickEvent"
.end annotation


# instance fields
.field private requestElapsedTime:J

.field final synthetic this$0:Lcom/arcsoft/camera/utils/ReferenceClock;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/utils/ReferenceClock;)V
    .locals 2

    .line 168
    iput-object p1, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->this$0:Lcom/arcsoft/camera/utils/ReferenceClock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 169
    iput-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->requestElapsedTime:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/utils/ReferenceClock;Lcom/arcsoft/camera/utils/ReferenceClock$1;)V
    .locals 0

    .line 163
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;-><init>(Lcom/arcsoft/camera/utils/ReferenceClock;)V

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;)J
    .locals 2

    .line 163
    iget-wide v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->requestElapsedTime:J

    return-wide v0
.end method

.method static synthetic access$102(Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;J)J
    .locals 0

    .line 163
    iput-wide p1, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->requestElapsedTime:J

    return-wide p1
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 175
    iget-object v0, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->this$0:Lcom/arcsoft/camera/utils/ReferenceClock;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/ReferenceClock;->access$200(Lcom/arcsoft/camera/utils/ReferenceClock;)Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;

    move-result-object v0

    iget-wide v1, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->requestElapsedTime:J

    invoke-interface {v0, v1, v2}, Lcom/arcsoft/camera/utils/ReferenceClock$TickCallback;->onTick(J)V

    .line 176
    iget-object p0, p0, Lcom/arcsoft/camera/utils/ReferenceClock$TickEvent;->this$0:Lcom/arcsoft/camera/utils/ReferenceClock;

    invoke-static {p0}, Lcom/arcsoft/camera/utils/ReferenceClock;->access$300(Lcom/arcsoft/camera/utils/ReferenceClock;)J

    move-result-wide v0

    invoke-static {p0, v0, v1}, Lcom/arcsoft/camera/utils/ReferenceClock;->access$400(Lcom/arcsoft/camera/utils/ReferenceClock;J)V

    return-void
.end method
