.class Lcom/nh/backuptool/g;
.super Ljava/lang/Object;


# static fields
.field private static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    const/4 v6, 0x0

    const/4 v5, -0x1

    const/16 v0, 0x18

    new-array v15, v0, [Ljava/lang/String;

    const-string v2, "\u0005=h\u001a\u0010%\";\'n\u001cS.m\"r\u007f\rS.w:>\u001b\u0003<|\n\u001f%\"\"==\f\u0016,g\"7=\f\u001a2g5&r\u001a\n`\b\u0005=h\u001a\u0010%\"q\u0010qry\u0007\u00163\"8=iH\u00168k%&\b\u0005=h\u001a\u0010%\"q\u0017\u0003<|\n\u001f%\"\"==\f\u0016,g\"7=\u000e\u001a,glr\u001fqrx\u0010\u001a3v%r\u007f\u001d\u0007`k%rs\u0007\u0007`cv6t\u001a\u0016#v9 d\u0013v;nH\u001d/vv3=\f\u001a2g5&r\u001a\n\u001c\u00127n\u001c\u001a.c\";r\u0006S-w%&=\u0006\u001c4\"47=\u0006\u0006,n\u001bqrx\u0010\u001a3v%r\u007f\u001d\u0007`k%r|H\u0017)p31i\u0007\u00019\u0016qr~\t\u001d.m\"r\u007f\rS7p?&i\r\u001d`v9\u000eqr|\u001a\u0016`v>7=\u001b\u0012-g\u001fqrx\u0010\u001a3v%r\u007f\u001d\u0007`k%rs\u0007\u0007`cv6t\u001a\u0016#v9 d\u001b\u00103t\u0004\u0016$\"\"==\u0004\u001a3vv1r\u0006\u0007%l\"!=\u0007\u0015`\u001dqry\u0001\u0001%a\"=o\u0011S#c8<r\u001cS\"gv1o\r\u00124g2\u0013qr|\u0006\u0017`f3!i\u0001\u001d!v?=sHT\u001b\u00103t\u0004\u0016$\"\"==\u0004\u001a3vv1r\u0006\u0007%l\"!=\u0007\u0015`\u0006qri\u0007Sg\ry;s\u001c\u00162l7>2\u0004\u001a\"\u000fv6r\r\u0000`l9&=\r\u000b)q\"#\u00103t\u0004\u0016$\"\"==\u000b\u001c0{v4h\u0004\u001f`a9<i\r\u001d4qv4o\u0007\u001e`%\r\u00127n\u001c\u001a.c\";r\u0006Sg"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v9, 0x17

    move v3, v6

    move v4, v5

    :goto_10
    add-int/lit8 v10, v4, 0x1

    add-int v1, v10, v9

    invoke-virtual {v2, v10, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    move v4, v5

    move-object v7, v1

    move v8, v3

    :goto_1b
    invoke-virtual {v7}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v3, v1

    const/4 v7, 0x1

    if-gt v3, v7, :cond_90

    move v7, v6

    :cond_24
    move v11, v7

    move-object v12, v1

    move-object v13, v1

    move v14, v7

    :goto_28
    aget-char v7, v12, v11

    rem-int/lit8 v1, v14, 0x7

    packed-switch v1, :pswitch_data_92

    const/4 v1, 0x2

    :goto_30
    xor-int/2addr v1, v7

    int-to-char v1, v1

    aput-char v1, v12, v11

    add-int/lit8 v7, v14, 0x1

    if-nez v3, :cond_3c

    move v11, v3

    move-object v12, v13

    move v14, v7

    goto :goto_28

    :cond_3c
    move-object v1, v13

    :goto_3d
    if-gt v3, v7, :cond_24

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v3}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    packed-switch v4, :pswitch_data_a2

    add-int/lit8 v1, v8, 0x1

    aput-object v3, v15, v8

    add-int v4, v10, v9

    if-ge v4, v0, :cond_59

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v9

    move v3, v1

    goto :goto_10

    :cond_59
    const-string v2, "\u0010;q\rS$m3!=\u0006\u001c4\"3*t\u001b\u0007z\"\r\u00127n\u001c\u001a.c\";r\u0006Sg"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x15

    move v4, v5

    :goto_62
    add-int/lit8 v10, v4, 0x1

    add-int v4, v10, v3

    invoke-virtual {v2, v10, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    move v4, v6

    move v8, v1

    move v9, v3

    goto :goto_1b

    :pswitch_6e  #0x0
    add-int/lit8 v1, v8, 0x1

    aput-object v3, v15, v8

    add-int v4, v10, v9

    if-ge v4, v0, :cond_7b

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    goto :goto_62

    :cond_7b
    sput-object v15, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    return-void

    :pswitch_7e  #0x0
    const/16 v1, 0x56

    goto :goto_30

    :pswitch_81  #0x1
    const/16 v1, 0x52

    goto :goto_30

    :pswitch_84  #0x2
    const/16 v1, 0x1d

    goto :goto_30

    :pswitch_87  #0x3
    const/16 v1, 0x68

    goto :goto_30

    :pswitch_8a  #0x4
    const/16 v1, 0x73

    goto :goto_30

    :pswitch_8d  #0x5
    const/16 v1, 0x40

    goto :goto_30

    :cond_90
    move v7, v6

    goto :goto_3d

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_7e  #00000000
        :pswitch_81  #00000001
        :pswitch_84  #00000002
        :pswitch_87  #00000003
        :pswitch_8a  #00000004
        :pswitch_8d  #00000005
    .end packed-switch

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_6e  #00000000
    .end packed-switch
.end method

.method public static a(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v6, 0x0

    const/16 v0, 0x1000

    new-array v2, v0, [B

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    int-to-long v0, v6

    :cond_8
    :goto_8
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-ne v5, v4, :cond_12

    if-nez v3, :cond_8

    return-wide v0

    :cond_12
    invoke-virtual {p1, v2, v6, v4}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v4, v4

    add-long/2addr v0, v4

    goto :goto_8
.end method

.method public static a(Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->exists()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_b

    move-result v0

    if-nez v1, :cond_14

    if-nez v0, :cond_d

    :cond_a
    return-void

    :catch_b
    move-exception v0

    throw v0

    :cond_d
    invoke-static {p0}, Lcom/nh/backuptool/g;->b(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    :cond_14
    if-nez v0, :cond_a

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(Ljava/io/File;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;Ljava/io/File;Z)V

    return-void
.end method

.method public static a(Ljava/io/File;Ljava/io/File;Ljava/io/FileFilter;Z)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v2, 0x0

    sget-boolean v4, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    if-nez v4, :cond_170

    if-nez p0, :cond_14

    :try_start_7
    new-instance v0, Ljava/lang/NullPointerException;

    sget-object v1, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_12} :catch_12

    :catch_12
    move-exception v0

    throw v0

    :cond_14
    move-object v0, p1

    :goto_15
    if-nez v4, :cond_28

    if-nez v0, :cond_27

    :try_start_19
    new-instance v0, Ljava/lang/NullPointerException;

    sget-object v1, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v2, 0x8

    aget-object v1, v1, v2

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_25} :catch_25

    :catch_25
    move-exception v0

    throw v0

    :cond_27
    move-object v0, p0

    :cond_28
    :try_start_28
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2b} :catch_64

    move-result v0

    if-nez v4, :cond_6a

    if-nez v0, :cond_66

    :try_start_30
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v4, 0x4

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v3, 0x3

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_62} :catch_62

    :catch_62
    move-exception v0

    throw v0

    :catch_64
    move-exception v0

    :try_start_65
    throw v0
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_66} :catch_62

    :cond_66
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    :cond_6a
    if-nez v4, :cond_ae

    if-nez v0, :cond_a2

    :try_start_6e
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_a0} :catch_a0

    :catch_a0
    move-exception v0

    throw v0

    :cond_a2
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    :cond_ae
    if-eqz v0, :cond_10d

    :try_start_b0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v5, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    sget-object v4, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v5, 0xf

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0xb

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10b
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_10b} :catch_10b

    :catch_10b
    move-exception v0

    throw v0

    :cond_10d
    const/4 v0, 0x0

    check-cast v0, Ljava/util/List;

    if-nez v4, :cond_16e

    :try_start_112
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_112 .. :try_end_11d} :catch_146

    move-result v1

    if-eqz v1, :cond_139

    if-nez p2, :cond_154

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    :goto_126
    if-nez v4, :cond_13c

    if-eqz v1, :cond_139

    if-nez v4, :cond_13c

    :try_start_12c
    array-length v3, v1
    :try_end_12d
    .catch Ljava/io/IOException; {:try_start_12c .. :try_end_12d} :catch_14a

    if-lez v3, :cond_139

    new-instance v0, Ljava/util/ArrayList;

    array-length v3, v1

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    :goto_136
    :try_start_136
    array-length v5, v1
    :try_end_137
    .catch Ljava/io/IOException; {:try_start_136 .. :try_end_137} :catch_14c

    if-lt v3, v5, :cond_159

    :cond_139
    :goto_139
    invoke-static {p0, p1, p2, p3, v0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/List;)V

    :cond_13c
    if-eqz v4, :cond_145

    :try_start_13e
    sget-boolean v0, Lcom/nh/backuptool/BackupTool;->l:Z
    :try_end_140
    .catch Ljava/io/IOException; {:try_start_13e .. :try_end_140} :catch_14e

    if-eqz v0, :cond_152

    move v0, v2

    :goto_143
    sput-boolean v0, Lcom/nh/backuptool/BackupTool;->l:Z

    :cond_145
    return-void

    :catch_146
    move-exception v0

    :try_start_147
    throw v0
    :try_end_148
    .catch Ljava/io/IOException; {:try_start_147 .. :try_end_148} :catch_148

    :catch_148
    move-exception v0

    throw v0

    :catch_14a
    move-exception v0

    throw v0

    :catch_14c
    move-exception v0

    throw v0

    :catch_14e
    move-exception v0

    :try_start_14f
    throw v0
    :try_end_150
    .catch Ljava/io/IOException; {:try_start_14f .. :try_end_150} :catch_150

    :catch_150
    move-exception v0

    throw v0

    :cond_152
    const/4 v0, 0x1

    goto :goto_143

    :cond_154
    invoke-virtual {p0, p2}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v1

    goto :goto_126

    :cond_159
    new-instance v5, Ljava/io/File;

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_136

    :cond_16e
    move-object p0, p1

    goto :goto_139

    :cond_170
    move-object v0, p0

    goto/16 :goto_15
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->exists()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_48

    move-result v0

    if-nez v3, :cond_52

    if-eqz v0, :cond_4e

    :try_start_a
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_4a

    move-result v0

    if-nez v3, :cond_9c

    if-nez v0, :cond_98

    :try_start_12
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v4, 0x15

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0xc

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_46} :catch_46

    :catch_46
    move-exception v0

    throw v0

    :catch_48
    move-exception v0

    :try_start_49
    throw v0
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4a} :catch_4a

    :catch_4a
    move-exception v0

    :try_start_4b
    throw v0
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_4c} :catch_4c

    :catch_4c
    move-exception v0

    :try_start_4d
    throw v0
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_4e} :catch_46

    :cond_4e
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    :cond_52
    if-nez v3, :cond_8d

    if-nez v0, :cond_8c

    :try_start_56
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v4, 0x17

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0xe

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8a
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_8a} :catch_8a

    :catch_8a
    move-exception v0

    throw v0

    :cond_8c
    move v0, p3

    :cond_8d
    if-nez v3, :cond_9c

    if-eqz v0, :cond_98

    :try_start_91
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/File;->setLastModified(J)Z
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_98} :catch_d4

    :cond_98
    invoke-virtual {p1}, Ljava/io/File;->canWrite()Z

    move-result v0

    :cond_9c
    if-nez v0, :cond_d6

    :try_start_9e
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v4, 0x17

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0xa

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d2
    .catch Ljava/io/IOException; {:try_start_9e .. :try_end_d2} :catch_d2

    :catch_d2
    move-exception v0

    throw v0

    :catch_d4
    move-exception v0

    throw v0

    :cond_d6
    if-nez p2, :cond_fd

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    :cond_dc
    if-nez v0, :cond_103

    :try_start_de
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0xd

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_fb
    .catch Ljava/io/IOException; {:try_start_de .. :try_end_fb} :catch_fb

    :catch_fb
    move-exception v0

    throw v0

    :cond_fd
    invoke-virtual {p0, p2}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v3, :cond_dc

    :cond_103
    const/4 v1, 0x0

    :cond_104
    array-length v2, v0

    if-lt v1, v2, :cond_108

    return-void

    :cond_108
    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v3, :cond_123

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-le v4, v5, :cond_11e

    const-string v4, ":"

    const-string v5, "-"

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    :cond_11e
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_123
    :try_start_123
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->h()Z
    :try_end_126
    .catch Ljava/io/IOException; {:try_start_123 .. :try_end_126} :catch_16b

    move-result v2

    if-nez v3, :cond_139

    if-eqz v2, :cond_177

    :try_start_12b
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v5, 0x12

    aget-object v4, v4, v5

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    :try_end_138
    .catch Ljava/io/IOException; {:try_start_12b .. :try_end_138} :catch_16d

    move-result v2

    :cond_139
    if-eqz v2, :cond_177

    move v2, v1

    :cond_13c
    :goto_13c
    add-int/lit8 v1, v2, 0x1

    if-eqz v3, :cond_104

    move v2, v1

    :goto_141
    if-nez v3, :cond_175

    if-eqz p4, :cond_154

    move-object v1, p4

    :goto_146
    :try_start_146
    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    :try_end_14f
    .catch Ljava/io/IOException; {:try_start_146 .. :try_end_14f} :catch_16f

    move-result v1

    if-nez v3, :cond_15c

    if-nez v1, :cond_13c

    :cond_154
    :try_start_154
    aget-object v1, v0, v2

    if-nez v3, :cond_167

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z
    :try_end_15b
    .catch Ljava/io/IOException; {:try_start_154 .. :try_end_15b} :catch_171

    move-result v1

    :cond_15c
    if-eqz v1, :cond_165

    :try_start_15e
    aget-object v1, v0, v2

    invoke-static {v1, p0, p2, p3, p4}, Lcom/nh/backuptool/g;->a(Ljava/io/File;Ljava/io/File;Ljava/io/FileFilter;ZLjava/util/List;)V
    :try_end_163
    .catch Ljava/io/IOException; {:try_start_15e .. :try_end_163} :catch_173

    if-eqz v3, :cond_13c

    :cond_165
    aget-object v1, v0, v2

    :cond_167
    invoke-static {v1, p0, p3}, Lcom/nh/backuptool/g;->b(Ljava/io/File;Ljava/io/File;Z)V

    goto :goto_13c

    :catch_16b
    move-exception v0

    :try_start_16c
    throw v0
    :try_end_16d
    .catch Ljava/io/IOException; {:try_start_16c .. :try_end_16d} :catch_16d

    :catch_16d
    move-exception v0

    throw v0

    :catch_16f
    move-exception v0

    throw v0

    :catch_171
    move-exception v0

    throw v0

    :catch_173
    move-exception v0

    throw v0

    :cond_175
    move-object v1, p4

    goto :goto_146

    :cond_177
    move v2, v1

    goto :goto_141
