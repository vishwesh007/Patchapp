.class Lcom/nh/backuptool/h;
.super Landroid/os/AsyncTask;


# static fields
.field private static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    const/16 v0, 0xc

    new-array v13, v0, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v2, "5>\u0001/R>[\u0003+2\u001d\u000424\u001d3\u0003+2\u001d\u000524\u001d3\u0014\u000524\u001d3\u0014\u0005$5\u0017#V\u0005$5\u0017#V\u00065>\u0001/R>\u000424\u001d3"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v7, 0x7

    const/4 v1, -0x1

    move v3, v1

    :goto_e
    add-int/lit8 v8, v3, 0x1

    add-int v1, v8, v7

    invoke-virtual {v2, v8, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v1, -0x1

    move v4, v1

    move-object v5, v3

    :goto_19
    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v3, v1

    const/4 v5, 0x0

    const/4 v9, 0x1

    if-gt v3, v9, :cond_3c

    :cond_22
    move v9, v5

    move-object v10, v1

    move-object v11, v1

    move v12, v5

    :goto_26
    aget-char v5, v10, v9

    rem-int/lit8 v1, v12, 0x7

    packed-switch v1, :pswitch_data_8e

    const/16 v1, 0x69

    :goto_2f
    xor-int/2addr v1, v5

    int-to-char v1, v1

    aput-char v1, v10, v9

    add-int/lit8 v5, v12, 0x1

    if-nez v3, :cond_3b

    move v9, v3

    move-object v10, v11

    move v12, v5

    goto :goto_26

    :cond_3b
    move-object v1, v11

    :cond_3c
    if-gt v3, v5, :cond_22

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v3}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    packed-switch v4, :pswitch_data_9e

    add-int/lit8 v1, v6, 0x1

    aput-object v3, v13, v6

    add-int v3, v8, v7

    if-ge v3, v0, :cond_58

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v6, v1

    goto :goto_e

    :cond_58
    const-string v2, "5>\u0001/R>[\u00065>\u0001/R>"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x7

    const/4 v4, -0x1

    :goto_60
    add-int/lit8 v8, v4, 0x1

    add-int v4, v8, v3

    invoke-virtual {v2, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    move v6, v1

    move v7, v3

    goto :goto_19

    :pswitch_6c  #0x0
    add-int/lit8 v1, v6, 0x1

    aput-object v3, v13, v6

    add-int v4, v8, v7

    if-ge v4, v0, :cond_79

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    goto :goto_60

    :cond_79
    sput-object v13, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    return-void

    :pswitch_7c  #0x0
    const/16 v1, 0x51

    goto :goto_2f

    :pswitch_7f  #0x1
    const/16 v1, 0x5b

    goto :goto_2f

    :pswitch_82  #0x2
    const/16 v1, 0x6d

    goto :goto_2f

    :pswitch_85  #0x3
    const/16 v1, 0x4a

    goto :goto_2f

    :pswitch_88  #0x4
    const/16 v1, 0x26

    goto :goto_2f

    :pswitch_8b  #0x5
    const/16 v1, 0x5b

    goto :goto_2f

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_7c  #00000000
        :pswitch_7f  #00000001
        :pswitch_82  #00000002
        :pswitch_85  #00000003
        :pswitch_88  #00000004
        :pswitch_8b  #00000005
    .end packed-switch

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_6c  #00000000
    .end packed-switch
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected a([Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 v0, 0x0

    const/4 v5, 0x2

    const/4 v4, 0x1

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    aget-object v2, p1, v0

    :try_start_7
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_c} :catch_30

    if-nez v3, :cond_ac

    if-eq v2, v0, :cond_1a

    :try_start_10
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object v0, v0, v1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_15} :catch_32

    move-object v1, v2

    :goto_16
    if-nez v3, :cond_39

    if-ne v1, v0, :cond_34

    :cond_1a
    new-instance v0, Ljava/io/File;

    aget-object v1, p1, v5

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :try_start_24
    new-instance v1, Ljava/io/File;

    const/4 v3, 0x1

    aget-object v3, p1, v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;Ljava/io/File;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2f} :catch_aa

    :cond_2f
    :goto_2f
    return-object v2

    :catch_30
    move-exception v0

    :try_start_31
    throw v0
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_32} :catch_32

    :catch_32
    move-exception v0

    throw v0

    :cond_34
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    aget-object v0, v0, v4

    move-object v1, v2

    :cond_39
    if-nez v3, :cond_4f

    if-ne v1, v0, :cond_48

    const/4 v0, 0x1

    :try_start_3e
    aget-object v0, p1, v0

    const/4 v1, 0x2

    aget-object v1, p1, v1

    invoke-static {v0, v1}, Lcom/nh/backuptool/m;->a(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_46} :catch_92

    if-eqz v3, :cond_2f

    :cond_48
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/16 v1, 0xb

    aget-object v0, v0, v1

    move-object v1, v2

    :cond_4f
    if-nez v3, :cond_59

    if-eq v1, v0, :cond_5d

    :try_start_53
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_58} :catch_94

    move-object v1, v2

    :cond_59
    if-nez v3, :cond_9e

    if-ne v1, v0, :cond_98

    :cond_5d
    :try_start_5d
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x1

    aget-object v1, p1, v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-nez v3, :cond_84

    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;)V

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->g()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_2f

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_83} :catch_90

    move-result-object v0

    :cond_84
    if-nez v3, :cond_8c

    :try_start_86
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_89} :catch_96
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_89} :catch_90

    move-result v1

    if-eqz v1, :cond_2f

    :cond_8c
    :try_start_8c
    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;)V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_8f} :catch_90

    goto :goto_2f

    :catch_90
    move-exception v0

    goto :goto_2f

    :catch_92
    move-exception v0

    throw v0

    :catch_94
    move-exception v0

    throw v0

    :catch_96
    move-exception v0

    :try_start_97
    throw v0
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_98} :catch_90

    :cond_98
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x6

    aget-object v0, v0, v1

    move-object v1, v2

    :cond_9e
    if-nez v3, :cond_a6

    if-ne v1, v0, :cond_2f

    aget-object v1, p1, v4

    aget-object v0, p1, v5

    :cond_a6
    invoke-static {v1, v0}, Lcom/nh/backuptool/m;->b(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_2f

    :catch_aa
    move-exception v0

    goto :goto_2f

    :cond_ac
    move-object v1, v2

    goto/16 :goto_16
.end method

.method protected a(Ljava/lang/String;)V
    .registers 6
    .annotation runtime Ljava/lang/Override;
    .end annotation

    const/4 v2, 0x0

    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->d()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->c(I)V

    :try_start_f
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->o()I

    move-result v0

    if-nez v3, :cond_23

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->d()I
    :try_end_18
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_18} :catch_43

    move-result v1

    if-ne v0, v1, :cond_42

    :try_start_1b
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->s()Lcom/nh/backuptool/BackupToolActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/nh/backuptool/BackupToolActivity;->isFinishing()Z
    :try_end_22
    .catch Ljava/lang/NullPointerException; {:try_start_1b .. :try_end_22} :catch_45

    move-result v0

    :cond_23
    if-nez v3, :cond_32

    if-nez v0, :cond_2e

    :try_start_27
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->m()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->cancel()V
    :try_end_2e
    .catch Ljava/lang/NullPointerException; {:try_start_27 .. :try_end_2e} :catch_47

    :cond_2e
    invoke-static {v2}, Lcom/nh/backuptool/BackupTool;->a(I)V

    move v0, v2

    :cond_32
    :try_start_32
    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->c(I)V

    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/16 v1, 0x9

    aget-object v0, v0, v1
    :try_end_3b
    .catch Ljava/lang/NullPointerException; {:try_start_32 .. :try_end_3b} :catch_49

    if-nez v3, :cond_96

    if-ne p1, v0, :cond_4b

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->c()V

    :cond_42
    :goto_42
    return-void

    :catch_43
    move-exception v0

    :try_start_44
    throw v0
    :try_end_45
    .catch Ljava/lang/NullPointerException; {:try_start_44 .. :try_end_45} :catch_45

    :catch_45
    move-exception v0

    throw v0

    :catch_47
    move-exception v0

    throw v0

    :catch_49
    move-exception v0

    throw v0

    :cond_4b
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    move-object v1, p1

    :goto_51
    if-nez v3, :cond_66

    if-ne v1, v0, :cond_60

    :try_start_55
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->d(Ljava/lang/String;)V
    :try_end_5e
    .catch Ljava/lang/NullPointerException; {:try_start_55 .. :try_end_5e} :catch_8e

    if-eqz v3, :cond_42

    :cond_60
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    move-object v1, p1

    :cond_66
    if-nez v3, :cond_7b

    if-ne v1, v0, :cond_75

    :try_start_6a
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->d(Ljava/lang/String;)V
    :try_end_73
    .catch Ljava/lang/NullPointerException; {:try_start_6a .. :try_end_73} :catch_90

    if-eqz v3, :cond_42

    :cond_75
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    const/4 v1, 0x7

    aget-object v0, v0, v1

    move-object v1, p1

    :cond_7b
    if-nez v3, :cond_94

    if-ne v1, v0, :cond_84

    :try_start_7f
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->j()V
    :try_end_82
    .catch Ljava/lang/NullPointerException; {:try_start_7f .. :try_end_82} :catch_92

    if-eqz v3, :cond_42

    :cond_84
    sget-object v0, Lcom/nh/backuptool/h;->a:[Ljava/lang/String;

    aget-object v0, v0, v2

    :goto_88
    if-ne p1, v0, :cond_42

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->f()V

    goto :goto_42

    :catch_8e
    move-exception v0

    throw v0

    :catch_90
    move-exception v0

    throw v0

    :catch_92
    move-exception v0

    throw v0

    :cond_94
    move-object p1, v1

    goto :goto_88

    :cond_96
    move-object v1, p1

    goto :goto_51
.end method

.method protected doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/nh/backuptool/h;->a([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/nh/backuptool/h;->a(Ljava/lang/String;)V

    return-void
.end method
