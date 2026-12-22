.class public Lcom/arcsoft/camera/module/ModulesInfo;
.super Ljava/lang/Object;
.source "ModulesInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/module/ModulesInfo$OnModeSwitchListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static setupAutoModule(Lcom/arcsoft/camera/app/ModuleManager;I)V
    .locals 1

    .line 46
    new-instance v0, Lcom/arcsoft/camera/module/ModulesInfo$2;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/module/ModulesInfo$2;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/ModuleManager;->registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V

    return-void
.end method

.method private static setupBeautyShotModule(Lcom/arcsoft/camera/app/ModuleManager;I)V
    .locals 1

    .line 73
    new-instance v0, Lcom/arcsoft/camera/module/ModulesInfo$4;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/module/ModulesInfo$4;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/ModuleManager;->registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V

    return-void
.end method

.method private static setupIntentCaptureModule(Lcom/arcsoft/camera/app/ModuleManager;I)V
    .locals 1

    .line 59
    new-instance v0, Lcom/arcsoft/camera/module/ModulesInfo$3;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/module/ModulesInfo$3;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/ModuleManager;->registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V

    return-void
.end method

.method public static setupModules(Landroid/content/Context;Lcom/arcsoft/camera/app/ModuleManager;)V
    .locals 5

    .line 19
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a001a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 21
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a000f

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a000a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v4, 0x7f0a001c

    invoke-virtual {p0, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    .line 24
    invoke-static {p1, v1}, Lcom/arcsoft/camera/module/ModulesInfo;->setupAutoModule(Lcom/arcsoft/camera/app/ModuleManager;I)V

    .line 25
    invoke-static {p1, v2}, Lcom/arcsoft/camera/module/ModulesInfo;->setupIntentCaptureModule(Lcom/arcsoft/camera/app/ModuleManager;I)V

    .line 26
    invoke-static {p1, v3}, Lcom/arcsoft/camera/module/ModulesInfo;->setupBeautyShotModule(Lcom/arcsoft/camera/app/ModuleManager;I)V

    .line 27
    invoke-static {p1, p0}, Lcom/arcsoft/camera/module/ModulesInfo;->setupVideoModule(Lcom/arcsoft/camera/app/ModuleManager;I)V

    .line 28
    invoke-static {p1, v0}, Lcom/arcsoft/camera/module/ModulesInfo;->setupAutoModule(Lcom/arcsoft/camera/app/ModuleManager;I)V

    .line 29
    invoke-interface {p1, v0}, Lcom/arcsoft/camera/app/ModuleManager;->setDefaultModuleIndex(I)Z

    return-void
.end method

.method private static setupVideoModule(Lcom/arcsoft/camera/app/ModuleManager;I)V
    .locals 1

    .line 33
    new-instance v0, Lcom/arcsoft/camera/module/ModulesInfo$1;

    invoke-direct {v0, p1}, Lcom/arcsoft/camera/module/ModulesInfo$1;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/ModuleManager;->registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V

    return-void
.end method
