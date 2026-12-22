.class public Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
.super Ljava/lang/Object;
.source "PermissionUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/utils/PermissionUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionRequestTask"
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private explain:Ljava/lang/String;

.field private permissionDeniedRunnable:Ljava/lang/Runnable;

.field private permissionGrantedRunnable:Ljava/lang/Runnable;

.field private permissions:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    return-object p1
.end method

.method static synthetic access$102(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;[Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    return-object p1
.end method

.method private destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 178
    iput-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    .line 179
    iput-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    .line 180
    iput-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionDeniedRunnable:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 7

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    .line 110
    iget-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    array-length v1, v0

    const-string v2, "permissions"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    aget-object v0, v0, v3

    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 112
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 113
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    const-class v3, Lcom/arcsoft/camera/PermissionActivity;

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 114
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    invoke-static {p0}, Lcom/arcsoft/camera/utils/PermissionUtil;->access$202(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    .line 116
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 118
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_1

    .line 120
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    array-length v1, v0

    if-ne v1, v4, :cond_3

    aget-object v0, v0, v3

    const-string v1, "android.permission.WRITE_SETTINGS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-static {v0}, Landroid/provider/Settings$System;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 122
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 123
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    const-class v3, Lcom/arcsoft/camera/PermissionActivity;

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 124
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 125
    invoke-static {p0}, Lcom/arcsoft/camera/utils/PermissionUtil;->access$202(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    .line 126
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 128
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_1

    .line 131
    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 132
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    array-length v4, v1

    :goto_0
    if-ge v3, v4, :cond_5

    aget-object v5, v1, v3

    .line 133
    iget-object v6, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-static {v6, v5}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_4

    .line 135
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 138
    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_6

    .line 139
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 141
    :cond_6
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 142
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    const-class v3, Lcom/arcsoft/camera/PermissionActivity;

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 143
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    instance-of v1, v1, Landroid/app/Activity;

    if-nez v1, :cond_7

    const/high16 v1, 0x10000000

    .line 144
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 146
    :cond_7
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 147
    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->explain:Ljava/lang/String;

    const-string v2, "explain"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    invoke-static {p0}, Lcom/arcsoft/camera/utils/PermissionUtil;->access$202(Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;

    .line 150
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 153
    :cond_8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x12

    if-lt v0, v1, :cond_a

    .line 154
    iget-object v0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissions:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ManifestPermission;->isPermissionGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 155
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 157
    :cond_9
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionDeniedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 160
    :cond_a
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :goto_1
    return-void
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->context:Landroid/content/Context;

    return-object p0
.end method

.method onPermissionGranted(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 166
    iget-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 167
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionDeniedRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 171
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 174
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->destroy()V

    return-void
.end method

.method public setRationalStr(Ljava/lang/String;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->explain:Ljava/lang/String;

    return-object p0
.end method

.method public setTaskOnPermissionDenied(Ljava/lang/Runnable;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionDeniedRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public setTaskOnPermissionGranted(Ljava/lang/Runnable;)Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;
    .locals 1

    const-string v0, "permissionGrantedRunnable is null"

    .line 97
    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 99
    iput-object p1, p0, Lcom/arcsoft/camera/utils/PermissionUtil$PermissionRequestTask;->permissionGrantedRunnable:Ljava/lang/Runnable;

    return-object p0
.end method
