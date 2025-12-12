.class Lcom/rezvorck/BackupRestoreData$100000008;
.super Ljava/lang/Object;
.source "BackupRestoreData.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rezvorck/BackupRestoreData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "100000008"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rezvorck/BackupRestoreData$100000008$100000007;
    }
.end annotation


# instance fields
.field private final val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rezvorck/BackupRestoreData$100000008;->val$context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/DialogInterface;",
            "I)V"
        }
    .end annotation

    .prologue
    .line 108
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rezvorck/BackupRestoreData$100000008$100000007;

    iget-object v2, p0, Lcom/rezvorck/BackupRestoreData$100000008;->val$context:Landroid/content/Context;

    invoke-direct {v1, p0, v2}, Lcom/rezvorck/BackupRestoreData$100000008$100000007;-><init>(Lcom/rezvorck/BackupRestoreData$100000008;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
