.class Lcom/arcsoft/camera/module/PhotoModule$8;
.super Ljava/lang/Object;
.source "PhotoModule.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/module/PhotoModule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/module/PhotoModule;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/module/PhotoModule;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$8;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Ljava/lang/Object;I)V
    .locals 6

    .line 419
    iget-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$8;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 420
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$8;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p0

    const-string p1, "default_scope"

    const-string v1, "pref_camera_touchcapture_key"

    .line 421
    invoke-virtual {p0, p1, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 422
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v3

    xor-int/2addr v2, v0

    invoke-virtual {v3, v2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getOnOffString(Z)Ljava/lang/String;

    move-result-object v2

    .line 423
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v3

    const/4 v4, 0x0

    if-nez p2, :cond_0

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    invoke-virtual {v3, v5}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getOnOffString(Z)Ljava/lang/String;

    move-result-object v3

    .line 424
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeTouchCaptureSetting(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v4

    .line 425
    :goto_1
    invoke-virtual {p0, p1, v1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
