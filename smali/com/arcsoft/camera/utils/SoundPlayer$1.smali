.class Lcom/arcsoft/camera/utils/SoundPlayer$1;
.super Ljava/lang/Object;
.source "SoundPlayer.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/utils/SoundPlayer;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/utils/SoundPlayer;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/utils/SoundPlayer;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/arcsoft/camera/utils/SoundPlayer$1;->this$0:Lcom/arcsoft/camera/utils/SoundPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .locals 0

    return-void
.end method
