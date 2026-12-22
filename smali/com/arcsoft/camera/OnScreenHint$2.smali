.class Lcom/arcsoft/camera/OnScreenHint$2;
.super Ljava/lang/Object;
.source "OnScreenHint.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/OnScreenHint;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/OnScreenHint;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/OnScreenHint;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/arcsoft/camera/OnScreenHint$2;->this$0:Lcom/arcsoft/camera/OnScreenHint;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/arcsoft/camera/OnScreenHint$2;->this$0:Lcom/arcsoft/camera/OnScreenHint;

    invoke-static {p0}, Lcom/arcsoft/camera/OnScreenHint;->access$100(Lcom/arcsoft/camera/OnScreenHint;)V

    return-void
.end method
