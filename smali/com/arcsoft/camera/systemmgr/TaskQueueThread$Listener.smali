.class public interface abstract Lcom/arcsoft/camera/systemmgr/TaskQueueThread$Listener;
.super Ljava/lang/Object;
.source "TaskQueueThread.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/TaskQueueThread;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Listener"
.end annotation


# virtual methods
.method public abstract onPause()V
.end method

.method public abstract onResume()V
.end method

.method public abstract onStart()V
.end method

.method public abstract onStop()V
.end method

.method public abstract onTaskDone(Lcom/arcsoft/camera/systemmgr/MyRunable;)V
.end method

.method public abstract onWaitNewTask()V
.end method
