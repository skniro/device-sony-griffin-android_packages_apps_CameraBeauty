.class public Lcom/arcsoft/camera/ui/DialogManager;
.super Ljava/lang/Object;
.source "DialogManager.java"


# static fields
.field public static final ERROR_DEVICE_NOT_AVAILABLE:I = 0x11

.field public static final ERROR_FATAL:I = 0x13

.field public static final ERROR_FATAL_SD_PHOTO:I = 0x15

.field public static final ERROR_FATAL_SD_VIDEO:I = 0x16

.field public static final ERROR_MAX_FILE_SIZE_SAVE_FAILED:I = 0xf

.field public static final ERROR_MEMORY_FULL:I = 0x4

.field public static final ERROR_MEMORY_FULL_SAVE_FAILED:I = 0xe

.field public static final ERROR_MEMORY_IMS_FULL:I = 0x7

.field public static final ERROR_MEMORY_IMS_UNAVAILABLE:I = 0x6

.field public static final ERROR_MEMORY_UNAVAILABLE:I = 0x5

.field public static final ERROR_MMS_REC_SIZE_LIMIT:I = 0x14

.field public static final ERROR_SAVE_FILE:I = 0x2

.field public static final ERROR_STORE_FAIL:I = 0xd

.field public static final ERROR_USE_OF_CAMERA_NOT_AUTHORIZED:I = 0x12

.field public static final ERROR_VIDEO_REC:I = 0x1

.field public static final NOTE_BATTERY_LOW_INFO:I = 0xa

.field public static final NOTE_BATTERY_LOW_RECORDING:I = 0xb

.field public static final NOTE_BATTERY_LOW_USING:I = 0xc

.field public static final NOTE_HIGH_TEMP_INFO:I = 0x9

.field public static final NOTE_HIGH_TEMP_SHUTTING_DOWN:I = 0x8

.field public static final NOTE_MAX_RECORDING_TIME_SAVE_FAILED:I = 0x10


