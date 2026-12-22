.class Lcom/arcsoft/camera/PermissionActivity$1;
.super Ljava/lang/Object;
.source "PermissionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/PermissionActivity;->requestCustomPermission([Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/PermissionActivity;

.field final synthetic val$permissions:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/PermissionActivity;[Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/arcsoft/camera/PermissionActivity$1;->this$0:Lcom/arcsoft/camera/PermissionActivity;

    iput-object p2, p0, Lcom/arcsoft/camera/PermissionActivity$1;->val$permissions:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 73
    iget-object p2, p0, Lcom/arcsoft/camera/PermissionActivity$1;->this$0:Lcom/arcsoft/camera/PermissionActivity;

    iget-object p0, p0, Lcom/arcsoft/camera/PermissionActivity$1;->val$permissions:[Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p2, p0, v0}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    .line 76
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
