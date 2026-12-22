.class Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;
.super Ljava/lang/Object;
.source "MediaSaverImpl.java"

# interfaces
.implements Lcom/arcsoft/camera/systemmgr/MyRunable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/MediaSaverImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VideoSaveTask"
.end annotation


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContentValues:Landroid/content/ContentValues;

.field private final mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

.field private mPath:Ljava/lang/String;

.field final synthetic this$0:Lcom/arcsoft/camera/MediaSaverImpl;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/MediaSaverImpl;Ljava/lang/String;Landroid/content/ContentValues;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->this$0:Lcom/arcsoft/camera/MediaSaverImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p2, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mPath:Ljava/lang/String;

    .line 190
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1, p3}, Landroid/content/ContentValues;-><init>(Landroid/content/ContentValues;)V

    iput-object p1, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentValues:Landroid/content/ContentValues;

    .line 191
    iput-object p4, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    .line 192
    iput-object p5, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentResolver:Landroid/content/ContentResolver;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "content://media/external/video/media"

    .line 199
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 200
    iget-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentValues:Landroid/content/ContentValues;

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 202
    iget-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentValues:Landroid/content/ContentValues;

    const-string v3, "_data"

    invoke-virtual {v2, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 203
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 204
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mPath:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 205
    iput-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mPath:Ljava/lang/String;

    .line 207
    :cond_0
    iget-object v2, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v3, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mContentValues:Landroid/content/ContentValues;

    invoke-virtual {v2, v1, v3, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 209
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 213
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/MediaSaverImpl$VideoSaveTask;->mListener:Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;

    if-eqz p0, :cond_1

    .line 214
    invoke-interface {p0, v0}, Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;->onMediaSaved(Landroid/net/Uri;)V

    :cond_1
    return-void
.end method
