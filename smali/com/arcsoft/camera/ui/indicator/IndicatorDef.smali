.class public Lcom/arcsoft/camera/ui/indicator/IndicatorDef;
.super Ljava/lang/Object;
.source "IndicatorDef.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;
    }
.end annotation


# static fields
.field private static final INDICATOR_BEAUTY_LIST:[I

.field public static final INDICATOR_KEY_BLUR_STENGTH:I = 0x2010

.field public static final INDICATOR_KEY_EYE_LARGE:I = 0x2014

.field public static final INDICATOR_KEY_SKIN_BRIGHT:I = 0x2012

.field public static final INDICATOR_KEY_SKIN_SOFTEN:I = 0x2011

.field public static final INDICATOR_KEY_SLENDER_FACE:I = 0x2013

.field public static final TYPE_BEAUTY:I = 0x2

.field public static final TYPE_SETTING_EXPOSURE:I = 0x5

.field public static final TYPE_SETTING_ISO:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x5

    new-array v0, v0, [I

    .line 18
    fill-array-data v0, :array_0

    sput-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorDef;->INDICATOR_BEAUTY_LIST:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x2010
        0x2011
        0x2012
        0x2014
        0x2013
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBeautyList()[I
    .locals 1

    .line 20
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorDef;->INDICATOR_BEAUTY_LIST:[I

    return-object v0
.end method
