.class public Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;
.super Ljava/lang/Object;
.source "NamedImages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/NamedImages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NamedEntity"
.end annotation


# instance fields
.field id:I

.field mDate:J

.field final synthetic this$0:Lcom/arcsoft/camera/utils/NamedImages;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/utils/NamedImages;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->this$0:Lcom/arcsoft/camera/utils/NamedImages;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDate()J
    .locals 2

    .line 109
    iget-wide v0, p0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->mDate:J

    return-wide v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 0

    .line 106
    iget-object p0, p0, Lcom/arcsoft/camera/utils/NamedImages$NamedEntity;->title:Ljava/lang/String;

    return-object p0
.end method
