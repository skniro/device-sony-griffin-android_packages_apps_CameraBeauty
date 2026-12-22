.class public Lcom/arcsoft/camera/settings/SettingsUtil;
.super Ljava/lang/Object;
.source "SettingsUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static findLargestSizeIndexOfCertainRatio(Ljava/util/List;Ljava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 80
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 81
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/arcsoft/camera2/portability/Size;

    .line 82
    invoke-static {v3, p1}, Lcom/arcsoft/camera/settings/SettingsUtil;->sizeMatchRation(Lcom/arcsoft/camera2/portability/Size;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 84
    :cond_0
    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v4

    invoke-virtual {v3}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v3

    mul-int/2addr v4, v3

    if-le v4, v2, :cond_1

    move v1, v0

    move v2, v4

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static getMaxVideoDuration(Landroid/content/Context;)I
    .locals 1

    .line 42
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0a005f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 44
    invoke-virtual {p0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static size2RatioString(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;
    .locals 1

    .line 124
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    if-ne v0, p0, :cond_0

    const-string p0, "4:3"

    return-object p0

    :cond_0
    const-string p0, "16:9"

    return-object p0
.end method

.method public static sizeFromString(Ljava/lang/String;)Lcom/arcsoft/camera2/portability/Size;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string/jumbo v1, "x"

    .line 70
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 71
    array-length v1, p0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    new-instance v0, Lcom/arcsoft/camera2/portability/Size;

    const/4 v1, 0x0

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/arcsoft/camera2/portability/Size;-><init>(II)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static sizeMatchRation(Lcom/arcsoft/camera2/portability/Size;Ljava/lang/String;)Z
    .locals 5

    const-string v0, "4:3"

    .line 131
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 132
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    div-int/lit8 p1, p1, 0x4

    .line 133
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    div-int/lit8 p0, p0, 0x3

    goto :goto_0

    :cond_0
    const-string v0, "16:9"

    .line 134
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 135
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    div-int/lit8 p1, p1, 0x10

    .line 136
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    div-int/lit8 p0, p0, 0x9

    goto :goto_0

    :cond_1
    const-string v0, "1:1"

    .line 137
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 138
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    .line 139
    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    goto :goto_0

    :cond_2
    move p0, v1

    move p1, p0

    :goto_0
    const/4 v0, 0x1

    const-wide v2, 0x3fa999999999999aL    # 0.05

    const/high16 v4, 0x3f800000    # 1.0f

    if-lt p1, p0, :cond_4

    sub-int p0, p1, p0

    int-to-float p0, p0

    mul-float/2addr p0, v4

    int-to-float p1, p1

    div-float/2addr p0, p1

    float-to-double p0, p0

    cmpg-double p0, p0, v2

    if-gez p0, :cond_3

    move v1, v0

    :cond_3
    return v1

    :cond_4
    sub-int p1, p0, p1

    int-to-float p1, p1

    mul-float/2addr p1, v4

    int-to-float p0, p0

    div-float/2addr p1, p0

    float-to-double p0, p1

    cmpg-double p0, p0, v2

    if-gez p0, :cond_5

    move v1, v0

    :cond_5
    return v1
.end method

.method public static sizeToSetting(Lcom/arcsoft/camera2/portability/Size;)Ljava/lang/String;
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static sortSize(Ljava/util/List;Z)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;Z)",
            "Ljava/util/List<",
            "Lcom/arcsoft/camera2/portability/Size;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 95
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    const v4, 0x7fffffff

    move v5, v2

    move v6, v5

    move v7, v6

    .line 101
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_2

    .line 102
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v8}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v8

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {v9}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result v9

    mul-int/2addr v8, v9

    if-eqz p1, :cond_0

    if-ge v7, v8, :cond_1

    move v6, v5

    move v7, v8

    goto :goto_2

    :cond_0
    if-le v4, v8, :cond_1

    move v6, v5

    move v4, v8

    :cond_1
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 115
    :cond_2
    new-instance v4, Lcom/arcsoft/camera2/portability/Size;

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/arcsoft/camera2/portability/Size;

    invoke-direct {v4, v5}, Lcom/arcsoft/camera2/portability/Size;-><init>(Lcom/arcsoft/camera2/portability/Size;)V

    .line 116
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    invoke-interface {p0, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method
