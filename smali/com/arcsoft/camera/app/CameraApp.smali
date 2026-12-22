.class public Lcom/arcsoft/camera/app/CameraApp;
.super Landroid/app/Application;
.source "CameraApp.java"

# interfaces
.implements Lcom/arcsoft/camera/app/CameraServices;


# static fields
.field private static final DATA_PATH:Ljava/lang/String; = "/data/data/com.arcsoft.camera2/"

.field private static final DATA_RES:Ljava/lang/String; = "data/"

.field private static final DATA_ZIP:Ljava/lang/String; = "data.zip"

.field private static final DST_DATA_PATH:Ljava/lang/String; = "/sdcard/.arcsoft/"

.field private static final WAIT_FOR_DEBUGGER_ON_START:Z = false

.field private static mContext:Landroid/content/Context;


# instance fields
.field private mMediaSaver:Lcom/arcsoft/camera/app/MediaSaver;

.field private mMemoryManager:Lcom/arcsoft/camera/app/MemoryManagerImpl;

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/app/CameraApp;Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/CameraApp;->copyData(Ljava/lang/ClassLoader;Ljava/lang/String;)V

    return-void
.end method

.method private clearNotifications()V
    .locals 1

    const-string v0, "notification"

    .line 94
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/app/CameraApp;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 96
    invoke-virtual {p0}, Landroid/app/NotificationManager;->cancelAll()V

    :cond_0
    return-void
.end method

.method private copyData(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .locals 2

    .line 113
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.arcsoft.camera2/data/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 116
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    :try_start_0
    const-string p2, "/sdcard/.arcsoft/"

    .line 120
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/app/CameraApp;->unZIP(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 122
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 163
    sget-object v0, Lcom/arcsoft/camera/app/CameraApp;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private loadLib()V
    .locals 0

    const-string p0, "mpbase"

    .line 45
    invoke-static {p0}, Lcom/arcsoft/camera/utils/LibraryManager;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method private loadRes()V
    .locals 3

    .line 101
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraApp;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 102
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/arcsoft/camera/app/CameraApp$1;

    invoke-direct {v2, p0, v0}, Lcom/arcsoft/camera/app/CameraApp$1;-><init>(Lcom/arcsoft/camera/app/CameraApp;Ljava/lang/ClassLoader;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 108
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private unZIP(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    new-instance p0, Ljava/util/zip/ZipInputStream;

    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p1, 0x800

    new-array p1, p1, [B

    .line 131
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 132
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 133
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 134
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 136
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    .line 137
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_2
    const/4 v0, 0x0

    .line 142
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    :goto_1
    :try_start_1
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_3

    const/4 v1, 0x0

    .line 144
    invoke-virtual {v2, p1, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 146
    :cond_3
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_5

    :catch_2
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    .line 150
    :goto_2
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    if-eqz v2, :cond_0

    goto :goto_4

    :catch_3
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    .line 148
    :goto_3
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_0

    .line 153
    :goto_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    goto :goto_0

    :catchall_1
    move-exception p0

    move-object v0, v2

    :goto_5
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 155
    :cond_4
    throw p0

    .line 158
    :cond_5
    invoke-virtual {p0}, Ljava/util/zip/ZipInputStream;->close()V

    return-void
.end method


# virtual methods
.method public getMediaSaver()Lcom/arcsoft/camera/app/MediaSaver;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraApp;->mMediaSaver:Lcom/arcsoft/camera/app/MediaSaver;

    return-object p0
.end method

.method public getMemoryManager()Lcom/arcsoft/camera/app/MemoryManager;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraApp;->mMemoryManager:Lcom/arcsoft/camera/app/MemoryManagerImpl;

    return-object p0
.end method

.method public getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/arcsoft/camera/app/CameraApp;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    return-object p0
.end method

.method public onCreate()V
    .locals 2

    .line 55
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 56
    invoke-static {}, Lcom/arcsoft/camera/debug/LogUtil;->initialize()V

    .line 57
    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraApp;->loadLib()V

    .line 58
    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraApp;->loadRes()V

    .line 65
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/app/CameraApp;->mContext:Landroid/content/Context;

    .line 66
    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->initialize(Landroid/content/Context;)V

    .line 68
    new-instance v0, Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-direct {v0}, Lcom/arcsoft/camera/MediaSaverImpl;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraApp;->mMediaSaver:Lcom/arcsoft/camera/app/MediaSaver;

    .line 69
    invoke-virtual {p0}, Lcom/arcsoft/camera/app/CameraApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/app/CameraApp;->mMediaSaver:Lcom/arcsoft/camera/app/MediaSaver;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/app/MemoryManagerImpl;->create(Landroid/content/Context;Lcom/arcsoft/camera/app/MediaSaver;)Lcom/arcsoft/camera/app/MemoryManagerImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraApp;->mMemoryManager:Lcom/arcsoft/camera/app/MemoryManagerImpl;

    .line 70
    new-instance v0, Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/settings/SettingsManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/app/CameraApp;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 72
    invoke-direct {p0}, Lcom/arcsoft/camera/app/CameraApp;->clearNotifications()V

    return-void
.end method
