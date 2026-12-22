.class public Lcom/arcsoft/camera/settings/SettingsManager;
.super Ljava/lang/Object;
.source "SettingsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;
    }
.end annotation


# static fields
.field public static final AUTO_MODULE_PREFERENCE:Ljava/lang/String; = "_auto_module_preference_"

.field public static final CAMERA_BACK_SCOPE_PREFIX:Ljava/lang/String; = "_preferences_camera_back_"

.field public static final CAMERA_FRONT_SCOPE_PREFIX:Ljava/lang/String; = "_preferences_camera_front_"

.field private static final ISO_AUO_STRING:Ljava/lang/String; = "isoauto"

.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public static final SCOPE_GLOBAL:Ljava/lang/String; = "default_scope"

.field public static final SETTING_AUTO_PHOTO_PREVIEW:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.AUTO_PHOTO_PREVIEW"

.field public static final SETTING_CAPTURED_URIS:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.CAPTURED_URIS"

.field public static final SETTING_DATA_STORAGE:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.DATA_STORAGE"

.field public static final SETTING_FRONT_ANGLE:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.FRONT_ANGLE"

.field public static final SETTING_GRID_LINES:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.GRID_LINES"

.field public static final SETTING_SAVE_LOCATION:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.SAVE_LOCATION"

.field public static final SETTING_SELF_TIMER:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.SELF_TIMER"

.field public static final SETTING_SHOW_FPS:Ljava/lang/String; = "SHOW_FPS"

.field public static final SETTING_SHOW_TIME_CONSUMING:Ljava/lang/String; = "SHOW_TIME_CONSUMING"

.field public static final SETTING_SHUTTER_SOUND:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.SOUND"

.field public static final SETTING_SLEEP_TIME:Ljava/lang/String; = "SLEEP_TIME"

.field public static final SETTING_USE_VOLUME_KEY_AS:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.USE_VOLUME_KEY_AS"

.field public static final SETTING_WIDE_ZOOM_TARGET_RATIO:Ljava/lang/String; = "com.sonyericsson.android.camera.extra.WIDE_ZOOM_TARGET_RATIO"

.field private static final SKIP_FOR_NULL_KEY_STRING:Ljava/lang/String; = "skipped for null key "

.field private static final SKIP_FOR_UNRECOGNIZED_KEY_STRING:Ljava/lang/String; = "skipped for unrecognized key type "


# instance fields
.field private mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

.field private final mContext:Landroid/content/Context;

.field private mCustomSharedPreferences:Landroid/content/SharedPreferences;

.field private final mDefaultSharedPreferences:Landroid/content/SharedPreferences;

.field private final mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

.field private final mNameOfPackage:Ljava/lang/String;

