.class public Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;
.super Ljava/lang/Object;
.source "IndicatorItemBuilder.java"


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

.field private mContext:Landroid/content/Context;

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "IndicatorItemBuilder"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/settings/SettingsManager;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    .line 19
    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 20
    iput-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    return-void
.end method

.method private getBlurStengthItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 4

    .line 41
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000d9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 42
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;-><init>(Landroid/content/Context;)V

    .line 43
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    const/16 v2, 0x2010

    const v3, 0x7f080084

    invoke-virtual {v1, v2, v3, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    return-object v1
.end method

.method private getEyeLargeItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 4

    .line 72
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000da

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 73
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;-><init>(Landroid/content/Context;)V

    .line 74
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    const/16 v2, 0x2014

    const v3, 0x7f080087

    invoke-virtual {v1, v2, v3, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    return-object v1
.end method

.method private getSkinBrightItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 4

    .line 56
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000de

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 57
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;-><init>(Landroid/content/Context;)V

    .line 58
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    const/16 v2, 0x2012

    const v3, 0x7f08008b

    invoke-virtual {v1, v2, v3, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    return-object v1
.end method

.method private getSkinSoftenItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 4

    .line 48
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000df

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 49
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;-><init>(Landroid/content/Context;)V

    .line 50
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    const/16 v2, 0x2011

    const v3, 0x7f08008c

    invoke-virtual {v1, v2, v3, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    return-object v1
.end method

.method private getSlenderFaceItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 4

    .line 64
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000e0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;-><init>(Landroid/content/Context;)V

    .line 66
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->mCallback:Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;

    const/16 v2, 0x2013

    const v3, 0x7f08008d

    invoke-virtual {v1, v2, v3, v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->init(IILjava/lang/Object;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    return-object v1
.end method


# virtual methods
.method public getIndicatorItem(ILcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 34
    :pswitch_0
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getEyeLargeItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_1
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getSlenderFaceItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_2
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getSkinBrightItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_3
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getSkinSoftenItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_4
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getBlurStengthItem()Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x2010
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
