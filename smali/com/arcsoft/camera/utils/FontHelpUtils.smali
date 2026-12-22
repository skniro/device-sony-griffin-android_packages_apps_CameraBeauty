.class public Lcom/arcsoft/camera/utils/FontHelpUtils;
.super Ljava/lang/Object;
.source "FontHelpUtils.java"


# static fields
.field private static final ASSETS_FONTS_ITALIC_TTS:Ljava/lang/String; = "fonts/Roboto-Italic.ttf"

.field private static final ASSETS_FONTS_LIGHT_ITALIC_TTS:Ljava/lang/String; = "fonts/Roboto-LightItalic.ttf"

.field private static final ASSETS_FONTS_LIGHT_TTS:Ljava/lang/String; = "fonts/Roboto-Light.ttf"

.field private static final ASSETS_FONTS_MEDIUM_TTS:Ljava/lang/String; = "fonts/Roboto-Medium.ttf"

.field private static final ASSETS_FONTS_REGULAR_TTS:Ljava/lang/String; = "fonts/Roboto-Regular.ttf"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setRobotoItalicFonts(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 1

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/Roboto-Italic.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 54
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static setRobotoLightFonts(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 1

    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/Roboto-Light.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 48
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static setRobotoLightItalicFonts(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 1

    .line 58
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/Roboto-LightItalic.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 60
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static setRobotoMediumFonts(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/Roboto-Medium.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 42
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public static setRobotoRegularFonts(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 1

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/Roboto-Regular.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    .line 36
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method
