.class public Lcom/arcsoft/camera/debug/LogUtil;
.super Ljava/lang/Object;
.source "LogUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/debug/LogUtil$Tag;
    }
.end annotation


# static fields
.field private static final CAMERA_DEBUG_LOG_LEVEL1:I = 0x1

.field private static final CAMERA_DEBUG_LOG_LEVEL2:I = 0x2

.field private static final CAMERA_LOGTAG_PREFIX:Ljava/lang/String; = "CAM_"

.field private static final KPI_LOG_FILE_PATH:Ljava/lang/String;

.field private static LOGLEVEL:I = 0x0

.field private static final STACK_LEVEL:I = 0x1

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 38
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "Log"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/debug/LogUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 v0, -0x1

    .line 69
    sput v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/.arcsoft/kpi_log.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/debug/LogUtil;->KPI_LOG_FILE_PATH:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static __FILE__()Ljava/lang/String;
    .locals 2

    .line 147
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    .line 148
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static __FUNC__()Ljava/lang/String;
    .locals 2

    .line 157
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    .line 158
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static __LINE__()I
    .locals 2

    .line 152
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x1

    .line 153
    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v0

    return v0
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 30
    sget-object v0, Lcom/arcsoft/camera/debug/LogUtil;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method public static d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    .locals 2

    .line 105
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 111
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 112
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method public static dumpToFile(Ljava/lang/String;)V
    .locals 4

    .line 163
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss:SSS "

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 164
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 165
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 166
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 167
    sget-object v0, Lcom/arcsoft/camera/debug/LogUtil;->KPI_LOG_FILE_PATH:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/arcsoft/camera/utils/FileUtil;->writeTextFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    .locals 2

    .line 93
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 94
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 99
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method public static getLogLevel()I
    .locals 1

    .line 89
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    return v0
.end method

.method public static i(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    .locals 2

    .line 117
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static i(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 2

    .line 123
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 124
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method public static initialize()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 77
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const-string v3, "getprop camera.arcsoft.debug"

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 78
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v2, -0x1

    .line 79
    sput v2, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    .line 80
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 82
    :catch_0
    invoke-static {}, Lcom/arcsoft/camera/debug/LogUtil;->__FILE__()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {}, Lcom/arcsoft/camera/debug/LogUtil;->__FUNC__()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const-string v4, "%s, get prop fail"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    :goto_0
    invoke-static {}, Lcom/arcsoft/camera/debug/LogUtil;->__FILE__()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {}, Lcom/arcsoft/camera/debug/LogUtil;->__FUNC__()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v1

    const-string v0, "%s, camera.arcsoft.debug level is %d"

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static intel(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V
    .locals 3

    .line 138
    sget v0, Lcom/arcsoft/camera/debug/LogUtil;->LOGLEVEL:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-lt v0, v1, :cond_1

    .line 142
    invoke-virtual {p0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    const-string v2, ")"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    return-void
.end method