.end method

.method public static a(Ljava/io/File;Ljava/io/File;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    check-cast v0, Ljava/io/FileFilter;

    invoke-static {p0, p1, v0, p2}, Lcom/nh/backuptool/g;->a(Ljava/io/File;Ljava/io/File;Ljava/io/FileFilter;Z)V

    return-void
.end method

.method public static a(Ljava/io/InputStream;)V
    .registers 2

    sget-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    if-nez v0, :cond_6

    if-eqz p0, :cond_9

    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_a

    :cond_9
    :goto_9
    return-void

    :catch_a
    move-exception v0

    goto :goto_9
.end method

.method public static a(Ljava/io/OutputStream;)V
    .registers 2

    sget-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    if-nez v0, :cond_6

    if-eqz p0, :cond_9

    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_9} :catch_a

    :cond_9
    :goto_9
    return-void

    :catch_a
    move-exception v0

    goto :goto_9
.end method

.method public static b(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    invoke-static {p0, p1}, Lcom/nh/backuptool/g;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    move-result-wide v2

    const v0, 0x7fffffff

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-nez v1, :cond_11

    if-lez v0, :cond_12

    const/4 v0, -0x1

    :cond_11
    :goto_11
    return v0

    :cond_12
    long-to-int v0, v2

    goto :goto_11
.end method

.method public static b(Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v1, 0x0

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_3
    invoke-virtual {p0}, Ljava/io/File;->exists()Z
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6} :catch_2a

    move-result v0

    if-nez v3, :cond_32

    if-nez v0, :cond_2c

    :try_start_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0x13

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_28} :catch_28

    :catch_28
    move-exception v0

    throw v0

    :catch_2a
    move-exception v0

    :try_start_2b
    throw v0
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2c} :catch_28

    :cond_2c
    if-nez v3, :cond_a5

    :try_start_2e
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_52

    move-result v0

    :cond_32
    if-nez v0, :cond_54

    :try_start_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v3, 0x7

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_50} :catch_50

    :catch_50
    move-exception v0

    throw v0

    :catch_52
    move-exception v0

    throw v0

    :cond_54
    move-object v0, p0

    :goto_55
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_7a

    :try_start_5b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0x10

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_78} :catch_78

    :catch_78
    move-exception v0

    throw v0

    :cond_7a
    const/4 v0, 0x0

    check-cast v0, Ljava/io/IOException;

    move v2, v1

    :goto_7e
    :try_start_7e
    array-length v5, v4
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_7e .. :try_end_7f} :catch_86

    if-lt v2, v5, :cond_8a

    if-nez v3, :cond_85

    if-eqz v0, :cond_95

    :cond_85
    throw v0

    :catch_86
    move-exception v0

    :try_start_87
    throw v0
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_88} :catch_88

    :catch_88
    move-exception v0

    throw v0

    :cond_8a
    aget-object v5, v4, v2

    :try_start_8c
    invoke-static {v5}, Lcom/nh/backuptool/g;->c(Ljava/io/File;)V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_8f} :catch_92

    :cond_8f
    add-int/lit8 v2, v2, 0x1

    goto :goto_7e

    :catch_92
    move-exception v0

    if-eqz v3, :cond_8f

    :cond_95
    :try_start_95
    sget-boolean v0, Lcom/nh/backuptool/BackupTool;->l:Z
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_97} :catch_9f

    if-eqz v0, :cond_9e

    if-eqz v3, :cond_a3

    move v0, v1

    :goto_9c
    sput-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :cond_9e
    return-void

    :catch_9f
    move-exception v0

    :try_start_a0
    throw v0
    :try_end_a1
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_a1} :catch_a1

    :catch_a1
    move-exception v0

    throw v0

    :cond_a3
    const/4 v0, 0x1

    goto :goto_9c

    :cond_a5
    move-object v0, p0

    goto :goto_55
