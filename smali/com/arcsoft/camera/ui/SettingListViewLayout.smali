.class public Lcom/arcsoft/camera/ui/SettingListViewLayout;
.super Landroid/widget/RelativeLayout;
.source "SettingListViewLayout.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;,
        Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;
    }
.end annotation


# static fields
.field public static final DIALOG_SETTING_LEFT:I = 0x0

.field public static final DIALOG_SETTING_MIDDLE:I = 0x1

.field public static final DIALOG_SETTING_RIGHT:I = 0x2


# instance fields
.field private layoutHeight:I

.field private mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

.field private mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

.field private mContext:Landroid/content/Context;

.field private mIconRes:[I

.field private mKeys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mListView:Landroid/widget/ListView;

.field private mTextRes:[I

.field private mTitleview:Landroid/widget/TextView;

.field private mbOpen:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 40
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    .line 24
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    .line 25
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    .line 26
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 28
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mListView:Landroid/widget/ListView;

    .line 29
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    .line 30
    new-instance v1, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-direct {v1, p0, v0}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;-><init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;Lcom/arcsoft/camera/ui/SettingListViewLayout$1;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    .line 33
    iput v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    .line 41
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 23
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    .line 24
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    .line 25
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    .line 26
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 28
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mListView:Landroid/widget/ListView;

    .line 29
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    .line 30
    new-instance v0, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-direct {v0, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;-><init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;Lcom/arcsoft/camera/ui/SettingListViewLayout$1;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    const/4 p2, 0x0

    .line 32
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    .line 33
    iput p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    .line 46
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 23
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    .line 24
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    .line 25
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    .line 26
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 28
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mListView:Landroid/widget/ListView;

    .line 29
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    .line 30
    new-instance p3, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-direct {p3, p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;-><init>(Lcom/arcsoft/camera/ui/SettingListViewLayout;Lcom/arcsoft/camera/ui/SettingListViewLayout$1;)V

    iput-object p3, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    const/4 p2, 0x0

    .line 32
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    .line 33
    iput p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    .line 51
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->onCreate(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/SettingListViewLayout;)Landroid/content/Context;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/SettingListViewLayout;)[I
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    return-object p0
.end method

.method private onCreate(Landroid/content/Context;)V
    .locals 2

    .line 55
    iput-object p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mContext:Landroid/content/Context;

    const v0, 0x7f0c007b

    .line 56
    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0901bd

    .line 58
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mListView:Landroid/widget/ListView;

    .line 59
    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 60
    iget-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mListView:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const v0, 0x7f0901c2

    .line 61
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    const/4 p1, 0x3

    .line 62
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->setLayoutDirection(I)V

    return-void
.end method


# virtual methods
.method public init([I[IIILjava/util/List;Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I[III",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;",
            ")V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    .line 67
    iput-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    .line 68
    iput-object p5, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    .line 69
    iput-object p6, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    .line 70
    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(I)V

    .line 71
    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTitleview:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p5, p3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 72
    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-virtual {p2, p4}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->setSeletedPosition(I)V

    const/4 p2, 0x1

    .line 73
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    .line 74
    array-length p1, p1

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x38

    int-to-float p1, p1

    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mContext:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    return-void
.end method

.method public isOpen()Z
    .locals 0

    .line 78
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    return p0
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 180
    iget-object p1, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    if-eqz p1, :cond_0

    iget-object p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    if-eqz p2, :cond_0

    .line 181
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2, p3}, Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;->onItemSelected(Ljava/lang/Object;I)V

    .line 183
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mAdapter:Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;

    invoke-virtual {p0, p3}, Lcom/arcsoft/camera/ui/SettingListViewLayout$MyAdapter;->setSeletedPosition(I)V

    return-void
.end method

.method public rotateUI(II)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz p1, :cond_0

    if-eq p1, v0, :cond_1

    if-eq p1, v2, :cond_1

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    :cond_0
    move p1, v1

    goto :goto_0

    :cond_1
    const/16 p1, 0x5a

    .line 153
    :goto_0
    iget-boolean v3, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    if-eqz v3, :cond_5

    if-nez p2, :cond_2

    .line 156
    iget p2, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    div-int/lit8 v1, p2, 0x2

    goto :goto_1

    :cond_2
    const v3, 0x7f0703e2

    if-ne p2, v0, :cond_3

    .line 159
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    div-int/2addr p2, v2

    .line 160
    iget v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->layoutHeight:I

    div-int/2addr v0, v2

    add-int/2addr v0, p2

    .line 161
    div-int/lit8 v1, v0, 0x2

    goto :goto_1

    :cond_3
    if-ne p2, v2, :cond_4

    .line 164
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    div-int/lit8 v1, p2, 0x2

    :cond_4
    :goto_1
    int-to-float p2, v1

    .line 167
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->setPivotX(F)V

    .line 168
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->setPivotY(F)V

    int-to-float p1, p1

    .line 169
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/SettingListViewLayout;->setRotation(F)V

    :cond_5
    return-void
.end method

.method public unint()V
    .locals 1

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mTextRes:[I

    .line 83
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mIconRes:[I

    .line 84
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mKeys:Ljava/util/List;

    .line 85
    iput-object v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mCallback:Lcom/arcsoft/camera/ui/SettingListViewLayout$SettingListViewCallback;

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/SettingListViewLayout;->mbOpen:Z

    return-void
.end method
