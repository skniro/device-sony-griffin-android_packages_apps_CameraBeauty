.class Lcom/arcsoft/camera2/portability/CameraActions;
.super Ljava/lang/Object;
.source "CameraActions.java"


# static fields
.field public static final ACTION_ABORT_BURST_REPEATING:I = 0x25c

.field public static final ACTION_ADD_CALLBACK_BUFFER:I = 0x69

.field public static final ACTION_APPLY_SETTINGS:I = 0xcc

.field public static final ACTION_AUTO_FOCUS:I = 0x12d

.field public static final ACTION_CANCEL_AUTO_FOCUS:I = 0x12e

.field public static final ACTION_CANCEL_AUTO_FOCUS_FINISH:I = 0x131

.field public static final ACTION_CAPTURE_BURST_REPEATING:I = 0x25b

.field public static final ACTION_CAPTURE_PHOTO:I = 0x259

.field public static final ACTION_CLOSE_PREVIEW_TEXTURE_ASYNC:I = 0x6d

.field public static final ACTION_ENABLE_SHUTTER_SOUND:I = 0x1f5

.field public static final ACTION_GET_PARAMETERS:I = 0xca

.field public static final ACTION_LOCK:I = 0x5

.field public static final ACTION_OPEN_CAMERA:I = 0x1

.field public static final ACTION_RECONNECT:I = 0x3

.field public static final ACTION_REFRESH_PARAMETERS:I = 0xcb

.field public static final ACTION_RELEASE:I = 0x2

.field public static final ACTION_REQUEST_AUTO_PREVIEW:I = 0x25e

.field public static final ACTION_SET_AUTO_FOCUS_MOVE_CALLBACK:I = 0x12f

.field public static final ACTION_SET_DISPLAY_ORIENTATION:I = 0x1f6

.field public static final ACTION_SET_ERROR_CALLBACK:I = 0x1d3

.field public static final ACTION_SET_FACE_DETECTION_LISTENER:I = 0x1cd

.field public static final ACTION_SET_JPEG_ORIENTATION:I = 0x1f7

.field public static final ACTION_SET_MEDIARECORDER_ASYNC:I = 0x6a

.field public static final ACTION_SET_ONE_SHOT_PREVIEW_CALLBACK:I = 0x6c

.field public static final ACTION_SET_PARAMETERS:I = 0xc9

.field public static final ACTION_SET_PREVIEW_CALLBACK_WITH_BUFFER:I = 0x68

.field public static final ACTION_SET_PREVIEW_TEXTURE_ASYNC:I = 0x65

.field public static final ACTION_SET_ZOOM_CHANGE_LISTENER:I = 0x130

.field public static final ACTION_START_FACE_DETECTION:I = 0x1cf

.field public static final ACTION_START_PREVIEW_ASYNC:I = 0x66

.field public static final ACTION_STOP_FACE_DETECTION:I = 0x1d0

.field public static final ACTION_STOP_PREVIEW:I = 0x67

.field public static final ACTION_SWITCH_BURST_REPEATING:I = 0x25d

.field public static final ACTION_UNLOCK:I = 0x4

.field public static final ACTION_UPDATE_CAPABILITIES:I = 0x25a


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method public static stringify(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const/4 v0, 0x4

    if-eq p0, v0, :cond_a

    const/4 v0, 0x5

    if-eq p0, v0, :cond_9

    const/16 v0, 0x6c

    if-eq p0, v0, :cond_8

    const/16 v0, 0x6d

    if-eq p0, v0, :cond_7

    const/16 v0, 0x1cd

    if-eq p0, v0, :cond_6

    const/16 v0, 0x1d3

    if-eq p0, v0, :cond_5

    const/16 v0, 0x25e

    if-eq p0, v0, :cond_4

    const/16 v0, 0x1cf

    if-eq p0, v0, :cond_3

    const/16 v0, 0x1d0

    if-eq p0, v0, :cond_2

    const/16 v0, 0x259

    if-eq p0, v0, :cond_1

    const/16 v0, 0x25a

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    packed-switch p0, :pswitch_data_3

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "SET_JPEG_ORIENTATION"

    return-object p0

    :pswitch_1
    const-string p0, "SET_DISPLAY_ORIENTATION"

    return-object p0

    :pswitch_2
    const-string p0, "ENABLE_SHUTTER_SOUND"

    return-object p0

    :pswitch_3
    const-string p0, "CANCEL_AUTO_FOCUS_FINISH"

    return-object p0

    :pswitch_4
    const-string p0, "SET_ZOOM_CHANGE_LISTENER"

    return-object p0

    :pswitch_5
    const-string p0, "SET_AUTO_FOCUS_MOVE_CALLBACK"

    return-object p0

    :pswitch_6
    const-string p0, "CANCEL_AUTO_FOCUS"

    return-object p0

    :pswitch_7
    const-string p0, "AUTO_FOCUS"

    return-object p0

    :pswitch_8
    const-string p0, "APPLY_SETTINGS"

    return-object p0

    :pswitch_9
    const-string p0, "REFRESH_PARAMETERS"

    return-object p0

    :pswitch_a
    const-string p0, "GET_PARAMETERS"

    return-object p0

    :pswitch_b
    const-string p0, "SET_PARAMETERS"

    return-object p0

    :pswitch_c
    const-string p0, "SET_MEDIARECORDER_ASYNC"

    return-object p0

    :pswitch_d
    const-string p0, "ADD_CALLBACK_BUFFER"

    return-object p0

    :pswitch_e
    const-string p0, "SET_PREVIEW_CALLBACK_WITH_BUFFER"

    return-object p0

    :pswitch_f
    const-string p0, "STOP_PREVIEW"

    return-object p0

    :pswitch_10
    const-string p0, "START_PREVIEW_ASYNC"

    return-object p0

    :pswitch_11
    const-string p0, "SET_PREVIEW_TEXTURE_ASYNC"

    return-object p0

    :cond_0
    const-string p0, "UPDATE_CAPABILITIES"

    return-object p0

    :cond_1
    const-string p0, "CAPTURE_PHOTO"

    return-object p0

    :cond_2
    const-string p0, "STOP_FACE_DETECTION"

    return-object p0

    :cond_3
    const-string p0, "START_FACE_DETECTION"

    return-object p0

    :cond_4
    const-string p0, "REQUEST_AUTO_PREVIEW"

    return-object p0

    :cond_5
    const-string p0, "SET_ERROR_CALLBACK"

    return-object p0

    :cond_6
    const-string p0, "SET_FACE_DETECTION_LISTENER"

    return-object p0

    :cond_7
    const-string p0, "CLOSE_PREVIEW_TEXTURE_ASYNC"

    return-object p0

    :cond_8
    const-string p0, "SET_ONE_SHOT_PREVIEW_CALLBACK"

    return-object p0

    :cond_9
    const-string p0, "LOCK"

    return-object p0

    :cond_a
    const-string p0, "UNLOCK"

    return-object p0

    :cond_b
    const-string p0, "RECONNECT"

    return-object p0

    :cond_c
    const-string p0, "RELEASE"

    return-object p0

    :cond_d
    const-string p0, "OPEN_CAMERA"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc9
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x12d
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1f5
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
