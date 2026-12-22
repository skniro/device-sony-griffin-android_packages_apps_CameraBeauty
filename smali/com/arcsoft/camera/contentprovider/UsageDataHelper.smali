.class public Lcom/arcsoft/camera/contentprovider/UsageDataHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "UsageDataHelper.java"

# interfaces
.implements Landroid/provider/BaseColumns;


# static fields
.field private static final CREATE_TABLE:Ljava/lang/String; = "Create table UsageData( _id integer primary key autoincrement,data TEXT,created_at LONG);"

.field private static final DATABASE_NAME:Ljava/lang/String; = "UsageData.db"

.field private static final DATABASE_VERSION:I = 0x1

.field public static final TABLE_NAME:Ljava/lang/String; = "UsageData"

.field public static final USAGEDATA_CREATED_AT:Ljava/lang/String; = "created_at"

.field public static final USAGEDATA_DATA:Ljava/lang/String; = "data"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "UsageData.db"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 24
    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    const-string p0, "Create table UsageData( _id integer primary key autoincrement,data TEXT,created_at LONG);"

    .line 30
    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method
