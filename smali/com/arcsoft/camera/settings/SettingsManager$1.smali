.class Lcom/arcsoft/camera/settings/SettingsManager$1;
.super Ljava/lang/Object;
.source "SettingsManager.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/settings/SettingsManager;->getSharedPreferenceListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/settings/SettingsManager;

.field final synthetic val$settingsChangedListener:Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/settings/SettingsManager;Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/arcsoft/camera/settings/SettingsManager$1;->this$0:Lcom/arcsoft/camera/settings/SettingsManager;

    iput-object p2, p0, Lcom/arcsoft/camera/settings/SettingsManager$1;->val$settingsChangedListener:Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 159
    iget-object p1, p0, Lcom/arcsoft/camera/settings/SettingsManager$1;->val$settingsChangedListener:Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;

    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager$1;->this$0:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-interface {p1, p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;->onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V

    return-void
.end method
