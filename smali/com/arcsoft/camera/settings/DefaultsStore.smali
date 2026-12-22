.class Lcom/arcsoft/camera/settings/DefaultsStore;
.super Ljava/lang/Object;
.source "DefaultsStore.java"


# static fields
.field private static mDefaultsInternalStore:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/arcsoft/camera/settings/DefaultsStore;->mDefaultsInternalStore:Ljava/util/Map;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    sget-object p0, Lcom/arcsoft/camera/settings/DefaultsStore;->mDefaultsInternalStore:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method

.method public isSetDefault(Ljava/lang/String;)Z
    .locals 0

    .line 60
    sget-object p0, Lcom/arcsoft/camera/settings/DefaultsStore;->mDefaultsInternalStore:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public storeDefaults(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 45
    sget-object p0, Lcom/arcsoft/camera/settings/DefaultsStore;->mDefaultsInternalStore:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
