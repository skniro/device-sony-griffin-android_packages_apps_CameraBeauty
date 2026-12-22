.class public Lcom/arcsoft/camera/WizardActivity;
.super Landroid/app/Activity;
.source "WizardActivity.java"


# static fields
.field private static final KEY_FIRST_LAUNCH:Ljava/lang/String; = "first_launch"

.field private static final PERMISSIONS:[Ljava/lang/String;

.field public static final PERMISSION_RESULT:Ljava/lang/String; = "com.sonyericsson.android.camera.permission.result"

.field private static final REQUESTING_PERMISSION_KEY:Ljava/lang/String; = "com.sonyericsson.android.camera.REQUESTING_PERMISSION_KEY"

.field private static final REQUEST_PERMISSIONS:I = 0x1

.field public static final WIZARD_REQUEST_CODE:I = 0x10


# instance fields
.field private clickListener:Landroid/view/View$OnClickListener;

.field private mIsNeedPermission:Z

.field private mIsRequestingPermission:Z

.field private mIsSecureCamera:Z

.field private mOrientation:I

.field private mPopUpDlg:Z

.field private orientationEventListener:Landroid/view/OrientationEventListener;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "android.permission.CAMERA"

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v3, "android.permission.READ_MEDIA_IMAGES"

    const-string v4, "android.permission.READ_MEDIA_VIDEO"

    .line 47
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/arcsoft/camera/WizardActivity;->PERMISSIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    .line 40
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    const/4 v1, 0x0

    .line 41
    iput-boolean v1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    .line 42
    iput v1, p0, Lcom/arcsoft/camera/WizardActivity;->mOrientation:I

    .line 45
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mPopUpDlg:Z

    .line 56
    new-instance v0, Lcom/arcsoft/camera/WizardActivity$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/WizardActivity$1;-><init>(Lcom/arcsoft/camera/WizardActivity;)V

    iput-object v0, p0, Lcom/arcsoft/camera/WizardActivity;->clickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/WizardActivity;)Landroid/view/OrientationEventListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/arcsoft/camera/WizardActivity;->orientationEventListener:Landroid/view/OrientationEventListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/WizardActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->requestPermission()V

    return-void
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/WizardActivity;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsSecureCamera:Z

    return p1
.end method

.method static synthetic access$302(Lcom/arcsoft/camera/WizardActivity;I)I
    .locals 0

    .line 34
    iput p1, p0, Lcom/arcsoft/camera/WizardActivity;->mOrientation:I

    return p1
.end method

