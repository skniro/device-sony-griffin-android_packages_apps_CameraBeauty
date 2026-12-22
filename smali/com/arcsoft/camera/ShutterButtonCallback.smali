.class public Lcom/arcsoft/camera/ShutterButtonCallback;
.super Ljava/lang/Object;
.source "ShutterButtonCallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "ShutterButton"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ShutterButtonCallback;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ShutterButtonCallback;->mListeners:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addOnShutterButtonListener(Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/arcsoft/camera/ShutterButtonCallback;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 57
    iget-object p0, p0, Lcom/arcsoft/camera/ShutterButtonCallback;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public removeOnShutterButtonListener(Lcom/arcsoft/camera/ShutterButtonCallback$OnShutterButtonListener;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/arcsoft/camera/ShutterButtonCallback;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera/ShutterButtonCallback;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
