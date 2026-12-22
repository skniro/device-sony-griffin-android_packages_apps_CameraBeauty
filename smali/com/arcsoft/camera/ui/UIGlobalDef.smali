.class public Lcom/arcsoft/camera/ui/UIGlobalDef;
.super Ljava/lang/Object;
.source "UIGlobalDef.java"


# static fields
.field public static final CAMAPP_NOTIFY_PMK_FILM_PLAY_FINISH:I = 0x7020034

.field public static final CAMAPP_NOTIFY_REVIEWTOOLBAR_APROVE_CLICK:I = 0x7020023

.field public static final CAMAPP_NOTIFY_REVIEWTOOLBAR_BACK_CLICK:I = 0x7020022

.field public static final CAMAPP_NOTIFY_REVIEWTOOLBAR_INFO_CLICK:I = 0x7020021

.field public static final CAMAPP_NOTIFY_REVIEWTOOLBAR_SHARE_CLICK:I = 0x7020020

.field public static final CAMAPP_TITLE_BAR_BASE_VIEW_ID:I = 0x7c00000

.field public static final CAMAPP_UI_NOTIFY_BASE:I = 0x7020000

.field public static final CAMAPP_VIEW_ID_BASE:I = 0x8000000

.field public static final ID_BTN_BACK:I = 0x7c00001

.field public static final ID_BTN_EDIT:I = 0x7c00005

.field public static final ID_BTN_GALLERY:I = 0x8000001

.field public static final ID_BTN_MANUAL:I = 0x7c00006

.field public static final ID_BTN_SAVE:I = 0x7c00004

.field public static final ID_BTN_SWITCH:I = 0x7c00007

.field public static final ID_BUTTON_BASE:I = 0x7c00300

.field public static final ID_LINE_BASE:I = 0x7c00400

.field public static final ID_MORE_BAR:I = 0x7c00003

.field public static final ID_RIGHT_BUTTON_BASE:I = 0x7c00100

.field public static final ID_RIGHT_LINE_BASE:I = 0x7c00200

.field public static final ID_TEXT_TITLE:I = 0x7c00002

.field public static final LEFT_BAR_TEXT_SIZE:I = 0x23

.field public static final TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

.field public static final TITLE_BAR_HEIGHT:I = 0x96

.field public static final TITLE_BAR_MARGIN:I = 0x3c

.field public static final TITLE_BAR_MAX_RIGHT_BUTTON_NUM:I = 0x4

.field private static mNavigationBarHeight:I

.field private static mScreenSize:Lcom/arcsoft/camera/utils/Size;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 56
    new-instance v0, Lcom/arcsoft/camera/engine/def/MSize;

    const/16 v1, 0x90

    invoke-direct {v0, v1, v1}, Lcom/arcsoft/camera/engine/def/MSize;-><init>(II)V

    sput-object v0, Lcom/arcsoft/camera/ui/UIGlobalDef;->TITLE_BAR_BUTTON_SZIE:Lcom/arcsoft/camera/engine/def/MSize;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNavigationBarHeight()I
    .locals 1

    .line 114
    sget v0, Lcom/arcsoft/camera/ui/UIGlobalDef;->mNavigationBarHeight:I

    return v0
.end method

.method public static getScreenSize()Lcom/arcsoft/camera/utils/Size;
    .locals 1

    .line 105
    sget-object v0, Lcom/arcsoft/camera/ui/UIGlobalDef;->mScreenSize:Lcom/arcsoft/camera/utils/Size;

    return-object v0
.end method

.method public static overrideImageIds(Landroid/content/Context;I)[I
    .locals 3

    const/4 v0, 0x0

    .line 135
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 136
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result p0

    new-array p0, p0, [I

    const/4 p1, 0x0

    move v1, p1

    .line 137
    :goto_0
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 138
    invoke-virtual {v0, v1, p1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    aput v2, p0, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 142
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1
    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 144
    :cond_2
    throw p0
.end method

.method public static setNavigationBarHeight(I)V
    .locals 0

    .line 109
    sput p0, Lcom/arcsoft/camera/ui/UIGlobalDef;->mNavigationBarHeight:I

    return-void
.end method

.method public static setNavigationBarToLowProfileMode(Landroid/app/Activity;)V
    .locals 2

    .line 119
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 120
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x701

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    return-void
.end method

.method public static setNavigationBarToNormal(Landroid/app/Activity;)V
    .locals 2

    .line 126
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 127
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x700

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v0, 0x0

    .line 128
    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    return-void
.end method

.method public static setScreenSize(Lcom/arcsoft/camera/utils/Size;)V
    .locals 0

    .line 101
    sput-object p0, Lcom/arcsoft/camera/ui/UIGlobalDef;->mScreenSize:Lcom/arcsoft/camera/utils/Size;

    return-void
.end method
