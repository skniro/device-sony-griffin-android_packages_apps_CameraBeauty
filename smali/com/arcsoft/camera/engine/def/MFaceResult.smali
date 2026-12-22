.class public Lcom/arcsoft/camera/engine/def/MFaceResult;
.super Ljava/lang/Object;
.source "MFaceResult.java"


# instance fields
.field public face:[Landroid/graphics/Rect;

.field public facenumber:I

.field public featureType:[I

.field frResult:[I

.field groupFaceCount:[I

.field public orientation:[I

.field public status:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    .line 62
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->orientation:[I

    .line 63
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->featureType:[I

    .line 64
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->frResult:[I

    .line 65
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->groupFaceCount:[I

    .line 66
    iput-object v0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    return-void
.end method
