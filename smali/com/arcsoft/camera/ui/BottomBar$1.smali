.class Lcom/arcsoft/camera/ui/BottomBar$1;
.super Ljava/lang/Object;
.source "BottomBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/BottomBar;->setGalleryButtonEnabled(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/BottomBar;

.field final synthetic val$enabled:Z


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/BottomBar;Z)V
    .locals 0

    .line 525
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar$1;->this$0:Lcom/arcsoft/camera/ui/BottomBar;

    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/BottomBar$1;->val$enabled:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 528
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar$1;->this$0:Lcom/arcsoft/camera/ui/BottomBar;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar;->access$700(Lcom/arcsoft/camera/ui/BottomBar;)Lcom/arcsoft/camera/ui/GalleryThumbnail;

    move-result-object v0

    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/BottomBar$1;->val$enabled:Z

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->enableButton(Z)V

    return-void
.end method
