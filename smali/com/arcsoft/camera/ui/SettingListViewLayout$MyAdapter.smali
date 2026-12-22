.class Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;
.super Landroid/widget/BaseAdapter;
.source "SettingListViewLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/SettingListViewLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyAdapter"
.end annotation


# instance fields
.field private mSelectedPosition:I

.field final synthetic this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, 0x0

    .line 91
    iput p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->mSelectedPosition:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;Lcom/arcsoft/camera/ui/SettingListViewLayout$1;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;-><init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$100(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    iget-object p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$100(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object p0

    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p2, :cond_0

    .line 114
    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$200(Lcom/arcsoft/camera/ui/SettingListViewLayout;)Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0c007a

    const/4 v0, 0x0

    invoke-static {p2, p3, v0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_0
    const p3, 0x7f0901c0

    .line 117
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 118
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$100(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object v0

    aget v0, v0, p1

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(I)V

    const p3, 0x7f0901bf

    .line 119
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageView;

    .line 120
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$300(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object v0

    if-eqz v0, :cond_1

    .line 121
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$300(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object v0

    aget v0, v0, p1

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 123
    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 125
    :goto_0
    iget-object p3, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-virtual {p3}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->this$0:Lcom/arcsoft/camera/ui/SettingListViewLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->access$100(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I

    move-result-object v0

    aget v0, v0, p1

    invoke-virtual {p3, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 127
    iget p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->mSelectedPosition:I

    if-ne p0, p1, :cond_2

    const p0, 0x7f0800bb

    goto :goto_1

    :cond_2
    const p0, 0x7f08019e

    :goto_1
    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundResource(I)V

    return-object p2
.end method

.method public setSeletedPosition(I)V
    .locals 0

    .line 135
    iput p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->mSelectedPosition:I

    .line 136
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->notifyDataSetChanged()V

    return-void
.end method
