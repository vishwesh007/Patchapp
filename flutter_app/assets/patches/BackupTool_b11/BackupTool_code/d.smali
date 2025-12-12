.class Lcom/nh/backuptool/d;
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

    :try_start_0
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->k()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->r()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->b(Ljava/lang/String;)V

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nh/backuptool/BackupToolActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V
    :try_end_1e
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_1e} :catch_1f

    :cond_1e
    return-void

    :catch_1f
    move-exception v0

    throw v0
.end method
