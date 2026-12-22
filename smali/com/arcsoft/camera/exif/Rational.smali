.class public Lcom/arcsoft/camera/exif/Rational;
.super Ljava/lang/Object;
.source "Rational.java"


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private final mFenMu:J

.field private final mFenZi:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Rational"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/Rational;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 16
    iput-wide p3, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    .line 17
    iput-wide p1, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    return-void
.end method

.method public constructor <init>(Lcom/arcsoft/camera/exif/Rational;)V
    .locals 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Rational"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/arcsoft/camera/exif/Rational;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    .line 11
    iget-wide v0, p1, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    iput-wide v0, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    .line 12
    iget-wide v0, p1, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    iput-wide v0, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, p1, :cond_1

    return v1

    .line 45
    :cond_1
    instance-of v2, p1, Lcom/arcsoft/camera/exif/Rational;

    if-eqz v2, :cond_2

    .line 46
    check-cast p1, Lcom/arcsoft/camera/exif/Rational;

    .line 47
    iget-wide v2, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    iget-wide v4, p1, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_2

    iget-wide v2, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    iget-wide p0, p1, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    cmp-long p0, v2, p0

    if-nez p0, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public getDenominator()J
    .locals 2

    .line 21
    iget-wide v0, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    return-wide v0
.end method

.method public getNumerator()J
    .locals 2

    .line 25
    iget-wide v0, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/arcsoft/camera/exif/Rational;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "hashCode"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 55
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public toDouble()D
    .locals 4

    .line 34
    iget-wide v0, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    long-to-double v0, v0

    iget-wide v2, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    long-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/arcsoft/camera/exif/Rational;->mFenZi:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/arcsoft/camera/exif/Rational;->mFenMu:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
