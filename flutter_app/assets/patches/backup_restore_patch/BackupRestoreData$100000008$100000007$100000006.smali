.class Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData$100000008$100000007;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000006"
.end annotation


# instance fields
.field private final this$0:Lcom/rezvorck/BackupRestoreData$100000008$100000007;

.field private final val$context:Landroid/content/Context;

.field private final val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/rezvorck/BackupRestoreData$100000008$100000007;Landroid/content/Context;Ljava/lang/Exception;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->this$0:Lcom/rezvorck/BackupRestoreData$100000008$100000007;

    iput-object p2, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->val$e:Ljava/lang/Exception;

    return-void
.end method

.method static access$0(Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;)Lcom/rezvorck/BackupRestoreData$100000008$100000007;
    .registers 2

    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->this$0:Lcom/rezvorck/BackupRestoreData$100000008$100000007;

    return-object v0
.end method


# virtual methods
.method public run()V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 120
    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->val$context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/rezvorck/BackupRestoreData$100000008$100000007$100000006;->val$e:Ljava/lang/Exception;

    invoke-virtual {v2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
