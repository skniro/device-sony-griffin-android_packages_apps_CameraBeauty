.class Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;
.super Ljava/lang/Object;
.source "MusicControlManager.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/MusicControlManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioFocusChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/utils/MusicControlManager;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/utils/MusicControlManager;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;->this$0:Lcom/arcsoft/camera/utils/MusicControlManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/utils/MusicControlManager;Lcom/arcsoft/camera/utils/MusicControlManager$1;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;-><init>(Lcom/arcsoft/camera/utils/MusicControlManager;)V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 0

    .line 66
    iget-object p1, p0, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;->this$0:Lcom/arcsoft/camera/utils/MusicControlManager;

    invoke-static {p1}, Lcom/arcsoft/camera/utils/MusicControlManager;->access$100(Lcom/arcsoft/camera/utils/MusicControlManager;)Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 68
    iget-object p0, p0, Lcom/arcsoft/camera/utils/MusicControlManager$AudioFocusChangeListener;->this$0:Lcom/arcsoft/camera/utils/MusicControlManager;

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/MusicControlManager;->abandonAudioFocus()V

    :cond_0
    return-void
.end method
