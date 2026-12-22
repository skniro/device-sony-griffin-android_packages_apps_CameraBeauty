.class public Lcom/arcsoft/camera/exif/ExifTag;
.super Ljava/lang/Object;
.source "ExifTag.java"


# static fields
.field public static final DATA_ASCII:S = 0x2s

.field public static final DATA_LONG:S = 0x9s

.field public static final DATA_RATIONAL:S = 0xas

.field public static final DATA_UNDEFINED:S = 0x7s

.field public static final DATA_UNSIGNED_BYTE:S = 0x1s

.field public static final DATA_UNSIGNED_LONG:S = 0x4s

.field public static final DATA_UNSIGNED_RATIONAL:S = 0x5s

.field public static final DATA_UNSIGNED_SHORT:S = 0x3s

.field private static final FORMAT_TIME:Ljava/text/SimpleDateFormat;

.field private static final LONG_MAX:J = 0x7fffffffL

.field private static final LONG_MIN:J = -0x80000000L

.field private static final MAX_UNSIGNED_LONG:J = 0xffffffffL

.field private static final MAX_UNSIGNED_SHORT:I = 0xffff

.field static final SIZE_UNDEFINED:I

.field private static final TYPE2SIZE_MAP:[I

.field private static US_ASCII:Ljava/nio/charset/Charset;


# instance fields
.field private mActualComptCount:I

.field private final mDT:S

.field private mDefinedDefaultComptCount:Z

.field private mIfd:I

.field private mOffSet:I

.field private final mTagID:S

.field private mValueObject:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "US-ASCII"

    .line 40
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/exif/ExifTag;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v0, 0xb

    new-array v0, v0, [I

    .line 41
    sput-object v0, Lcom/arcsoft/camera/exif/ExifTag;->TYPE2SIZE_MAP:[I

    const/4 v1, 0x1

    aput v1, v0, v1

    const/4 v2, 0x2

    aput v1, v0, v2

    const/4 v3, 0x3

    aput v2, v0, v3

    const/4 v2, 0x4

    aput v2, v0, v2

    const/4 v3, 0x5

    const/16 v4, 0x8

    aput v4, v0, v3

    const/4 v3, 0x7

    aput v1, v0, v3

    const/16 v1, 0x9

    aput v2, v0, v1

    const/16 v1, 0xa

    aput v4, v0, v1

    .line 59
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy:MM:dd kk:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/exif/ExifTag;->FORMAT_TIME:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method constructor <init>(SSIIZ)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-short p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mTagID:S

    .line 64
    iput-short p2, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    .line 65
    iput p3, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    .line 66
    iput-boolean p5, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDefinedDefaultComptCount:Z

    const/4 p1, 0x0

    .line 67
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    .line 68
    iput p4, p0, Lcom/arcsoft/camera/exif/ExifTag;->mIfd:I

    return-void
.end method

.method private checkBadComptCount(I)Z
    .locals 1

    .line 506
    iget-boolean v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDefinedDefaultComptCount:Z

    if-eqz v0, :cond_1

    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private checkDT()Z
    .locals 1

    .line 163
    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const/4 v0, 0x7

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private checkDT([I)Z
    .locals 4

    .line 110
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->isOverflowForUnsignedShort([I)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 112
    :cond_0
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v3, 0x4

    if-ne v0, v3, :cond_1

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->isOverflowForUnsignedLong([I)Z

    move-result p1

    if-eqz p1, :cond_1

    return v2

    .line 115
    :cond_1
    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    if-eq p0, v1, :cond_2

    const/16 p1, 0x9

    if-eq p0, p1, :cond_2

    if-eq p0, v3, :cond_2

    return v2

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private checkDT([Lcom/arcsoft/camera/exif/Rational;)Z
    .locals 1

    .line 189
    array-length p1, p1

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->checkBadComptCount(I)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    .line 192
    :cond_0
    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 p1, 0x5

    if-eq p0, p1, :cond_1

    const/16 p1, 0xa

    if-eq p0, p1, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private checkOverflowForUnsignedLong([J)Z
    .locals 6

    .line 410
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-wide v2, p1, v1

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_1

    const-wide v4, 0xffffffffL

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private static convertTypeToString(S)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "UNSIGNED_BYTE"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "ASCII"

    return-object p0

    :cond_1
    const/16 v0, 0x9

    if-ne p0, v0, :cond_2

    const-string p0, "LONG"

    return-object p0

    :cond_2
    const/4 v0, 0x3

    if-ne p0, v0, :cond_3

    const-string p0, "UNSIGNED_SHORT"

    return-object p0

    :cond_3
    const/4 v0, 0x5

    if-ne p0, v0, :cond_4

    const-string p0, "UNSIGNED_RATIONAL"

    return-object p0

    :cond_4
    const/4 v0, 0x7

    if-ne p0, v0, :cond_5

    const-string p0, "UNDEFINED"

    return-object p0

    :cond_5
    const/4 v0, 0x4

    if-ne p0, v0, :cond_6

    const-string p0, "UNSIGNED_LONG"

    return-object p0

    :cond_6
    const/16 v0, 0xa

    if-ne p0, v0, :cond_7

    const-string p0, "RATIONAL"

    return-object p0

    :cond_7
    const-string p0, ""

    return-object p0
.end method

.method public static getElementSize(S)I
    .locals 1

    .line 87
    sget-object v0, Lcom/arcsoft/camera/exif/ExifTag;->TYPE2SIZE_MAP:[I

    aget p0, v0, p0

    return p0
.end method

.method private isOverflowForRational([Lcom/arcsoft/camera/exif/Rational;)Z
    .locals 7

    .line 612
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-object v2, p1, v1

    .line 613
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getNumerator()J

    move-result-wide v3

    const-wide/32 v5, -0x80000000

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v3

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getNumerator()J

    move-result-wide v3

    const-wide/32 v5, 0x7fffffff

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v2

    cmp-long v2, v2, v5

    if-lez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private isOverflowForUnsignedLong([I)Z
    .locals 3

    .line 542
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_1

    aget v2, p1, v1

    if-gez v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private isOverflowForUnsignedRational([Lcom/arcsoft/camera/exif/Rational;)Z
    .locals 7

    .line 551
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-object v2, p1, v1

    .line 552
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getNumerator()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v3

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1

    .line 553
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getNumerator()J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    cmp-long v3, v3, v5

    if-gtz v3, :cond_1

    .line 554
    invoke-virtual {v2}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v2

    cmp-long v2, v2, v5

    if-lez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method private isOverflowForUnsignedShort([I)Z
    .locals 4

    .line 513
    array-length p0, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p0, :cond_2

    aget v2, p1, v1

    const v3, 0xffff

    if-gt v2, v3, :cond_1

    if-gez v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isValidIfd(I)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v1

    :goto_1
    if-nez v2, :cond_2

    const/4 v2, 0x2

    if-eq p0, v2, :cond_2

    const/4 v2, 0x3

    if-eq p0, v2, :cond_2

    const/4 v2, 0x4

    if-ne p0, v2, :cond_3

    :cond_2
    move v0, v1

    :cond_3
    return v0
.end method

.method public static isValidType(S)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    const/4 v2, 0x2

    if-eq p0, v2, :cond_1

    const/4 v2, 0x3

    if-eq p0, v2, :cond_1

    const/4 v2, 0x4

    if-ne p0, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v0

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v1

    :goto_1
    const/4 v3, 0x5

    if-eq p0, v3, :cond_3

    const/4 v3, 0x7

    if-eq p0, v3, :cond_3

    const/16 v3, 0x9

    if-ne p0, v3, :cond_2

    goto :goto_2

    :cond_2
    move v3, v0

    goto :goto_3

    :cond_3
    :goto_2
    move v3, v1

    :goto_3
    if-nez v2, :cond_4

    if-nez v3, :cond_4

    const/16 v2, 0xa

    if-ne p0, v2, :cond_5

    :cond_4
    move v0, v1

    :cond_5
    return v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 573
    :cond_0
    instance-of v1, p1, Lcom/arcsoft/camera/exif/ExifTag;

    if-eqz v1, :cond_a

    .line 574
    check-cast p1, Lcom/arcsoft/camera/exif/ExifTag;

    .line 575
    iget-short v1, p1, Lcom/arcsoft/camera/exif/ExifTag;->mTagID:S

    iget-short v2, p0, Lcom/arcsoft/camera/exif/ExifTag;->mTagID:S

    if-ne v1, v2, :cond_a

    iget v1, p1, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    iget v2, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    if-ne v1, v2, :cond_a

    iget-short v1, p1, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    iget-short v2, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 578
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    if-eqz p0, :cond_9

    .line 579
    iget-object p1, p1, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    if-nez p1, :cond_2

    return v0

    .line 581
    :cond_2
    instance-of v1, p0, [J

    if-eqz v1, :cond_4

    .line 582
    instance-of v1, p1, [J

    if-nez v1, :cond_3

    return v0

    .line 585
    :cond_3
    check-cast p0, [J

    check-cast p1, [J

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([J[J)Z

    move-result p0

    return p0

    .line 586
    :cond_4
    instance-of v1, p0, [Lcom/arcsoft/camera/exif/Rational;

    if-eqz v1, :cond_6

    .line 587
    instance-of v1, p1, [Lcom/arcsoft/camera/exif/Rational;

    if-nez v1, :cond_5

    return v0

    .line 590
    :cond_5
    check-cast p0, [Lcom/arcsoft/camera/exif/Rational;

    check-cast p1, [Lcom/arcsoft/camera/exif/Rational;

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 591
    :cond_6
    instance-of v1, p0, [B

    if-eqz v1, :cond_8

    .line 592
    instance-of v1, p1, [B

    if-nez v1, :cond_7

    return v0

    .line 595
    :cond_7
    check-cast p0, [B

    check-cast p1, [B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    .line 597
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 600
    :cond_9
    iget-object p0, p1, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    if-nez p0, :cond_a

    const/4 v0, 0x1

    :cond_a
    :goto_0
    return v0
.end method

.method public forceGetValueAsLong(J)J
    .locals 5

    .line 394
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueLongs()[J

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 395
    array-length v3, v0

    if-lt v3, v1, :cond_0

    .line 396
    aget-wide p0, v0, v2

    return-wide p0

    .line 398
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueBytes()[B

    move-result-object v0

    if-eqz v0, :cond_1

    .line 399
    array-length v3, v0

    if-lt v3, v1, :cond_1

    .line 400
    aget-byte p0, v0, v2

    int-to-long p0, p0

    return-wide p0

    .line 402
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueRationals()[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 403
    array-length v0, p0

    if-lt v0, v1, :cond_2

    aget-object v0, p0, v2

    invoke-virtual {v0}, Lcom/arcsoft/camera/exif/Rational;->getDenominator()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_2

    .line 404
    aget-object p0, p0, v2

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/Rational;->toDouble()D

    move-result-wide p0

    double-to-long p0, p0

    return-wide p0

    :cond_2
    return-wide p1
.end method

.method public forceGetValueString()Ljava/lang/String;
    .locals 4

    .line 419
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 421
    :cond_0
    instance-of v2, v0, [B

    if-eqz v2, :cond_2

    .line 422
    iget-short v1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 423
    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    check-cast p0, [B

    sget-object v1, Lcom/arcsoft/camera/exif/ExifTag;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 425
    :cond_1
    check-cast v0, [B

    invoke-static {v0}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 427
    :cond_2
    instance-of p0, v0, [J

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p0, :cond_4

    .line 428
    move-object p0, v0

    check-cast p0, [J

    array-length p0, p0

    if-ne p0, v3, :cond_3

    .line 429
    check-cast v0, [J

    aget-wide v0, v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 431
    :cond_3
    check-cast v0, [J

    invoke-static {v0}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 433
    :cond_4
    instance-of p0, v0, [Ljava/lang/Object;

    if-eqz p0, :cond_7

    .line 434
    move-object p0, v0

    check-cast p0, [Ljava/lang/Object;

    array-length p0, p0

    if-ne p0, v3, :cond_6

    .line 435
    check-cast v0, [Ljava/lang/Object;

    aget-object p0, v0, v2

    if-nez p0, :cond_5

    return-object v1

    .line 439
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 442
    :cond_6
    check-cast v0, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 445
    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected forceSetComptCount(I)V
    .locals 0

    .line 103
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    return-void
.end method

.method protected getBytes([B)V
    .locals 2

    .line 470
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getBytes([BII)V

    return-void
.end method

.method protected getBytes([BII)V
    .locals 2

    .line 485
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 486
    :cond_0
    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifTag;->convertTypeToString(S)Ljava/lang/String;

    move-result-object p0

    .line 487
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Can not get byte value from "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 489
    :cond_1
    :goto_0
    iget v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 490
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public getComponentCount()I
    .locals 0

    .line 95
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    return p0
.end method

.method public getDataSize()I
    .locals 1

    .line 91
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getDataType()S

    move-result v0

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifTag;->getElementSize(S)I

    move-result v0

    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getComponentCount()I

    move-result p0

    mul-int/2addr v0, p0

    return v0
.end method

.method public getDataType()S
    .locals 0

    .line 147
    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    return p0
.end method

.method public getIfd()I
    .locals 0

    .line 143
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mIfd:I

    return p0
.end method

.method protected getOffset()I
    .locals 0

    .line 481
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mOffSet:I

    return p0
.end method

.method protected getRational(I)Lcom/arcsoft/camera/exif/Rational;
    .locals 2

    .line 474
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 475
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot get RATIONAL value from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifTag;->convertTypeToString(S)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 477
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    check-cast p0, [Lcom/arcsoft/camera/exif/Rational;

    aget-object p0, p0, p1

    return-object p0
.end method

.method protected getString()Ljava/lang/String;
    .locals 3

    .line 450
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 453
    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    check-cast p0, [B

    sget-object v1, Lcom/arcsoft/camera/exif/ExifTag;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 451
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot get ASCII value from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifTag;->convertTypeToString(S)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getStringByte()[B
    .locals 0

    .line 466
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    check-cast p0, [B

    return-object p0
.end method

.method public getTagId()S
    .locals 0

    .line 151
    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mTagID:S

    return p0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 0

    .line 390
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    return-object p0
.end method

.method protected getValueAt(I)J
    .locals 2

    .line 457
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    instance-of v1, v0, [J

    if-eqz v1, :cond_0

    .line 458
    check-cast v0, [J

    aget-wide p0, v0, p1

    return-wide p0

    .line 459
    :cond_0
    instance-of v1, v0, [B

    if-eqz v1, :cond_1

    .line 460
    check-cast v0, [B

    aget-byte p0, v0, p1

    int-to-long p0, p0

    return-wide p0

    .line 462
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot get integer value from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    invoke-static {p0}, Lcom/arcsoft/camera/exif/ExifTag;->convertTypeToString(S)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getValueByte(B)B
    .locals 2

    .line 338
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueBytes()[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 339
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    aget-byte p1, p0, p1

    :cond_1
    :goto_0
    return p1
.end method

.method public getValueBytes()[B
    .locals 1

    .line 319
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    instance-of v0, p0, [B

    if-eqz v0, :cond_0

    .line 320
    check-cast p0, [B

    return-object p0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method public getValueInt(I)I
    .locals 2

    .line 353
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueInts()[I

    move-result-object p0

    if-eqz p0, :cond_1

    .line 354
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 357
    aget p0, p0, p1

    return p0

    :cond_1
    :goto_0
    return p1
.end method

.method public getValueInts()[I
    .locals 4

    .line 361
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-array p0, v0, [I

    return-object p0

    .line 363
    :cond_0
    instance-of v1, p0, [J

    if-eqz v1, :cond_2

    .line 364
    check-cast p0, [J

    .line 365
    array-length v1, p0

    new-array v1, v1, [I

    .line 366
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 367
    aget-wide v2, p0, v0

    long-to-int v2, v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    new-array p0, v0, [I

    return-object p0
.end method

.method public getValueLong(J)J
    .locals 2

    .line 382
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueLongs()[J

    move-result-object p0

    if-eqz p0, :cond_1

    .line 383
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 386
    aget-wide p0, p0, p1

    return-wide p0

    :cond_1
    :goto_0
    return-wide p1
.end method

.method public getValueLongs()[J
    .locals 1

    .line 375
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    instance-of v0, p0, [J

    if-eqz v0, :cond_0

    .line 376
    check-cast p0, [J

    return-object p0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [J

    return-object p0
.end method

.method public getValueRational(J)Lcom/arcsoft/camera/exif/Rational;
    .locals 3

    .line 348
    new-instance v0, Lcom/arcsoft/camera/exif/Rational;

    const-wide/16 v1, 0x1

    invoke-direct {v0, p1, p2, v1, v2}, Lcom/arcsoft/camera/exif/Rational;-><init>(JJ)V

    .line 349
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueRational(Lcom/arcsoft/camera/exif/Rational;)Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    return-object p0
.end method

.method public getValueRational(Lcom/arcsoft/camera/exif/Rational;)Lcom/arcsoft/camera/exif/Rational;
    .locals 2

    .line 343
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueRationals()[Lcom/arcsoft/camera/exif/Rational;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 344
    array-length v0, p0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    aget-object p1, p0, p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method public getValueRationals()[Lcom/arcsoft/camera/exif/Rational;
    .locals 1

    .line 331
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    instance-of v0, p0, [Lcom/arcsoft/camera/exif/Rational;

    if-eqz v0, :cond_0

    .line 332
    check-cast p0, [Lcom/arcsoft/camera/exif/Rational;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    new-array p0, p0, [Lcom/arcsoft/camera/exif/Rational;

    return-object p0
.end method

.method public getValueString()Ljava/lang/String;
    .locals 3

    .line 303
    iget-object v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 305
    :cond_0
    instance-of v2, v0, Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 306
    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 307
    :cond_1
    instance-of v0, v0, [B

    if-eqz v0, :cond_2

    .line 308
    new-instance v0, Ljava/lang/String;

    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    check-cast p0, [B

    sget-object v1, Lcom/arcsoft/camera/exif/ExifTag;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_2
    return-object v1
.end method

.method public getValueString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 326
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->getValueString()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    return-object p1
.end method

.method protected hasDefinedCount()Z
    .locals 0

    .line 498
    iget-boolean p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDefinedDefaultComptCount:Z

    return p0
.end method

.method public hasValue()Z
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hashCode()I
    .locals 0

    .line 608
    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mIfd:I

    return p0
.end method

.method protected setHasDefinedCount(Z)V
    .locals 0

    .line 502
    iput-boolean p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDefinedDefaultComptCount:Z

    return-void
.end method

.method protected setIfd(I)V
    .locals 0

    .line 139
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mIfd:I

    return-void
.end method

.method protected setOffset(I)V
    .locals 0

    .line 494
    iput p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mOffSet:I

    return-void
.end method

.method public setTimeValue(J)Z
    .locals 2

    .line 313
    sget-object v0, Lcom/arcsoft/camera/exif/ExifTag;->FORMAT_TIME:Ljava/text/SimpleDateFormat;

    monitor-enter v0

    .line 314
    :try_start_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 315
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setValue(B)Z
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    .line 224
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([B)Z

    move-result p0

    return p0
.end method

.method public setValue(I)Z
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 107
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    move-result p0

    return p0
.end method

.method public setValue(J)Z
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [J

    const/4 v1, 0x0

    aput-wide p1, v0, v1

    .line 212
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    move-result p0

    return p0
.end method

.method public setValue(Lcom/arcsoft/camera/exif/Rational;)Z
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/arcsoft/camera/exif/Rational;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 216
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([Lcom/arcsoft/camera/exif/Rational;)Z

    move-result p0

    return p0
.end method

.method public setValue(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 243
    :cond_0
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 244
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 245
    :cond_1
    instance-of v1, p1, [J

    if-eqz v1, :cond_2

    .line 246
    check-cast p1, [J

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    move-result p0

    return p0

    .line 247
    :cond_2
    instance-of v1, p1, Ljava/lang/Short;

    const v2, 0xffff

    if-eqz v1, :cond_3

    .line 248
    check-cast p1, Ljava/lang/Short;

    invoke-virtual {p1}, Ljava/lang/Short;->shortValue()S

    move-result p1

    and-int/2addr p1, v2

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    move-result p0

    return p0

    .line 249
    :cond_3
    instance-of v1, p1, Ljava/lang/Byte;

    if-eqz v1, :cond_4

    .line 250
    check-cast p1, Ljava/lang/Byte;

    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(B)Z

    move-result p0

    return p0

    .line 251
    :cond_4
    instance-of v1, p1, [I

    if-eqz v1, :cond_5

    .line 252
    check-cast p1, [I

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    move-result p0

    return p0

    .line 253
    :cond_5
    instance-of v1, p1, Lcom/arcsoft/camera/exif/Rational;

    if-eqz v1, :cond_6

    .line 254
    check-cast p1, Lcom/arcsoft/camera/exif/Rational;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(Lcom/arcsoft/camera/exif/Rational;)Z

    move-result p0

    return p0

    .line 255
    :cond_6
    instance-of v1, p1, [Lcom/arcsoft/camera/exif/Rational;

    if-eqz v1, :cond_7

    .line 256
    check-cast p1, [Lcom/arcsoft/camera/exif/Rational;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([Lcom/arcsoft/camera/exif/Rational;)Z

    move-result p0

    return p0

    .line 257
    :cond_7
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_8

    .line 258
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(I)Z

    move-result p0

    return p0

    .line 259
    :cond_8
    instance-of v1, p1, Ljava/lang/Long;

    if-eqz v1, :cond_9

    .line 260
    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue(J)Z

    move-result p0

    return p0

    .line 261
    :cond_9
    instance-of v1, p1, [B

    if-eqz v1, :cond_a

    .line 262
    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([B)Z

    move-result p0

    return p0

    .line 264
    :cond_a
    instance-of v1, p1, [Ljava/lang/Short;

    if-eqz v1, :cond_d

    .line 265
    check-cast p1, [Ljava/lang/Short;

    .line 266
    array-length v1, p1

    new-array v1, v1, [I

    move v3, v0

    .line 267
    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_c

    .line 268
    aget-object v4, p1, v3

    if-nez v4, :cond_b

    .line 269
    aput v0, v1, v3

    goto :goto_1

    .line 271
    :cond_b
    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/Short;->shortValue()S

    move-result v4

    and-int/2addr v4, v2

    aput v4, v1, v3

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 273
    :cond_c
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    move-result p0

    return p0

    .line 275
    :cond_d
    instance-of v1, p1, [Ljava/lang/Integer;

    if-eqz v1, :cond_10

    .line 276
    check-cast p1, [Ljava/lang/Integer;

    .line 277
    array-length v1, p1

    new-array v1, v1, [I

    move v2, v0

    .line 278
    :goto_2
    array-length v3, p1

    if-ge v2, v3, :cond_f

    .line 279
    aget-object v3, p1, v2

    if-nez v3, :cond_e

    move v3, v0

    goto :goto_3

    :cond_e
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_3
    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 281
    :cond_f
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([I)Z

    move-result p0

    return p0

    .line 283
    :cond_10
    instance-of v1, p1, [Ljava/lang/Long;

    if-eqz v1, :cond_13

    .line 284
    check-cast p1, [Ljava/lang/Long;

    .line 285
    array-length v1, p1

    new-array v1, v1, [J

    .line 286
    :goto_4
    array-length v2, p1

    if-ge v0, v2, :cond_12

    .line 287
    aget-object v2, p1, v0

    if-nez v2, :cond_11

    const-wide/16 v2, 0x0

    goto :goto_5

    :cond_11
    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    :goto_5
    aput-wide v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 289
    :cond_12
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([J)Z

    move-result p0

    return p0

    .line 291
    :cond_13
    instance-of v1, p1, [Ljava/lang/Byte;

    if-eqz v1, :cond_16

    .line 292
    check-cast p1, [Ljava/lang/Byte;

    .line 293
    array-length v1, p1

    new-array v1, v1, [B

    move v2, v0

    .line 294
    :goto_6
    array-length v3, p1

    if-ge v2, v3, :cond_15

    .line 295
    aget-object v3, p1, v2

    if-nez v3, :cond_14

    move v3, v0

    goto :goto_7

    :cond_14
    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    :goto_7
    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 297
    :cond_15
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([B)Z

    move-result p0

    return p0

    :cond_16
    return v0
.end method

.method public setValue(Ljava/lang/String;)Z
    .locals 4

    .line 169
    invoke-direct {p0}, Lcom/arcsoft/camera/exif/ExifTag;->checkDT()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 173
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/exif/ExifTag;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 175
    array-length v0, p1

    const/4 v2, 0x1

    if-lez v0, :cond_2

    .line 176
    array-length v0, p1

    sub-int/2addr v0, v2

    aget-byte v0, p1, v0

    if-eqz v0, :cond_3

    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v3, 0x7

    if-ne v0, v3, :cond_1

    goto :goto_0

    :cond_1
    array-length v0, p1

    add-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    goto :goto_0

    .line 177
    :cond_2
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    iget v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    if-ne v0, v2, :cond_3

    new-array p1, v2, [B

    aput-byte v1, p1, v1

    .line 180
    :cond_3
    :goto_0
    array-length v0, p1

    .line 181
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->checkBadComptCount(I)Z

    move-result v3

    if-eqz v3, :cond_4

    return v1

    .line 184
    :cond_4
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    .line 185
    iput v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    return v2
.end method

.method public setValue([B)Z
    .locals 2

    .line 220
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lcom/arcsoft/camera/exif/ExifTag;->setValue([BII)Z

    move-result p0

    return p0
.end method

.method public setValue([BII)Z
    .locals 4

    .line 228
    invoke-direct {p0, p3}, Lcom/arcsoft/camera/exif/ExifTag;->checkBadComptCount(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 231
    :cond_0
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v3, 0x7

    if-eq v0, v3, :cond_1

    return v1

    .line 234
    :cond_1
    new-array v0, p3, [B

    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    .line 235
    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 236
    iput p3, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    return v2
.end method

.method public setValue([I)Z
    .locals 4

    .line 121
    array-length v0, p1

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->checkBadComptCount(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 122
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->checkDT([I)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 126
    :cond_0
    array-length v0, p1

    new-array v0, v0, [J

    .line 127
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 128
    aget v2, p1, v1

    int-to-long v2, v2

    aput-wide v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 131
    :cond_1
    iput-object v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    .line 132
    array-length p1, p1

    iput p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public setValue([J)Z
    .locals 2

    .line 155
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->checkOverflowForUnsignedLong([J)Z

    move-result v0

    if-nez v0, :cond_0

    array-length v0, p1

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/exif/ExifTag;->checkBadComptCount(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 156
    array-length v0, p1

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    .line 157
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public setValue([Lcom/arcsoft/camera/exif/Rational;)Z
    .locals 3

    .line 198
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->checkDT([Lcom/arcsoft/camera/exif/Rational;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 201
    :cond_0
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->isOverflowForUnsignedRational([Lcom/arcsoft/camera/exif/Rational;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 203
    :cond_1
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    const/16 v2, 0xa

    if-ne v0, v2, :cond_2

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/exif/ExifTag;->isOverflowForRational([Lcom/arcsoft/camera/exif/Rational;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 206
    :cond_2
    array-length v0, p1

    iput v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    .line 207
    iput-object p1, p0, Lcom/arcsoft/camera/exif/ExifTag;->mValueObject:Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    .line 563
    iget-short v0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mDT:S

    invoke-static {v0}, Lcom/arcsoft/camera/exif/ExifTag;->convertTypeToString(S)Ljava/lang/String;

    move-result-object v0

    .line 564
    invoke-virtual {p0}, Lcom/arcsoft/camera/exif/ExifTag;->forceGetValueString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 565
    iget-short v3, p0, Lcom/arcsoft/camera/exif/ExifTag;->mTagID:S

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "tag id: %04X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 566
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nmIfd: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/arcsoft/camera/exif/ExifTag;->mIfd:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\ntype: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\ncount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/arcsoft/camera/exif/ExifTag;->mActualComptCount:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\noffset: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/arcsoft/camera/exif/ExifTag;->mOffSet:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nvalue: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
