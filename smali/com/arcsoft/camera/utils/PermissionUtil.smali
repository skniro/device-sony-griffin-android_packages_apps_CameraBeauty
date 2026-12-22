.class public final Lcom/arcsoft/camera/utils/PermissionUtil;
.super Ljava/lang/Object;
.source "PermissionUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    }
.end annotation


# static fields
.field private static sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 0

    .line 17
    sput-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    return-object p0
.end method

.method public static declared-synchronized buildPermissionTask(Landroid/content/Context;[Ljava/lang/String;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 2

    const-class v0, Lcom/arcsoft/camera/utils/PermissionUtil;

    monitor-enter v0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 31
    :try_start_0
    array-length v1, p1

    if-eqz v1, :cond_0

    .line 34
    new-instance v1, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    invoke-direct {v1}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;-><init>()V

    .line 35
    invoke-static {v1, p0}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->access$002(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;Landroid/content/Context;)Landroid/content/Context;

    .line 36
    invoke-static {v1, p1}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->access$102(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;[Ljava/lang/String;)[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit v0

    return-object v1

    .line 32
    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "permissions can not be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 28
    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "context can not be null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized buildSystemAlertPermissionTask(Landroid/app/Activity;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 2

    const-class v0, Lcom/arcsoft/camera/utils/PermissionUtil;

    monitor-enter v0

    :try_start_0
    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    .line 42
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/arcsoft/camera/utils/PermissionUtil;->buildPermissionTask(Landroid/content/Context;[Ljava/lang/String;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    .line 56
    sget-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    .line 57
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p1

    .line 56
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->onPermissionGranted(Z)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    if-ne p0, p1, :cond_1

    .line 59
    sget-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    .line 60
    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result p1

    .line 59
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->onPermissionGranted(Z)V

    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 63
    sput-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    return-void
.end method

.method public static onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 48
    sget-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    if-eqz p0, :cond_0

    .line 49
    invoke-static {p2}, Lcom/arcsoft/camera/utils/PermissionUtil;->verifyPermissions([I)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->onPermissionGranted(Z)V

    const/4 p0, 0x0

    .line 50
    sput-object p0, Lcom/arcsoft/camera/utils/PermissionUtil;->sCurrentPermissionRequestTask:Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    :cond_0
    return-void
.end method

.method private static verifyPermissions([I)Z
    .locals 5

    .line 68
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    return v1

    .line 71
    :cond_0
    array-length v0, p0

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_2

    aget v4, p0, v3

    if-eqz v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method
