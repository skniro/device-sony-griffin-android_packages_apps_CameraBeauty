.class public Lcom/arcsoft/camera/utils/MediaScannerNotifier;
.super Ljava/lang/Object;
.source "MediaScannerNotifier.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;


# instance fields
.field private mConnection:Landroid/media/MediaScannerConnection;

.field private mSrcPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public initScanner(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 19
    iput-object p2, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mSrcPath:Ljava/lang/String;

    .line 20
    new-instance p2, Landroid/media/MediaScannerConnection;

    invoke-direct {p2, p1, p0}, Landroid/media/MediaScannerConnection;-><init>(Landroid/content/Context;Landroid/media/MediaScannerConnection$MediaScannerConnectionClient;)V

    iput-object p2, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mConnection:Landroid/media/MediaScannerConnection;

    .line 21
    invoke-virtual {p2}, Landroid/media/MediaScannerConnection;->connect()V

    return-void
.end method

.method public onMediaScannerConnected()V
    .locals 2

    .line 26
    iget-object v0, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mConnection:Landroid/media/MediaScannerConnection;

    iget-object p0, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mSrcPath:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/media/MediaScannerConnection;->scanFile(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 32
    :try_start_0
    iput-object p1, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mSrcPath:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    iget-object p0, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mConnection:Landroid/media/MediaScannerConnection;

    invoke-virtual {p0}, Landroid/media/MediaScannerConnection;->disconnect()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lcom/arcsoft/camera/utils/MediaScannerNotifier;->mConnection:Landroid/media/MediaScannerConnection;

    invoke-virtual {p0}, Landroid/media/MediaScannerConnection;->disconnect()V

    .line 36
    throw p1
.end method
