.class Lcom/rezvorck/BackupRestoreData$100000001;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000001"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rezvorck/BackupRestoreData$100000001$100000000;
    }
.end annotation


# instance fields
.field private final val$context:Landroid/content/Context;

.field private final val$hide:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$hide:Ljava/io/File;

    iput-object p2, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$hide:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 40
    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$context:Landroid/content/Context;

    new-instance v1, Ljava/util/zip/ZipInputStream;

    iget-object v2, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "data.zip"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "/data/data/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/rezvorck/BackupRestoreData;->access$1000016(Landroid/content/Context;Ljava/util/zip/ZipInputStream;Ljava/lang/String;)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_32} :catch_33

    .line 43
    :goto_32
    return-void

    .line 40
    :catch_33
    move-exception v0

    .line 43
    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000001()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/rezvorck/BackupRestoreData$100000001$100000000;

    iget-object v3, p0, Lcom/rezvorck/BackupRestoreData$100000001;->val$context:Landroid/content/Context;

    invoke-direct {v2, p0, v3, v0}, Lcom/rezvorck/BackupRestoreData$100000001$100000000;-><init>(Lcom/rezvorck/BackupRestoreData$100000001;Landroid/content/Context;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_32
.end method
