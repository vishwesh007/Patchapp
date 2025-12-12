.class Lcom/nh/backuptool/k;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    if-nez v1, :cond_15

    invoke-virtual {v0}, Lcom/nh/backuptool/BackupToolActivity;->isFinishing()Z
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_b} :catch_1b

    move-result v0

    if-nez v0, :cond_11

    :try_start_e
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V
    :try_end_11
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_11} :catch_1d

    :cond_11
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    :cond_15
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    return-void

    :catch_1b
    move-exception v0

    :try_start_1c
    throw v0
    :try_end_1d
    .catch Ljava/lang/NullPointerException; {:try_start_1c .. :try_end_1d} :catch_1d

    :catch_1d
    move-exception v0

    throw v0
.end method
