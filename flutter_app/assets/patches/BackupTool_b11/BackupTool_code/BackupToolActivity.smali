.class public Lcom/nh/backuptool/BackupToolActivity;
.super Landroid/app/Activity;


# static fields
.field private static LaunchActivity:Ljava/lang/String; = "{ACTIVITY}"

.field private static LaunchPackage:Ljava/lang/String; = "{PACKAGE}"

.field private static final a:Ljava/lang/String;

.field public static b:Z


# instance fields
.field private c:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const-string v0, "ѩщэ@ЪѷcѱелііiѾѻ+бѝђ"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_25

    :cond_b
    move v3, v2

    move-object v4, v0

    move-object v5, v0

    move v6, v2

    :goto_f
    aget-char v2, v4, v3

    rem-int/lit8 v0, v6, 0x7

    packed-switch v0, :pswitch_data_46

    const/16 v0, 0x43

    :goto_18
    xor-int/2addr v0, v2

    int-to-char v0, v0

    aput-char v0, v4, v3

    add-int/lit8 v2, v6, 0x1

    if-nez v1, :cond_24

    move v3, v1

    move-object v4, v5

    move v6, v2

    goto :goto_f

    :cond_24
    move-object v0, v5

    :cond_25
    if-gt v1, v2, :cond_b

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupToolActivity;->a:Ljava/lang/String;

    return-void

    :pswitch_33  #0x0
    const/16 v0, 0x4e

    goto :goto_18

    :pswitch_36  #0x1
    const/16 v0, 0xb

    goto :goto_18

    :pswitch_39  #0x2
    const/16 v0, 0x73

    goto :goto_18

    :pswitch_3c  #0x3
    const/16 v0, 0x6d

    goto :goto_18

    :pswitch_3f  #0x4
    const/16 v0, 0x68

    goto :goto_18

    :pswitch_42  #0x5
    const/16 v0, 0x49

    goto :goto_18

    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_33  #00000000
        :pswitch_36  #00000001
        :pswitch_39  #00000002
        :pswitch_3c  #00000003
        :pswitch_3f  #00000004
        :pswitch_42  #00000005
    .end packed-switch
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 6

    sget-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    sget-object v3, Lcom/nh/backuptool/BackupToolActivity;->LaunchActivity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v1}, Lcom/nh/backuptool/BackupToolActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/nh/backuptool/BackupToolActivity;->finish()V
    :try_end_24
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_24} :catch_25

    :cond_24
    :goto_24
    return-void

    :catch_25
    move-exception v1

    if-nez v0, :cond_4f

    :try_start_28
    iget v1, p0, Lcom/nh/backuptool/BackupToolActivity;->c:I
    :try_end_2a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_28 .. :try_end_2a} :catch_68

    packed-switch v1, :pswitch_data_6c

    :try_start_2d
    sget-object v1, Lcom/nh/backuptool/BackupToolActivity;->a:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/nh/backuptool/BackupToolActivity;->finish()V
    :try_end_3a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2d .. :try_end_3a} :catch_6a

    if-eqz v0, :cond_24

    :pswitch_3c  #0x0
    iget v1, p0, Lcom/nh/backuptool/BackupToolActivity;->c:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/nh/backuptool/BackupToolActivity;->c:I

    sget-object v1, Lcom/nh/backuptool/BackupToolActivity;->LaunchPackage:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    if-eqz v0, :cond_24

    :pswitch_49  #0x1
    iget v0, p0, Lcom/nh/backuptool/BackupToolActivity;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/nh/backuptool/BackupToolActivity;->c:I

    :cond_4f
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v1, Lcom/nh/backuptool/BackupToolActivity;->LaunchPackage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    goto :goto_24

    :catch_68
    move-exception v0

    :try_start_69
    throw v0
    :try_end_6a
    .catch Ljava/lang/ClassNotFoundException; {:try_start_69 .. :try_end_6a} :catch_6a

    :catch_6a
    move-exception v0

    throw v0

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_3c  #00000000
        :pswitch_49  #00000001
    .end packed-switch
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 6
    .annotation runtime Ljava/lang/Override;
    .end annotation

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_7} :catch_30

    if-nez v1, :cond_10

    const/16 v2, 0x1c

    if-le v0, v2, :cond_36

    const v0, 0x10302e3

    :cond_10
    :goto_10
    :try_start_10
    invoke-virtual {p0, v0}, Lcom/nh/backuptool/BackupToolActivity;->setTheme(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/nh/backuptool/BackupToolActivity;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/nh/backuptool/BackupToolActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x400

    const/16 v3, 0x400

    invoke-virtual {v0, v2, v3}, Landroid/view/Window;->setFlags(II)V

    if-nez v1, :cond_2a

    invoke-static {p0}, Lcom/nh/backuptool/BackupTool;->ShowBackupDialog(Lcom/nh/backuptool/BackupToolActivity;)Z
    :try_end_27
    .catch Ljava/lang/NullPointerException; {:try_start_10 .. :try_end_27} :catch_32

    move-result v0

    if-nez v0, :cond_2f

    :cond_2a
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    :cond_2f
    return-void

    :catch_30
    move-exception v0

    throw v0

    :catch_32
    move-exception v0

    :try_start_33
    throw v0
    :try_end_34
    .catch Ljava/lang/NullPointerException; {:try_start_33 .. :try_end_34} :catch_34

    :catch_34
    move-exception v0

    throw v0

    :cond_36
    const v0, 0x1030128

    goto :goto_10
.end method
