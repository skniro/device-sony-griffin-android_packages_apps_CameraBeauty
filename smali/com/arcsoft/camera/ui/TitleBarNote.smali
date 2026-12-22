.class public Lcom/arcsoft/camera/ui/TitleBarNote;
.super Lcom/arcsoft/camera/ui/TitleBarBase;
.source "TitleBarNote.java"


# static fields
.field private static final bgArray:[I

.field private static final notifyArray:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [I

    const v2, 0x7f080082

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 9
    sput-object v1, Lcom/arcsoft/camera/ui/TitleBarNote;->bgArray:[I

    new-array v0, v0, [I

    const v1, 0x7020023

    aput v1, v0, v3

    .line 11
    sput-object v0, Lcom/arcsoft/camera/ui/TitleBarNote;->notifyArray:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/systemmgr/UiCmdListener;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/ui/TitleBarBase;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/systemmgr/UiCmdListener;)V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 2

    .line 18
    sget-object v0, Lcom/arcsoft/camera/ui/TitleBarNote;->bgArray:[I

    sget-object v1, Lcom/arcsoft/camera/ui/TitleBarNote;->notifyArray:[I

    invoke-super {p0, v0, v1}, Lcom/arcsoft/camera/ui/TitleBarBase;->init([I[I)V

    const-string v0, ""

    .line 19
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/TitleBarNote;->setTitleText(Ljava/lang/String;)V

    return-void
.end method
