.class Lcom/rezvorck/BackupRestoreData$100000002;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000002"
.end annotation


# instance fields
.field private final val$hide:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000002;->val$hide:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "IZ)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Override;
    .end annotation

    .prologue
    .line 67
    if-eqz p3, :cond_8

    .line 70
    :try_start_2
    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000002;->val$hide:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_10

    .line 75
    :goto_7
    return-void

    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/rezvorck/BackupRestoreData$100000002;->val$hide:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_e

    goto :goto_7

    :catch_e
    move-exception v0

    goto :goto_7

    .line 70
    :catch_10
    move-exception v0

    goto :goto_7
.end method
