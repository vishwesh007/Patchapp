.class public Lcom/rizal/dev/voice/RizalVoice;
.super Ljava/lang/Object;
.source "RizalVoice.java"


# static fields
.field static nn:Landroid/content/Context;

.field static player:Landroid/media/MediaPlayer;


# direct methods
.method static final constructor <clinit>()V
    .registers 5

    new-instance v2, Landroid/media/MediaPlayer;

    move-object v4, v2

    move-object v2, v4

    move-object v3, v4

    invoke-direct {v3}, Landroid/media/MediaPlayer;-><init>()V

    sput-object v2, Lcom/rizal/dev/voice/RizalVoice;->player:Landroid/media/MediaPlayer;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .prologue
    .line 52
    move-object v0, p0

    move-object v2, v0

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static RizalDev(Landroid/content/Context;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    .prologue
    .line 18
    move-object/from16 v0, p0

    move-object v10, v0

    sput-object v10, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    .line 19
    const/4 v10, 0x0

    check-cast v10, Landroid/content/SharedPreferences;

    move-object v2, v10

    .line 20
    sget-object v10, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    sget-object v11, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    invoke-virtual {v10, v11, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v10

    move-object v3, v10

    .line 21
    move-object v10, v3

    sget-object v11, Lcom/rizal/dev/voice/RizalMp3;->rizal_pro:Ljava/lang/String;

    const/4 v12, 0x1

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_f2

    .line 23
    const/4 v10, 0x0

    :try_start_22
    check-cast v10, Ljava/io/InputStream;

    move-object v4, v10

    .line 24
    const/4 v10, 0x0

    check-cast v10, Ljava/io/OutputStream;

    move-object v5, v10

    .line 25
    sget-object v10, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    sget-object v11, Lcom/rizal/dev/voice/RizalMp3;->rizal_dev:Ljava/lang/String;

    invoke-static {v11}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v10

    move-object v4, v10

    .line 26
    new-instance v10, Ljava/io/FileOutputStream;

    move-object v15, v10

    move-object v10, v15

    move-object v11, v15

    new-instance v12, Ljava/lang/StringBuffer;

    move-object v15, v12

    move-object v12, v15

    move-object v13, v15

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v13, Ljava/lang/StringBuffer;

    move-object v15, v13

    move-object v13, v15

    move-object v14, v15

    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v14, Lcom/rizal/dev/voice/RizalMp3;->rizal_mod:Ljava/lang/String;

    invoke-static {v14}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v13

    sget-object v14, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    sget-object v13, Lcom/rizal/dev/voice/RizalMp3;->rizal_master:Ljava/lang/String;

    invoke-static {v13}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    move-object v6, v10

    .line 27
    const/16 v10, 0x400

    new-array v10, v10, [B

    move-object v7, v10

    .line 29
    :goto_82
    move-object v10, v4

    move-object v11, v7

    invoke-virtual {v10, v11}, Ljava/io/InputStream;->read([B)I

    move-result v10

    move v8, v10

    .line 30
    move v10, v8

    const/4 v11, -0x1

    if-ne v10, v11, :cond_f3

    .line 35
    move-object v10, v4

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    .line 36
    move-object v10, v4

    invoke-virtual {v10}, Ljava/io/InputStream;->read()I

    move-result v10

    .line 37
    sget-object v10, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v12, Ljava/lang/StringBuffer;

    move-object v15, v12

    move-object v12, v15

    move-object v13, v15

    invoke-direct {v13}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v13, Lcom/rizal/dev/voice/RizalMp3;->rizal_mod1:Ljava/lang/String;

    invoke-static {v13}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    sget-object v13, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    sget-object v12, Lcom/rizal/dev/voice/RizalMp3;->rizal_master1:Ljava/lang/String;

    invoke-static {v12}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object v10

    sput-object v10, Lcom/rizal/dev/voice/RizalVoice;->player:Landroid/media/MediaPlayer;

    .line 38
    sget-object v10, Lcom/rizal/dev/voice/RizalVoice;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v10}, Landroid/media/MediaPlayer;->start()V
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_e2} :catch_fb

    .line 42
    :goto_e2
    move-object v10, v3

    invoke-interface {v10}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    sget-object v11, Lcom/rizal/dev/voice/RizalMp3;->rizal_pro1:Ljava/lang/String;

    const/4 v12, 0x1

    invoke-interface {v10, v11, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v10

    :cond_f2
    return-void

    .line 33
    :cond_f3
    move-object v10, v6

    move-object v11, v7

    const/4 v12, 0x0

    move v13, v8

    :try_start_f7
    invoke-virtual {v10, v11, v12, v13}, Ljava/io/OutputStream;->write([BII)V
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_f7 .. :try_end_fa} :catch_fb

    goto :goto_82

    .line 38
    :catch_fb
    move-exception v10

    move-object v4, v10

    .line 40
    sget-object v10, Lcom/rizal/dev/voice/RizalVoice;->nn:Landroid/content/Context;

    new-instance v11, Ljava/lang/StringBuffer;

    move-object v15, v11

    move-object v11, v15

    move-object v12, v15

    invoke-direct {v12}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v12, Lcom/rizal/dev/voice/RizalMp3;->rizal_tt:Ljava/lang/String;

    invoke-static {v12}, Lcom/rizal/dev/voice/RizalVoice;->RizalText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v11

    move-object v12, v4

    invoke-virtual {v11, v12}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static {v10, v11, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v10

    invoke-virtual {v10}, Landroid/widget/Toast;->show()V

    goto :goto_e2
.end method

.method public static RizalText(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .prologue
    .line 48
    move-object v0, p0

    :try_start_1
    new-instance v4, Ljava/lang/String;

    move-object v8, v4

    move-object v4, v8

    move-object v5, v8

    move-object v6, v0

    const/4 v7, 0x0

    invoke-static {v6, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v6

    const-string v7, "UTF-8"

    invoke-direct {v5, v6, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_13

    move-object v0, v4

    .line 50
    :goto_12
    return-object v0

    .line 48
    :catch_13
    move-exception v4

    move-object v2, v4

    .line 50
    const-string v4, ""

    move-object v0, v4

    goto :goto_12
.end method
