.class Lcom/arcsoft/camera/module/VideoModule$5;
.super Ljava/lang/Object;
.source "VideoModule.java"

# interfaces
.implements Lcom/arcsoft/camera2/portability/CameraAgent$CameraCapabilitiesCb;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/VideoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/VideoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/VideoModule;)V
    .locals 0

    .line 286
    iput-object p1, p0, Lcom/arcsoft/camera/module/VideoModule$5;->this$0:Lcom/arcsoft/camera/module/VideoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCapabilitiesChanged()V
    .locals 1

    .line 290
    invoke-static {}, Lcom/arcsoft/camera/module/VideoModule;->access$200()Lcom/arcsoft/camera/debug/LogUtil$Tag;

    move-result-object p0

    const-string v0, "onCapabilitiesChanged"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method
