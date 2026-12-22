.class public Lcom/arcsoft/camera/engine/def/MCameraInfo;
.super Ljava/lang/Object;
.source "MCameraInfo.java"


# static fields
.field public static final CAMERA_FRONT_SENSOR:I = 0x1

.field public static final CAMERA_MAIN_SENSOR:I


# instance fields
.field private mFacing:I

.field private mOrientation:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MCameraInfo;->mFacing:I

    .line 28
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MCameraInfo;->mOrientation:I

    return-void
.end method


# virtual methods
.method public getFacing()I
    .locals 0

    .line 32
    iget p0, p0, Lcom/arcsoft/camera/engine/def/MCameraInfo;->mFacing:I

    return p0
.end method

.method public getOrientation()I
    .locals 0

    .line 36
    iget p0, p0, Lcom/arcsoft/camera/engine/def/MCameraInfo;->mOrientation:I

    return p0
.end method