.field private final mSettingChangedListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mSharedPreferenceChangeListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 59
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "SettingsManager"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-direct {v0}, Lcom/arcsoft/camera/settings/DefaultsStore;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    .line 106
    iput-object p1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    .line 107
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    .line 109
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    const-string v0, "_auto_module_preference_"

    const/4 v1, 0x0

    .line 111
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method private backupPreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .line 889
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 890
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 891
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 892
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->copyHelp(Landroid/content/SharedPreferences;Ljava/util/Map$Entry;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method static convert(I)Ljava/lang/String;
    .locals 0

    .line 982
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static convert(Z)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    const-string p0, "0"

    :goto_0
    return-object p0
.end method

.method private copyHelp(Landroid/content/SharedPreferences;Ljava/util/Map$Entry;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 843
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    .line 845
    sget-object p0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "skipped for null key "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 846
    :cond_0
    instance-of p2, p0, Ljava/lang/Boolean;

    if-eqz p2, :cond_1

    .line 847
    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(Z)Ljava/lang/String;

    move-result-object p0

    .line 848
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 849
    :cond_1
    instance-of p2, p0, Ljava/lang/Integer;

    if-eqz p2, :cond_2

    .line 850
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(I)Ljava/lang/String;

    move-result-object p0

    .line 851
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 852
    :cond_2
    instance-of p2, p0, Ljava/lang/String;

    if-eqz p2, :cond_3

    .line 853
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    check-cast p0, Ljava/lang/String;

    invoke-interface {p1, p3, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 855
    :cond_3
    sget-object p1, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "skipped for unrecognized key type "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private copyPreferenceToAuto(Landroid/content/SharedPreferences;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 871
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 872
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 873
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    .line 875
    :goto_1
    array-length v3, p2

    if-ge v2, v3, :cond_1

    .line 876
    aget-object v3, p2, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 880
    :cond_1
    :goto_2
    array-length v1, p2

    if-ne v2, v1, :cond_2

    goto :goto_0

    .line 883
    :cond_2
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v2, p2, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->copyHelp(Landroid/content/SharedPreferences;Ljava/util/Map$Entry;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private getPreferencesFromScope(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .locals 1

    const-string v0, "default_scope"

    .line 236
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 237
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    return-object p0

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mCustomSharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_1

    .line 241
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->closePreferences(Landroid/content/SharedPreferences;)V

    .line 243
    :cond_1
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->openPreferences(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mCustomSharedPreferences:Landroid/content/SharedPreferences;

    return-object p1
.end method

.method private getSharedPreferenceListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
    .locals 1

    .line 156
    new-instance v0, Lcom/arcsoft/camera/settings/SettingsManager$1;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager$1;-><init>(Lcom/arcsoft/camera/settings/SettingsManager;Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    return-object v0
.end method

.method private removeWholePreferences(Landroid/content/SharedPreferences;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 925
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 926
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 927
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 928
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private restorePreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 5

    .line 898
    invoke-interface {p2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 899
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 900
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 901
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 902
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_0

    .line 905
    sget-object v0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "skipped for null key "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto :goto_0

    .line 906
    :cond_0
    instance-of v3, v0, Ljava/lang/Boolean;

    if-eqz v3, :cond_1

    .line 907
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 908
    move-object v2, v0

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(Z)Ljava/lang/String;

    move-result-object v0

    .line 909
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 910
    :cond_1
    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    .line 911
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 912
    move-object v2, v0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(I)Ljava/lang/String;

    move-result-object v0

    .line 913
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 914
    :cond_2
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_3

    .line 915
    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 916
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_0

    .line 918
    :cond_3
    sget-object v2, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "skipped for unrecognized key type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private setCommonPreference()V
    .locals 5

    .line 750
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v1, 0x7f10017b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_preferences_camera_front_"

    const-string v2, "pref_camera_flashmode_key"

    invoke-virtual {p0, v1, v2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 752
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v2, 0x7f1001ad

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v3, "pref_camera_scenemode_key"

    invoke-virtual {p0, v1, v3, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 753
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "_preferences_camera_back_"

    invoke-virtual {p0, v2, v3, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pref_camera_exposure_key"

    const/4 v3, 0x0

    .line 755
    invoke-virtual {p0, v1, v0, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 756
    invoke-virtual {p0, v2, v0, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 758
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v3, 0x7f10015b

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "pref_camera_anti_flicker_key"

    invoke-virtual {p0, v1, v4, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 759
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v4, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v3, 0x7f10016e

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "pref_color_effect_key"

    invoke-virtual {p0, v1, v4, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 762
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v4, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "pref_camera_iso_key"

    const-string v3, "isoauto"

    .line 767
    invoke-virtual {p0, v1, v0, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    invoke-virtual {p0, v2, v0, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 172
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->getSharedPreferenceListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    move-result-object p1

    .line 178
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 181
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mCustomSharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_1

    .line 182
    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 184
    :cond_1
    sget-object p1, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addListener listeners: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 169
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "OnSettingChangedListener cannot be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public backupAutoModulePreferences()V
    .locals 6

    .line 473
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 474
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const-string v2, "_auto_module_preference_"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    :cond_0
    const-string v0, "_preferences_camera_front_"

    const-string v2, "pref_camera_iso_key"

    .line 477
    invoke-virtual {p0, v0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    const-string v4, "isoauto"

    if-nez v3, :cond_1

    .line 478
    invoke-virtual {p0, v0, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v3, "_preferences_camera_back_"

    .line 480
    invoke-virtual {p0, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 481
    invoke-virtual {p0, v3, v2, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const-string v2, "pref_camera_face_detection_key"

    .line 484
    invoke-virtual {p0, v0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 485
    invoke-virtual {p0, v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 487
    :cond_3
    invoke-virtual {p0, v3, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSet(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 488
    invoke-virtual {p0, v3, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 491
    :cond_4
    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 492
    iget-object v4, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v2, v4, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->backupPreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 493
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 494
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v0, v1, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->backupPreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method public backupFlash(Ljava/lang/String;)V
    .locals 3

    const-string v0, "pref_camera_flashmode_key"

    .line 955
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_flashmode_latest_key"

    .line 956
    invoke-virtual {p0, p1, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v2, 0x7f10017b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, p1, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public backupPictureResolution()V
    .locals 3

    const-string v0, "default_scope"

    const-string v1, "pref_camera_picturesize_front_key"

    .line 934
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_picturesize_front_latest_key"

    .line 935
    invoke-virtual {p0, v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_back_key"

    .line 937
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_picturesize_back_latest_key"

    .line 938
    invoke-virtual {p0, v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected closePreferences(Landroid/content/SharedPreferences;)V
    .locals 1

    .line 140
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 141
    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public copyAutoToOthers([Ljava/lang/String;)V
    .locals 9

    if-eqz p1, :cond_5

    .line 816
    array-length v0, p1

    if-lez v0, :cond_5

    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 819
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 820
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_preferences_camera_front_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 821
    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_preferences_camera_back_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 823
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 824
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    move v7, v4

    .line 826
    :goto_1
    array-length v8, p1

    if-ge v7, v8, :cond_2

    .line 827
    aget-object v8, p1, v7

    invoke-virtual {v6, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 831
    :cond_2
    :goto_2
    array-length v8, p1

    if-ne v7, v8, :cond_3

    goto :goto_0

    .line 834
    :cond_3
    invoke-virtual {v6, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    move-object v6, v1

    goto :goto_3

    :cond_4
    move-object v6, v2

    .line 839
    :goto_3
    aget-object v7, p1, v7

    invoke-direct {p0, v6, v5, v7}, Lcom/arcsoft/camera/settings/SettingsManager;->copyHelp(Landroid/content/SharedPreferences;Ljava/util/Map$Entry;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    :goto_4
    return-void
.end method

.method public copyOthersToAuto([Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 860
    array-length v0, p1

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_0

    .line 863
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences_camera_front_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 864
    invoke-direct {p0, v0, p1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->copyPreferenceToAuto(Landroid/content/SharedPreferences;[Ljava/lang/String;Ljava/lang/String;)V

    .line 866
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences_camera_back_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 867
    invoke-direct {p0, v0, p1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->copyPreferenceToAuto(Landroid/content/SharedPreferences;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getAutoValueBoolean(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 430
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 432
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "0"

    .line 433
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 337
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBooleanDefault(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 0

    if-eqz p3, :cond_0

    const-string p3, "1"

    goto :goto_0

    :cond_0
    const-string p3, "0"

    .line 329
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 330
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public getBooleanDefault(Ljava/lang/String;)Z
    .locals 0

    .line 280
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/DefaultsStore;->getDefaultValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    .line 281
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    :cond_1
    :goto_0
    return p1
.end method

.method public getDefaultPreferences()Landroid/content/SharedPreferences;
    .locals 0

    .line 118
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public getDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 417
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/DefaultsStore;->getDefaultValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 316
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getIntegerDefault(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getInteger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 0

    .line 307
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3

    .line 308
    invoke-virtual {p0, p1, p2, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 309
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getIntegerDefault(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 0

    .line 272
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/DefaultsStore;->getDefaultValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 273
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getIntegerWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 320
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 321
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public getSize(Ljava/lang/String;Ljava/lang/String;)Lcom/arcsoft/camera/utils/Size;
    .locals 1

    .line 344
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    const-string/jumbo p2, "x"

    .line 349
    invoke-virtual {p0, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 350
    array-length p2, p0

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    return-object p1

    :cond_1
    const/4 p2, 0x0

    .line 355
    :try_start_0
    aget-object p2, p0, p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x1

    .line 356
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 357
    new-instance v0, Lcom/arcsoft/camera/utils/Size;

    invoke-direct {v0, p2, p0}, Lcom/arcsoft/camera/utils/Size;-><init>(II)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 296
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringDefault(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 288
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->getPreferencesFromScope(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 289
    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStringDefault(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/DefaultsStore;->getDefaultValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStringWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 300
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isDefault(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 424
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringDefault(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 425
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 426
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public isSet(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 399
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->getPreferencesFromScope(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 400
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isSetDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 412
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/settings/DefaultsStore;->isSetDefault(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method protected openPreferences(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .locals 3

    .line 125
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 127
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 128
    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    goto :goto_0

    :cond_0
    return-object p1
.end method

.method public remove(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 440
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->getPreferencesFromScope(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 441
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public removeAll()V
    .locals 4

    const-string v0, "default_scope"

    const-string v1, "pref_camera_recordlocation_key"

    .line 447
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_back_key"

    .line 449
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_front_key"

    .line 450
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_back_latest_key"

    .line 452
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_front_latest_key"

    .line 453
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_video_quality_back_key"

    .line 455
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_video_quality_front_key"

    .line 456
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_grid_lines"

    .line 458
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_shutter_sound_key"

    .line 459
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_volume_key"

    .line 460
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_app_mode_key"

    .line 461
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeWholePreferences(Landroid/content/SharedPreferences;)V

    .line 465
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences_camera_front_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 466
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeWholePreferences(Landroid/content/SharedPreferences;)V

    .line 468
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_preferences_camera_back_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 469
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeWholePreferences(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public removeAllListeners()V
    .locals 3

    .line 216
    sget-object v0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "removeAllListeners   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 217
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 218
    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 220
    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mCustomSharedPreferences:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_0

    .line 221
    invoke-interface {v2, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    goto :goto_0

    .line 224
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 225
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 226
    sget-object p0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "removeAllListeners   --->"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public removeListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 195
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 200
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSettingChangedListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 202
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 203
    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mSharedPreferenceChangeListeners:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 204
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultSharedPreferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 206
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mCustomSharedPreferences:Landroid/content/SharedPreferences;

    if-eqz p0, :cond_1

    .line 207
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 209
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/settings/SettingsManager;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeListener listener: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    .line 192
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public removePreferencesExitActivity()V
    .locals 3

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_scenemode_key"

    .line 776
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "_preferences_camera_back_"

    .line 777
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_exposure_key"

    .line 779
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 783
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_white_balance_key"

    .line 785
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 786
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_color_effect_key"

    .line 788
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 789
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_face_detection_key"

    .line 791
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 792
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_iso_key"

    .line 794
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 795
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_exposure_time_key"

    .line 797
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_focus_distance_key"

    .line 800
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 801
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_video_recording_audio_key"

    .line 803
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 804
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_video_record_timer_key"

    .line 806
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_video_flashmode_key"

    .line 809
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 810
    invoke-virtual {p0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->remove(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->removeWholePreferences(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public restoreAutoModulePreferences()V
    .locals 4

    .line 498
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    return-void

    .line 503
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences_camera_front_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 504
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v1, v0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->restorePreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    .line 505
    iget-object v0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mNameOfPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences_camera_back_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 506
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mAutoModuleSharedPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v1, v0, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->restorePreferencesWithPrefix(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method

.method public restoreFlash(Ljava/lang/String;)V
    .locals 2

    const-string v0, "pref_camera_flashmode_latest_key"

    .line 968
    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 969
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "pref_camera_flashmode_key"

    .line 970
    invoke-virtual {p0, p1, v1, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public restorePictureResolution()V
    .locals 3

    const-string v0, "default_scope"

    const-string v1, "pref_camera_picturesize_front_latest_key"

    .line 942
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_picturesize_front_key"

    .line 943
    invoke-virtual {p0, v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_picturesize_back_latest_key"

    .line 945
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_camera_picturesize_back_key"

    .line 946
    invoke-virtual {p0, v0, v2, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 378
    invoke-static {p3}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 367
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->getPreferencesFromScope(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 368
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 385
    invoke-static {p3}, Lcom/arcsoft/camera/settings/SettingsManager;->convert(Z)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setBeautyShotPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 511
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 512
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 514
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 516
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 517
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 519
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 520
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setBestFacePreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 538
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 539
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 541
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 542
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 544
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 545
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setBestShotPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 525
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 526
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 528
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 529
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 530
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 532
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 533
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setBurstShotPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 550
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 551
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 553
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 555
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 556
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 558
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 559
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setDefaultWithScope(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 405
    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->isSetDefaultWithScope(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 406
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/arcsoft/camera/settings/DefaultsStore;->storeDefaults(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDefaults(Ljava/lang/String;I)V
    .locals 0

    .line 252
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    .line 253
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/DefaultsStore;->storeDefaults(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDefaults(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 248
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/DefaultsStore;->storeDefaults(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDefaults(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_0

    const-string p2, "1"

    goto :goto_0

    :cond_0
    const-string p2, "0"

    .line 258
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mDefaultsStore:Lcom/arcsoft/camera/settings/DefaultsStore;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/settings/DefaultsStore;->storeDefaults(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setHDRPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 615
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 616
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 618
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 619
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 620
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 622
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 623
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_iso_key"

    const-string v2, "isoauto"

    .line 625
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_exposure_time_key"

    const-string v2, "Auto"

    .line 628
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 629
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setMagicLightPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 713
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 714
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 716
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 718
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 719
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 721
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 722
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setMultiAngelPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 599
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 600
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 602
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 603
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 605
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 606
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 607
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    const/4 v2, 0x1

    .line 609
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 610
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setNightPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 691
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 692
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 694
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 695
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 696
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    const/4 v2, 0x1

    .line 698
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 699
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_iso_key"

    const-string v2, "isoauto"

    .line 701
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_exposure_time_key"

    const-string v2, "Auto"

    .line 704
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 707
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNoteShotPreferences()V
    .locals 4

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 667
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 668
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_zsl_key"

    .line 670
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 671
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    const/4 v2, 0x1

    .line 673
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 674
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setPicFocusPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 679
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 680
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 682
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 683
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 685
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 686
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setSmartShotPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 655
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 656
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 658
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 659
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 661
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 662
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setSmileShotPreferences()V
    .locals 6

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 637
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 638
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_countdown_duration_key"

    const/4 v4, 0x0

    .line 640
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 641
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 643
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v5, 0x7f10017b

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v5, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v5, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 645
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 646
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 648
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 649
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setStandardPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x1

    .line 727
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 728
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_zsl_key"

    const/4 v4, 0x0

    .line 730
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 731
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    .line 733
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 734
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setToDefault(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 392
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->getStringDefault(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setVideoModulePreferences()V
    .locals 4

    .line 739
    invoke-direct {p0}, Lcom/arcsoft/camera/settings/SettingsManager;->setCommonPreference()V

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 741
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 742
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 743
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 744
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public setVideoPMKPreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 565
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 566
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 568
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 569
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 571
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_iso_key"

    const-string v4, "isoauto"

    .line 572
    invoke-virtual {p0, v0, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    invoke-virtual {p0, v3, v1, v4}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 574
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 575
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    const/4 v2, 0x1

    .line 577
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 578
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public setWideSelfiePreferences()V
    .locals 5

    const-string v0, "_preferences_camera_front_"

    const-string v1, "pref_camera_face_detection_key"

    const/4 v2, 0x0

    .line 583
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v3, "_preferences_camera_back_"

    .line 584
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 586
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 587
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 589
    iget-object v1, p0, Lcom/arcsoft/camera/settings/SettingsManager;->mContext:Landroid/content/Context;

    const v4, 0x7f10017b

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "pref_camera_flashmode_key"

    invoke-virtual {p0, v3, v4, v1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_camera_zsl_key"

    .line 590
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 591
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "pref_camera_denoise_key"

    const/4 v2, 0x1

    .line 593
    invoke-virtual {p0, v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 594
    invoke-virtual {p0, v3, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