.method private blackOutBackground(Landroid/app/AlertDialog;)V
    .locals 1

    .line 340
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 341
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 342
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/4 v0, 0x2

    .line 343
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 344
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method private checkPermission()Z
    .locals 1

    const-string v0, "android.permission.CAMERA"

    .line 106
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    .line 107
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_MEDIA_IMAGES"

    .line 108
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    .line 109
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private isFirstLaunch()Z
    .locals 2

    .line 276
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "first_launch"

    const/4 v1, 0x1

    .line 277
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private requestPermission()V
    .locals 6

    .line 167
    iget-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    if-eqz v0, :cond_0

    return-void

    .line 170
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "android.permission.CAMERA"

    .line 171
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1

    .line 172
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    .line 175
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    .line 176
    invoke-virtual {p0, v2}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_2

    .line 177
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 178
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v1, "android.permission.READ_MEDIA_IMAGES"

    .line 181
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_3

    .line 182
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string v1, "android.permission.READ_MEDIA_VIDEO"

    .line 185
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/WizardActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_4

    .line 186
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    const/4 v1, 0x0

    .line 191
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_5

    .line 192
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, [Ljava/lang/String;

    .line 195
    :cond_5
    iget v0, p0, Lcom/arcsoft/camera/WizardActivity;->mOrientation:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_6

    move v0, v3

    goto :goto_0

    :cond_6
    move v0, v2

    :goto_0
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->setRequestedOrientation(I)V

    .line 198
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v0, v4, :cond_9

    .line 199
    iput-boolean v3, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    .line 200
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_8

    if-nez v1, :cond_7

    .line 201
    sget-object v1, Lcom/arcsoft/camera/WizardActivity;->PERMISSIONS:[Ljava/lang/String;

    :cond_7
    invoke-virtual {p0, v1, v3}, Lcom/arcsoft/camera/WizardActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_1

    .line 203
    :cond_8
    iput-boolean v2, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    .line 204
    invoke-virtual {p0}, Lcom/arcsoft/camera/WizardActivity;->finish()V

    goto :goto_1

    .line 206
    :cond_9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    if-lt v0, v5, :cond_c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_c

    .line 207
    iget-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsSecureCamera:Z

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 208
    iput-boolean v2, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    .line 209
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->showPermissionDialog()V

    goto :goto_1

    .line 211
    :cond_a
    iput-boolean v3, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    .line 212
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->checkPermission()Z

    move-result v0

    if-eqz v0, :cond_c

    if-nez v1, :cond_b

    .line 213
    sget-object v1, Lcom/arcsoft/camera/WizardActivity;->PERMISSIONS:[Ljava/lang/String;

    :cond_b
    invoke-virtual {p0, v1, v3}, Lcom/arcsoft/camera/WizardActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_c
    :goto_1
    return-void
.end method

.method private setFirstLaunch(Z)V
    .locals 2

    .line 281
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "first_launch"

    const/4 v1, 0x1

    .line 282
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 283
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private showPermissionDialog()V
    .locals 9

    .line 288
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const v1, 0x7f100067

    .line 289
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0c0032

    const/4 v2, 0x0

    .line 290
    invoke-static {p0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 291
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 292
    new-instance v2, Lcom/arcsoft/camera/WizardActivity$4;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera/WizardActivity$4;-><init>(Lcom/arcsoft/camera/WizardActivity;)V

    const v3, 0x7f100042

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 299
    new-instance v2, Lcom/arcsoft/camera/WizardActivity$5;

    invoke-direct {v2, p0}, Lcom/arcsoft/camera/WizardActivity$5;-><init>(Lcom/arcsoft/camera/WizardActivity;)V

    const v3, 0x7f100064

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 308
    invoke-virtual {p0}, Lcom/arcsoft/camera/WizardActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    .line 310
    invoke-virtual {v2, v3}, Landroid/content/pm/PackageManager;->getAllPermissionGroups(I)Ljava/util/List;

    move-result-object v4

    .line 311
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PermissionGroupInfo;

    .line 312
    invoke-virtual {v5, v2}, Landroid/content/pm/PermissionGroupInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 313
    iget-object v7, v5, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    const-string v8, "android.permission-group.CAMERA"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const v5, 0x7f090078

    .line 314
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 315
    :cond_1
    iget-object v7, v5, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    const-string v8, "android.permission-group.STORAGE"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const v5, 0x7f0901e7

    .line 316
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 317
    :cond_2
    iget-object v5, v5, Landroid/content/pm/PermissionGroupInfo;->name:Ljava/lang/String;

    const-string v7, "android.permission-group.LOCATION"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x7f090115

    .line 318
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 321
    :cond_3
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 322
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 323
    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-nez v1, :cond_4

    .line 324
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 325
    :cond_4
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 329
    new-instance v1, Lcom/arcsoft/camera/WizardActivity$6;

    invoke-direct {v1, p0}, Lcom/arcsoft/camera/WizardActivity$6;-><init>(Lcom/arcsoft/camera/WizardActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 336
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->blackOutBackground(Landroid/app/AlertDialog;)V

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 3

    .line 264
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->isFirstLaunch()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 265
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->setFirstLaunch(Z)V

    .line 268
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 269
    iget-boolean v1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    const-string v2, "com.sonyericsson.android.camera.permission.result"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 v1, 0x10

    .line 270
    invoke-virtual {p0, v1, v0}, Lcom/arcsoft/camera/WizardActivity;->setResult(ILandroid/content/Intent;)V

    .line 272
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 361
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->requestPermission()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 67
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    const-string v1, "com.sonyericsson.android.camera.REQUESTING_PERMISSION_KEY"

    .line 69
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    :cond_0
    const p1, 0x7f0c0080

    .line 72
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/WizardActivity;->setContentView(I)V

    const-string p1, "keyguard"

    .line 74
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/WizardActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/KeyguardManager;

    .line 75
    invoke-virtual {p1}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsSecureCamera:Z

    if-eqz v0, :cond_1

    .line 77
    new-instance v0, Lcom/arcsoft/camera/WizardActivity$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/WizardActivity$2;-><init>(Lcom/arcsoft/camera/WizardActivity;)V

    invoke-virtual {p1, p0, v0}, Landroid/app/KeyguardManager;->requestDismissKeyguard(Landroid/app/Activity;Landroid/app/KeyguardManager$KeyguardDismissCallback;)V

    .line 96
    :cond_1
    iget-boolean p1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsSecureCamera:Z

    if-eqz p1, :cond_2

    .line 97
    invoke-virtual {p0}, Lcom/arcsoft/camera/WizardActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 98
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 99
    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v1, 0x80000

    or-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 100
    invoke-virtual {p0, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_2
    return-void
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x1b

    if-ne v0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 355
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onPause()V
    .locals 1

    .line 114
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x1

    .line 115
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mPopUpDlg:Z

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 4

    const/4 v0, 0x0

    .line 221
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    const/4 v1, 0x1

    if-ne p1, v1, :cond_8

    .line 223
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    .line 225
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt p1, v2, :cond_3

    .line 226
    iput-boolean v1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    if-eqz p2, :cond_6

    if-eqz p3, :cond_6

    move p1, v0

    .line 229
    :goto_0
    array-length v2, p2

    if-ge p1, v2, :cond_1

    .line 230
    aget v2, p3, p1

    if-eqz v2, :cond_0

    .line 231
    aget-object v2, p2, p1

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    move p1, v1

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_1
    if-lez p1, :cond_2

    move v0, v1

    .line 238
    :cond_2
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    goto :goto_3

    .line 241
    :cond_3
    array-length p1, p3

    if-lez p1, :cond_5

    .line 242
    array-length p1, p3

    :goto_2
    if-ge v0, p1, :cond_6

    aget p2, p3, v0

    if-eqz p2, :cond_4

    .line 244
    iput-boolean v1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    goto :goto_3

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 249
    :cond_5
    iput-boolean v1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    .line 253
    :cond_6
    :goto_3
    iget-boolean p1, p0, Lcom/arcsoft/camera/WizardActivity;->mIsNeedPermission:Z

    if-eqz p1, :cond_7

    iget-boolean p1, p0, Lcom/arcsoft/camera/WizardActivity;->mPopUpDlg:Z

    if-eqz p1, :cond_7

    .line 254
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->showPermissionDialog()V

    goto :goto_4

    .line 257
    :cond_7
    invoke-virtual {p0}, Lcom/arcsoft/camera/WizardActivity;->finish()V

    :cond_8
    :goto_4
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 160
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 161
    iget-boolean p0, p0, Lcom/arcsoft/camera/WizardActivity;->mIsRequestingPermission:Z

    const-string v0, "com.sonyericsson.android.camera.REQUESTING_PERMISSION_KEY"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method protected onStart()V
    .locals 4

    .line 120
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const v0, 0x7f090234

    .line 122
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/WizardActivity;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "accessibility"

    .line 125
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/WizardActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    .line 126
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 127
    invoke-static {}, Landroid/view/accessibility/AccessibilityEvent;->obtain()Landroid/view/accessibility/AccessibilityEvent;

    move-result-object v1

    const/16 v2, 0x4000

    .line 128
    invoke-virtual {v1, v2}, Landroid/view/accessibility/AccessibilityEvent;->setEventType(I)V

    .line 129
    invoke-virtual {v1}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object v2

    const v3, 0x7f100083

    invoke-virtual {p0, v3}, Lcom/arcsoft/camera/WizardActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityManager;->sendAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 133
    :cond_0
    new-instance v0, Lcom/arcsoft/camera/WizardActivity$3;

    invoke-direct {v0, p0, p0}, Lcom/arcsoft/camera/WizardActivity$3;-><init>(Lcom/arcsoft/camera/WizardActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/WizardActivity;->orientationEventListener:Landroid/view/OrientationEventListener;

    .line 150
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->enable()V

    .line 152
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->isFirstLaunch()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 153
    iput-boolean v0, p0, Lcom/arcsoft/camera/WizardActivity;->mPopUpDlg:Z

    .line 154
    invoke-direct {p0}, Lcom/arcsoft/camera/WizardActivity;->requestPermission()V

    :cond_1
    return-void
.end method
