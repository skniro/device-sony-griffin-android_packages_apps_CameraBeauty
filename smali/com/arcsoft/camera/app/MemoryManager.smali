.class public interface abstract Lcom/arcsoft/camera/app/MemoryManager;
.super Ljava/lang/Object;
.source "MemoryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;
    }
.end annotation


# static fields
.field public static final STATE_LOW_MEMORY:I = 0x1

.field public static final STATE_OK:I


# virtual methods
.method public abstract addListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V
.end method

.method public abstract getMaxAllowedNativeMemoryAllocation()I
.end method

.method public abstract queryMemory()Ljava/util/Map;
.end method

.method public abstract removeListener(Lcom/arcsoft/camera/app/MemoryManager$MemoryListener;)V
.end method
