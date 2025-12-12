.class Lcom/rezvorck/BackupRestoreData$100000008$100000007;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData$100000008;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000007"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/rezvorck/BackupRestoreData$100000008;

.field private final val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/rezvorck/BackupRestoreData$100000008;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->this$0:Lcom/rezvorck/BackupRestoreData$100000008;

    iput-object p2, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->val$context:Landroid/content/Context;

    return-void
.end method

.method static access$0(Lcom/rezvorck/BackupRestoreData$100000008$100000007;)Lcom/rezvorck/BackupRestoreData$100000008;
    .registers 2

    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->this$0:Lcom/rezvorck/BackupRestoreData$100000008;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 112
    :try_start_0
    iget-object v1, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->val$context:Landroid/content/Context;

    new-instance v2, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v6, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->val$context:Landroid/content/Context;

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v6, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v5, "/data.zip"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v3, "/data/data/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000000()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/rezvorck/BackupRestoreData;->access$1000016(Landroid/content/Context;Ljava/util/zip/ZipInputStream;Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4b} :catch_4c

    .line 115
    :goto_4b
    return-void

    .line 112
    :catch_4c
    move-exception v0

    .line 115
    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000001()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;

    iget-object v3, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007;->val$context:Landroid/content/Context;

    invoke-direct {v2, p0, v3, v0}, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;-><init>(Lcom/rezvorck/BackupRestoreData$100000008$100000007;Landroid/content/Context;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4b
.end method
