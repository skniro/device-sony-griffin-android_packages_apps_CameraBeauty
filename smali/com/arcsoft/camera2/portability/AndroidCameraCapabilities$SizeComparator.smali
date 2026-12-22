.class Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;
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
    name = "SizeComparator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/arcsoft/camera2/portability/Size;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$1;)V
    .locals 0

    .line 348
    invoke-direct {p0}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)I
    .locals 1

    .line 352
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p0

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result v0

    if-ne p0, v0, :cond_0

    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p0

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/Size;->height()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p0

    invoke-virtual {p2}, Lcom/arcsoft/camera2/portability/Size;->width()I

    move-result p1

    :goto_0
    sub-int/2addr p0, p1

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 348
    check-cast p1, Lcom/arcsoft/camera2/portability/Size;

    check-cast p2, Lcom/arcsoft/camera2/portability/Size;

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera2/portability/AndroidCameraCapabilities$SizeComparator;->compare(Lcom/arcsoft/camera2/portability/Size;Lcom/arcsoft/camera2/portability/Size;)I

    move-result p0

    return p0
.end method
