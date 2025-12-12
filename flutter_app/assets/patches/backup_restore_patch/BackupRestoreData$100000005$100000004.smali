.class Lcom/rezvorck/BackupRestoreData$100000005$100000004;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData$100000005;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000004"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rezvorck/BackupRestoreData$100000005$100000004$100000003;
    }
.end annotation


# instance fields
.field private final this$0:Lcom/rezvorck/BackupRestoreData$100000005;

.field private final val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/rezvorck/BackupRestoreData$100000005;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->this$0:Lcom/rezvorck/BackupRestoreData$100000005;

    iput-object p2, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->val$context:Landroid/content/Context;

    return-void
.end method

.method static access$0(Lcom/rezvorck/BackupRestoreData$100000005$100000004;)Lcom/rezvorck/BackupRestoreData$100000005;
    .registers 2

    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->this$0:Lcom/rezvorck/BackupRestoreData$100000005;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 89
    :try_start_0
    iget-object v1, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->val$context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "/data/data/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000000()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v4, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->val$context:Landroid/content/Context;

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v3, "/data.zip"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/rezvorck/BackupRestoreData;->access$1000012(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3c} :catch_3d

    .line 92
    :goto_3c
    return-void

    .line 89
    :catch_3d
    move-exception v0

    .line 92
    invoke-static {}, Lcom/rezvorck/BackupRestoreData;->access$L1000001()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/rezvorck/BackupRestoreData$100000005$100000004$100000003;

    iget-object v3, p0, Lcom/rezvorck/BackupRestoreData$100000005$100000004;->val$context:Landroid/content/Context;

    invoke-direct {v2, p0, v3, v0}, Lcom/rezvorck/BackupRestoreData$100000005$100000004$100000003;-><init>(Lcom/rezvorck/BackupRestoreData$100000005$100000004;Landroid/content/Context;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c
.end method
