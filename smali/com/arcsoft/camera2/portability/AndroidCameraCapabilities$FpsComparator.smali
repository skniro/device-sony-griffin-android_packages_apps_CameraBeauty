.class Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;
.super Ljava/lang/Object;
.source "AndroidCameraCapabilities.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FpsComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[I>;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 341
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V
    .locals 0

    .line 341
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 341
    check-cast p1, [I

    check-cast p2, [I

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$FpsComparator;->compare([I[I)I

    move-result p0

    return p0
.end method

.method public compare([I[I)I
    .locals 2

    const/4 p0, 0x0

    .line 344
    aget v0, p1, p0

    aget v1, p2, p0

    if-ne v0, v1, :cond_0

    const/4 p0, 0x1

    aget p1, p1, p0

    aget p0, p2, p0

    goto :goto_0

    :cond_0
    aget p1, p1, p0

    aget p0, p2, p0

    :goto_0
    sub-int/2addr p1, p0

    return p1
.end method
