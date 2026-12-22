.class Lcom/arcsoft/camera/module/PhotoModule$5;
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

    .line 363
    iput-object p1, p0, Lcom/arcsoft/camera/module/PhotoModule$5;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Ljava/lang/Object;I)V
    .locals 4

    .line 367
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$5;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/arcsoft/camera/module/PhotoModule;->access$700(Lcom/arcsoft/camera/module/PhotoModule;Z)V

    .line 368
    iget-object p2, p0, Lcom/arcsoft/camera/module/PhotoModule$5;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p2, p2, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p2

    .line 369
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 371
    iget-object v0, p0, Lcom/arcsoft/camera/module/PhotoModule$5;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object v0, v0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref_camera_countdown_duration_key"

    invoke-virtual {p2, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 372
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getSelfTimerString(I)Ljava/lang/String;

    move-result-object v0

    .line 373
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getSelfTimerString(I)Ljava/lang/String;

    move-result-object v2

    .line 374
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeSelfTimerSetting(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule$5;->this$0:Lcom/arcsoft/camera/module/PhotoModule;

    iget-object p0, p0, Lcom/arcsoft/camera/module/PhotoModule;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0, v1, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
