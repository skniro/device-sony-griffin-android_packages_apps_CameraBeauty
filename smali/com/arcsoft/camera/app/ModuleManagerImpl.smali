.class public Lcom/arcsoft/camera/app/ModuleManagerImpl;
.super Ljava/lang/Object;
.source "ModuleManagerImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/app/ModuleManager;


# instance fields
.field private mDefaultModuleId:I

.field private final mRegisteredModuleAgentArray:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    .line 14
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public getDefaultModuleIndex()I
    .locals 0

    .line 72
    iget p0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    return p0
.end method

.method public getModuleAgent(I)Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;

    if-nez p1, :cond_0

    .line 79
    iget-object p1, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    iget p0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;

    return-object p0

    :cond_0
    return-object p1
.end method

.method public getRegisteredModuleAgents()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;",
            ">;"
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 46
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 47
    iget-object v2, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getSupportedModeIndexList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 55
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 56
    iget-object v2, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public registerModule(Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;)V
    .locals 2

    const-string v0, "Registering a null ModuleAgent."

    .line 19
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 21
    invoke-interface {p1}, Lcom/arcsoft/camera/app/ModuleManager$ModuleAgent;->getModuleId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v1, v0, :cond_1

    .line 25
    iget-object v1, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    .line 28
    iget-object p0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void

    .line 26
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Module ID is registered already:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ModuleManager: The module ID can not be MODULE_INDEX_NONE"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setDefaultModuleIndex(I)Z
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    iput p1, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public unregisterModule(I)Z
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 36
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mRegisteredModuleAgentArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->delete(I)V

    .line 37
    iget v0, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    if-ne v0, p1, :cond_1

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/arcsoft/camera/app/ModuleManagerImpl;->mDefaultModuleId:I

    :cond_1
    const/4 p0, 0x1

    return p0
.end method
