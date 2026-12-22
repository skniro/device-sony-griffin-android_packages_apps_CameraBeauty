.class final enum Lcom/arcsoft/camera/ui/BottomBar$Scene;
.super Ljava/lang/Enum;
.source "BottomBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/BottomBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Scene"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/arcsoft/camera/ui/BottomBar$Scene;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/arcsoft/camera/ui/BottomBar$Scene;

.field public static final enum CAPTURE:Lcom/arcsoft/camera/ui/BottomBar$Scene;

.field public static final enum REVIEW:Lcom/arcsoft/camera/ui/BottomBar$Scene;


# instance fields
.field private baseScene:I

.field private isIntent:Z

.field private mediaType:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 635
    new-instance v0, Lcom/arcsoft/camera/ui/BottomBar$Scene;

    const-string v1, "CAPTURE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/arcsoft/camera/ui/BottomBar$Scene;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->CAPTURE:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    new-instance v1, Lcom/arcsoft/camera/ui/BottomBar$Scene;

    const-string v4, "REVIEW"

    invoke-direct {v1, v4, v3, v2}, Lcom/arcsoft/camera/ui/BottomBar$Scene;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/arcsoft/camera/ui/BottomBar$Scene;->REVIEW:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    const/4 v4, 0x2

    new-array v4, v4, [Lcom/arcsoft/camera/ui/BottomBar$Scene;

    aput-object v0, v4, v2

    aput-object v1, v4, v3

    .line 634
    sput-object v4, Lcom/arcsoft/camera/ui/BottomBar$Scene;->$VALUES:[Lcom/arcsoft/camera/ui/BottomBar$Scene;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 641
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 642
    iput p3, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->baseScene:I

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z
    .locals 0

    .line 634
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isIntent()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z
    .locals 0

    .line 634
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isReview()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z
    .locals 0

    .line 634
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isImage()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/BottomBar$Scene;)I
    .locals 0

    .line 634
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->getMediaType()I

    move-result p0

    return p0
.end method

.method static synthetic access$400(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;
    .locals 0

    .line 634
    invoke-static {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->copy(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/BottomBar$Scene;I)V
    .locals 0

    .line 634
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->setMediaType(I)V

    return-void
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/ui/BottomBar$Scene;Z)V
    .locals 0

    .line 634
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->setIntentFlag(Z)V

    return-void
.end method

.method private static copy(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;
    .locals 1

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    .line 655
    sget-object p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->CAPTURE:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    return-object p0

    .line 649
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->CAPTURE:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    goto :goto_0

    .line 652
    :cond_1
    sget-object p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->REVIEW:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    .line 657
    :goto_0
    invoke-direct {p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->getMediaType()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->mediaType:I

    .line 658
    invoke-direct {p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isIntent()Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isIntent:Z

    return-object p0
.end method

.method private getMediaType()I
    .locals 0

    .line 663
    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->mediaType:I

    return p0
.end method

.method private isImage()Z
    .locals 1

    .line 675
    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->mediaType:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isIntent()Z
    .locals 0

    .line 683
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isIntent:Z

    return p0
.end method

.method private isReview()Z
    .locals 0

    .line 667
    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->baseScene:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private setIntentFlag(Z)V
    .locals 0

    .line 679
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->isIntent:Z

    return-void
.end method

.method private setMediaType(I)V
    .locals 0

    .line 671
    iput p1, p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->mediaType:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/arcsoft/camera/ui/BottomBar$Scene;
    .locals 1

    .line 634
    const-class v0, Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/arcsoft/camera/ui/BottomBar$Scene;

    return-object p0
.end method

.method public static values()[Lcom/arcsoft/camera/ui/BottomBar$Scene;
    .locals 1

    .line 634
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$Scene;->$VALUES:[Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-virtual {v0}, [Lcom/arcsoft/camera/ui/BottomBar$Scene;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/arcsoft/camera/ui/BottomBar$Scene;

    return-object v0
.end method