# instance fields
.field private final DIALOG_STRINGS:[[I

.field private final MSG_STRING:[I

.field private final PREFS_NAME:Ljava/lang/String;

.field private final SKIP_BATTERY_MESSAGE_PREF:Ljava/lang/String;

.field private final SKIP_TEMPERATURE_MESSAGE_PREF:Ljava/lang/String;

.field private activity:Landroid/app/Activity;

.field private bNoteBatteryLowInfo:Z

.field private bNoteHighTempInfo:Z

.field private dialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 5

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "skipTemperatureMessage"

    .line 26
    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->SKIP_TEMPERATURE_MESSAGE_PREF:Ljava/lang/String;

    const-string v0, "skipBatteryMessage"

    .line 27
    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->SKIP_BATTERY_MESSAGE_PREF:Ljava/lang/String;

    const-string v0, "CameraPref"

    .line 28
    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->PREFS_NAME:Ljava/lang/String;

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteHighTempInfo:Z

    .line 52
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteBatteryLowInfo:Z

    const/16 v1, 0x17

    new-array v1, v1, [[I

    const/4 v2, 0x2

    new-array v3, v2, [I

    .line 54
    fill-array-data v3, :array_0

    const/4 v4, 0x0

    aput-object v3, v1, v4

    new-array v3, v2, [I

    fill-array-data v3, :array_1

    aput-object v3, v1, v0

    new-array v0, v2, [I

    fill-array-data v0, :array_2

    aput-object v0, v1, v2

    new-array v0, v2, [I

    fill-array-data v0, :array_3

    const/4 v3, 0x3

    aput-object v0, v1, v3

    new-array v0, v2, [I

    fill-array-data v0, :array_4

    const/4 v4, 0x4

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_5

    const/4 v4, 0x5

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_6

    const/4 v4, 0x6

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_7

    const/4 v4, 0x7

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_8

    const/16 v4, 0x8

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_9

    const/16 v4, 0x9

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_a

    const/16 v4, 0xa

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_b

    const/16 v4, 0xb

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_c

    const/16 v4, 0xc

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_d

    const/16 v4, 0xd

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_e

    const/16 v4, 0xe

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_f

    const/16 v4, 0xf

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_10

    const/16 v4, 0x10

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_11

    const/16 v4, 0x11

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_12

    const/16 v4, 0x12

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_13

    const/16 v4, 0x13

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_14

    const/16 v4, 0x14

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_15

    const/16 v4, 0x15

    aput-object v0, v1, v4

    new-array v0, v2, [I

    fill-array-data v0, :array_16

    const/16 v2, 0x16

    aput-object v0, v1, v2

    iput-object v1, p0, Lcom/arcsoft/camera/ui/DialogManager;->DIALOG_STRINGS:[[I

    new-array v0, v3, [I

    .line 80
    fill-array-data v0, :array_17

    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->MSG_STRING:[I

    .line 88
    iput-object p1, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_3
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_4
    .array-data 4
        0x7f100056
        0x7f100053
    .end array-data

    :array_5
    .array-data 4
        0x7f100056
        0x7f100057
    .end array-data

    :array_6
    .array-data 4
        0x7f100056
        0x7f100055
    .end array-data

    :array_7
    .array-data 4
        0x7f100056
        0x7f100054
    .end array-data

    :array_8
    .array-data 4
        0x7f100048
        0x7f100052
    .end array-data

    :array_9
    .array-data 4
        0x7f100048
        0x7f100051
    .end array-data

    :array_a
    .array-data 4
        0x7f100048
        0x7f100045
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_c
    .array-data 4
        0x7f100048
        0x7f100047
    .end array-data

    :array_d
    .array-data 4
        0x7f100056
        0x7f100078
    .end array-data

    :array_e
    .array-data 4
        0x7f100056
        0x7f10005c
    .end array-data

    :array_f
    .array-data 4
        0x7f100056
        0x7f100046
    .end array-data

    :array_10
    .array-data 4
        0x7f100048
        0x7f10005b
    .end array-data

    :array_11
    .array-data 4
        0x7f10004c
        0x7f10004b
    .end array-data

    :array_12
    .array-data 4
        0x7f10004c
        0x7f100080
    .end array-data

    :array_13
    .array-data 4
        0x7f10004c
        0x7f10004f
    .end array-data

    :array_14
    .array-data 4
        0x7f10004c
        0x7f100058
    .end array-data

    :array_15
    .array-data 4
        0x7f10004c
        0x7f10004d
    .end array-data

    :array_16
    .array-data 4
        0x7f10004c
        0x7f10004e
    .end array-data

    :array_17
    .array-data 4
        0x0
        0x7f100050
        0x0
    .end array-data
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/DialogManager;)Landroid/app/Activity;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method private blackOutBackground()V
    .locals 2

    .line 278
    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 279
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const v1, 0x3f19999a    # 0.6f

    .line 280
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/4 v1, 0x2

    .line 281
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 282
    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method private readOutContent(Landroid/view/accessibility/AccessibilityManager;Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 260
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 262
    new-instance v0, Lcom/arcsoft/camera/ui/DialogManager$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/arcsoft/camera/ui/DialogManager$5;-><init>(Lcom/arcsoft/camera/ui/DialogManager;Landroid/view/accessibility/AccessibilityManager;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 272
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/DialogManager$5;->start()V

    :cond_0
    return-void
.end method


# virtual methods
.method public isShowing()Z
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p0

    return p0
.end method

.method public showDialog(I)V
    .locals 12

    if-lez p1, :cond_10

    const/16 v0, 0x16

    if-le p1, v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/16 v0, 0x9

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 102
    iget-boolean v2, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteHighTempInfo:Z

    if-nez v2, :cond_1

    return-void

    .line 104
    :cond_1
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteHighTempInfo:Z

    :cond_2
    const/16 v2, 0xa

    if-ne p1, v2, :cond_4

    .line 109
    iget-boolean v3, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteBatteryLowInfo:Z

    if-nez v3, :cond_3

    return-void

    .line 111
    :cond_3
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/DialogManager;->bNoteBatteryLowInfo:Z

    .line 114
    :cond_4
    iget-object v3, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v3

    if-eqz v3, :cond_5

    return-void

    .line 117
    :cond_5
    iget-object v3, p0, Lcom/arcsoft/camera/ui/DialogManager;->DIALOG_STRINGS:[[I

    aget-object v4, v3, p1

    aget v4, v4, v1

    .line 118
    aget-object v3, v3, p1

    const/4 v5, 0x1

    aget v3, v3, v5

    if-lez v4, :cond_10

    if-gtz v3, :cond_6

    goto/16 :goto_4

    .line 122
    :cond_6
    new-instance v6, Landroid/app/AlertDialog$Builder;

    iget-object v7, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    const v8, 0x10302d1

    invoke-direct {v6, v7, v8}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 123
    invoke-virtual {v6, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 124
    invoke-virtual {v6, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 127
    iget-object v3, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    const-string v4, "accessibility"

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/accessibility/AccessibilityManager;

    .line 128
    invoke-static {}, Landroid/view/accessibility/AccessibilityEvent;->obtain()Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v4

    const/16 v7, 0x4000

    .line 129
    invoke-virtual {v4, v7}, Landroid/view/accessibility/AccessibilityEvent;->setEventType(I)V

    .line 130
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v7

    iget-object v8, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    iget-object v9, p0, Lcom/arcsoft/camera/ui/DialogManager;->DIALOG_STRINGS:[[I

    aget-object v9, v9, p1

    aget v5, v9, v5

    invoke-virtual {v8, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v5, " button"

    const v7, 0x7f10005f

    if-eq p1, v0, :cond_c

    if-ne p1, v2, :cond_7

    goto/16 :goto_1

    :cond_7
    const/16 v0, 0x8

    if-eq p1, v0, :cond_b

    const/16 v0, 0xb

    if-eq p1, v0, :cond_b

    const/16 v0, 0xc

    if-ne p1, v0, :cond_8

    goto :goto_0

    :cond_8
    const/16 v0, 0x10

    if-gt p1, v0, :cond_a

    .line 189
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->isSecureCamera()Z

    move-result v0

    if-nez v0, :cond_9

    .line 191
    new-instance v0, Lcom/arcsoft/camera/ui/DialogManager$3;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/DialogManager$3;-><init>(Lcom/arcsoft/camera/ui/DialogManager;)V

    invoke-virtual {v6, v7, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 198
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v2, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    :cond_9
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    .line 201
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_e

    .line 202
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_3

    .line 207
    :cond_a
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    .line 208
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_e

    .line 209
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_3

    .line 169
    :cond_b
    :goto_0
    new-instance v0, Lcom/arcsoft/camera/ui/DialogManager$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/DialogManager$2;-><init>(Lcom/arcsoft/camera/ui/DialogManager;)V

    invoke-virtual {v6, v7, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 177
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v2, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    .line 181
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_e

    .line 182
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_3

    .line 137
    :cond_c
    :goto_1
    iget-object v2, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v8, 0x7f0c0031

    const/4 v9, 0x0

    .line 138
    invoke-virtual {v2, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v8, 0x7f090086

    .line 139
    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/CheckBox;

    .line 140
    iget-object v9, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    const v10, 0x8000

    const-string v11, "CameraPref"

    invoke-virtual {v9, v11, v10}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    if-ne p1, v0, :cond_d

    const-string v0, "skipTemperatureMessage"

    goto :goto_2

    :cond_d
    const-string v0, "skipBatteryMessage"

    .line 141
    :goto_2
    invoke-interface {v9, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 143
    invoke-virtual {v6, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 144
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    const v9, 0x7f100049

    invoke-virtual {v2, v9}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    new-instance v1, Lcom/arcsoft/camera/ui/DialogManager$1;

    invoke-direct {v1, p0, p1, v8}, Lcom/arcsoft/camera/ui/DialogManager$1;-><init>(Lcom/arcsoft/camera/ui/DialogManager;ILandroid/widget/CheckBox;)V

    invoke-virtual {v6, v7, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 159
    invoke-virtual {v4}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v8, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    .line 161
    iget-object v1, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_e

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_e

    .line 162
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 212
    :cond_e
    :goto_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 213
    invoke-direct {p0, v3, v4}, Lcom/arcsoft/camera/ui/DialogManager;->readOutContent(Landroid/view/accessibility/AccessibilityManager;Landroid/view/accessibility/AccessibilityEvent;)V

    .line 216
    :cond_f
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/arcsoft/camera/utils/CameraUtils;->setNavigationBarToNormal(Landroid/app/Activity;)V

    .line 217
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->dialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/arcsoft/camera/ui/DialogManager$4;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/ui/DialogManager$4;-><init>(Lcom/arcsoft/camera/ui/DialogManager;I)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 231
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/DialogManager;->blackOutBackground()V

    :cond_10
    :goto_4
    return-void
.end method

.method public showMSG(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    return-void

    .line 248
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/DialogManager;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/arcsoft/camera/ui/DialogManager;->MSG_STRING:[I

    aget p0, p0, p1

    const/4 p1, 0x0

    invoke-static {v0, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