.end method

.method private static b(Ljava/io/File;Ljava/io/File;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->exists()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_46

    move-result v0

    if-nez v1, :cond_e

    if-eqz v0, :cond_4a

    :try_start_a
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_48

    move-result v0

    :cond_e
    if-eqz v0, :cond_4a

    :try_start_10
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v4, 0x17

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0x9

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_44} :catch_44

    :catch_44
    move-exception v0

    throw v0

    :catch_46
    move-exception v0

    :try_start_47
    throw v0
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_48} :catch_48

    :catch_48
    move-exception v0

    throw v0

    :cond_4a
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_4f
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_54
    .catchall {:try_start_4f .. :try_end_54} :catchall_ca

    :try_start_54
    invoke-static {v2, v0}, Lcom/nh/backuptool/g;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_c5

    :try_start_57
    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/OutputStream;)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_ca

    invoke-static {v2}, Lcom/nh/backuptool/g;->a(Ljava/io/InputStream;)V

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v1, :cond_cf

    if-eqz v0, :cond_d0

    :try_start_6b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v5, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v6, 0x14

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    sget-object v4, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v5, 0x11

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_c3
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_c3} :catch_c3

    :catch_c3
    move-exception v0

    throw v0

    :catchall_c5
    move-exception v1

    :try_start_c6
    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/OutputStream;)V

    throw v1
    :try_end_ca
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_ca

    :catchall_ca
    move-exception v0

    invoke-static {v2}, Lcom/nh/backuptool/g;->a(Ljava/io/InputStream;)V

    throw v0

    :cond_cf
    move p2, v0

    :cond_d0
    if-nez v1, :cond_db

    if-eqz p2, :cond_db

    :try_start_d4
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/io/File;->setLastModified(J)Z
    :try_end_db
    .catch Ljava/io/IOException; {:try_start_d4 .. :try_end_db} :catch_dc

    :cond_db
    return-void

    :catch_dc
    move-exception v0

    throw v0
.end method

.method public static c(Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-boolean v2, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_e

    move-result v0

    if-nez v2, :cond_16

    if-eqz v0, :cond_12

    :try_start_a
    invoke-static {p0}, Lcom/nh/backuptool/g;->a(Ljava/io/File;)V

    :cond_d
    return-void

    :catch_e
    move-exception v0

    throw v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_10} :catch_10

    :catch_10
    move-exception v0

    throw v0

    :cond_12
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    :cond_16
    :try_start_16
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_19} :catch_3f

    move-result v1

    if-nez v2, :cond_5d

    if-nez v1, :cond_d

    :goto_1e
    if-nez v0, :cond_41

    :try_start_20
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/16 v3, 0x16

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_3d} :catch_3d

    :catch_3d
    move-exception v0

    throw v0

    :catch_3f
    move-exception v0

    throw v0

    :cond_41
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lcom/nh/backuptool/g;->a:[Ljava/lang/String;

    const/4 v3, 0x5

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5d
    move v0, v1

    goto :goto_1e
.end method
