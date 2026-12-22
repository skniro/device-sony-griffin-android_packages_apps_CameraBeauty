.class Lcom/arcsoft/camera/module/ModulesInfo$4;
.super Ljava/lang/Object;
.source "ModulesInfo.java"

# interfaces
.implements Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/module/ModulesInfo;->setupBeautyShotModule(Lcom/arcsoft/camera/app/ModuleManager;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$beautyShotModuleId:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .line 73
    iput p1, p0, Lcom/arcsoft/camera/module/ModulesInfo$4;->val$beautyShotModuleId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createModule(Lcom/arcsoft/camera/app/AppController;)Lcom/arcsoft/camera/module/ModuleController;
    .locals 0

    .line 81
    new-instance p0, Lcom/arcsoft/camera/module/BeautyShotModule;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/module/BeautyShotModule;-><init>(Lcom/arcsoft/camera/app/AppController;)V

    return-object p0
.end method

.method public getModuleId()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/arcsoft/camera/module/ModulesInfo$4;->val$beautyShotModuleId:I

    return p0
.end method
