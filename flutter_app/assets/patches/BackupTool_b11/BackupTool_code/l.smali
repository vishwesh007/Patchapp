.class Lcom/nh/backuptool/l;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private final a:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/widget/CheckBox;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/nh/backuptool/l;->a:Landroid/widget/CheckBox;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nh/backuptool/BackupToolActivity;->isFinishing()Z
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_9} :catch_24

    move-result v0

    if-nez v1, :cond_17

    if-nez v0, :cond_11

    :try_start_e
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V
    :try_end_11
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_11} :catch_26

    :cond_11
    iget-object v0, p0, Lcom/nh/backuptool/l;->a:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    :cond_17
    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->a(Z)V

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    return-void

    :catch_24
    move-exception v0

    :try_start_25
    throw v0
    :try_end_26
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_26} :catch_26

    :catch_26
    move-exception v0

    throw v0
.end method
