.class public interface abstract Lcom/arcsoft/camera/app/MediaSaver;
.super Ljava/lang/Object;
.source "MediaSaver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;,
        Lcom/arcsoft/camera/app/MediaSaver$QueueListener;
    }
.end annotation


# virtual methods
.method public abstract addImageFile([BLjava/lang/String;JLandroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
.end method

.method public abstract addImageFile([BLjava/lang/String;JLandroid/location/Location;ILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
.end method

.method public abstract addImageFile([BLjava/lang/String;Landroid/location/Location;IIILcom/arcsoft/camera/exif/ExifInterface;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
.end method

.method public abstract addQueueListener(Lcom/arcsoft/camera/app/MediaSaver$QueueListener;)V
.end method

.method public abstract addVideoFile(Ljava/lang/String;Landroid/content/ContentValues;Lcom/arcsoft/camera/app/MediaSaver$OnMediaSavedListener;Landroid/content/ContentResolver;)V
.end method

.method public abstract isQueueFull()Z
.end method
