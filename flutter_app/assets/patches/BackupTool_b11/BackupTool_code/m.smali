.class Lcom/nh/backuptool/m;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/16 v7, 0x75

    const-string v0, "G\u0001_\u0012bh"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, v3, :cond_26

    :cond_d
    move v3, v2

    move-object v4, v0

    move-object v5, v0

    move v6, v2

    :goto_11
    aget-char v2, v4, v3

    rem-int/lit8 v0, v6, 0x7

    packed-switch v0, :pswitch_data_46

    move v0, v7

    :goto_19
    xor-int/2addr v0, v2

    int-to-char v0, v0

    aput-char v0, v4, v3

    add-int/lit8 v2, v6, 0x1

    if-nez v1, :cond_25

    move v3, v1

    move-object v4, v5

    move v6, v2

    goto :goto_11

    :cond_25
    move-object v0, v5

    :cond_26
    if-gt v1, v2, :cond_d

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/m;->a:Ljava/lang/String;

    return-void

    :pswitch_34  #0x0
    const/16 v0, 0x68

    goto :goto_19

    :pswitch_37  #0x1
    move v0, v7

    goto :goto_19

    :pswitch_39  #0x2
    const/16 v0, 0x3a

    goto :goto_19

    :pswitch_3c  #0x3
    const/16 v0, 0x7f

    goto :goto_19

    :pswitch_3f  #0x4
    const/16 v0, 0x12

    goto :goto_19

    :pswitch_42  #0x5
    const/16 v0, 0x47

    goto :goto_19

    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_34  #00000000
        :pswitch_37  #00000001
        :pswitch_39  #00000002
        :pswitch_3c  #00000003
        :pswitch_3f  #00000004
        :pswitch_42  #00000005
    .end packed-switch
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    sget-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_19

    :try_start_a
    array-length v0, v1
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_b} :catch_10

    if-nez v0, :cond_12

    const-string v0, ""

    :goto_f
    return-object v0

    :catch_10
    move-exception v0

    throw v0

    :cond_12
    move-object v0, v1

    :goto_13
    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    goto :goto_f

    :cond_19
    move-object v0, v1

    goto :goto_13
.end method

.method private static a(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v3, 0x800

    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    sget-boolean v5, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    const/4 v0, 0x0

    check-cast v0, Ljava/io/BufferedInputStream;

    move v0, v1

    :cond_d
    array-length v2, v4

    if-lt v0, v2, :cond_11

    return-void

    :cond_11
    aget-object v6, v4, v0

    :try_start_13
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_60

    move-result v2

    if-nez v5, :cond_23

    if-eqz v2, :cond_22

    :try_start_1b
    invoke-static {p0, v6, p2}, Lcom/nh/backuptool/m;->a(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1e} :catch_62

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    if-eqz v5, :cond_d

    :cond_22
    move v2, v3

    :cond_23
    new-array v2, v2, [B

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/io/BufferedInputStream;

    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v7}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v9, v10, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    new-instance v7, Ljava/util/zip/ZipEntry;

    sget-object v10, Lcom/nh/backuptool/m;->a:Ljava/lang/String;

    const-string v11, ""

    invoke-virtual {v8, v10, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-virtual {v7, v10, v11}, Ljava/util/zip/ZipEntry;->setTime(J)V

    invoke-virtual {p0, v7}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    :cond_4e
    :goto_4e
    invoke-virtual {v9, v2, v1, v3}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_5c

    :try_start_55
    invoke-virtual {v9}, Ljava/io/BufferedInputStream;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_64

    if-nez v5, :cond_4e

    if-eqz v5, :cond_1e

    :cond_5c
    invoke-virtual {p0, v2, v1, v7}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_4e

    :catch_60
    move-exception v0

    :try_start_61
    throw v0
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_62} :catch_62

    :catch_62
    move-exception v0

    throw v0

    :catch_64
    move-exception v0

    :try_start_65
    throw v0
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_66} :catch_66

    :catch_66
    move-exception v0

    throw v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 12

    const/16 v2, 0x800

    const/4 v1, 0x0

    sget-boolean v3, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_b
    check-cast v0, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/util/zip/ZipOutputStream;

    new-instance v6, Ljava/io/BufferedOutputStream;

    invoke-direct {v6, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v5, v6}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_1f} :catch_36

    move-result v0

    if-nez v3, :cond_3a

    if-eqz v0, :cond_39

    :try_start_24
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v5, v4, v0}, Lcom/nh/backuptool/m;->a(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2f} :catch_34

    :cond_2f
    :try_start_2f
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V

    :cond_32
    const/4 v0, 0x1

    :goto_33
    return v0

    :catch_34
    move-exception v0

    throw v0

    :catch_36
    move-exception v0

    move v0, v1

    goto :goto_33

    :cond_39
    move v0, v2

    :cond_3a
    new-array v0, v0, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/io/BufferedInputStream;

    const/16 v7, 0x800

    invoke-direct {v6, v2, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-static {p0}, Lcom/nh/backuptool/m;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v2, v8, v9}, Ljava/util/zip/ZipEntry;->setTime(J)V

    invoke-virtual {v5, v2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    :goto_5b
    const/4 v2, 0x0

    const/16 v4, 0x800

    invoke-virtual {v6, v0, v2, v4}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_2f

    const/4 v4, 0x0

    invoke-virtual {v5, v0, v4, v2}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_69} :catch_36

    if-nez v3, :cond_32

    goto :goto_5b
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    const/4 v1, 0x1

    const/4 v2, 0x0

    sget-boolean v4, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_4
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->mkdir()Z

    new-instance v6, Ljava/util/zip/ZipFile;

    const/4 v3, 0x1

    invoke-direct {v6, v0, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;I)V

    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v7

    :cond_1b
    :goto_1b
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    :goto_1f
    if-nez v0, :cond_28

    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V

    if-nez v4, :cond_83

    move v0, v1

    :goto_27
    return v0

    :cond_28
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_3e} :catch_7e

    :try_start_3e
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-nez v4, :cond_81

    if-nez v3, :cond_1b

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-virtual {v6, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v0, 0x800

    new-array v0, v0, [B

    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance v8, Ljava/io/BufferedOutputStream;

    const/16 v10, 0x800

    invoke-direct {v8, v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    :cond_5f
    :goto_5f
    const/4 v9, 0x0

    const/16 v10, 0x800

    invoke-virtual {v3, v0, v9, v10}, Ljava/io/BufferedInputStream;->read([BII)I
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_65} :catch_7c

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_77

    :try_start_69
    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->flush()V

    invoke-virtual {v8}, Ljava/io/BufferedOutputStream;->close()V

    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V
    :try_end_72
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_72} :catch_7c
    .catch Ljava/lang/NullPointerException; {:try_start_69 .. :try_end_72} :catch_75

    if-nez v4, :cond_5f

    goto :goto_1b

    :catch_75
    move-exception v0

    throw v0

    :cond_77
    const/4 v10, 0x0

    :try_start_78
    invoke-virtual {v8, v0, v10, v9}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_7b} :catch_7c

    goto :goto_5f

    :catch_7c
    move-exception v0

    goto :goto_1b

    :catch_7e
    move-exception v0

    move v0, v2

    goto :goto_27

    :cond_81
    move v0, v3

    goto :goto_1f

    :cond_83
    move v0, v1

    goto :goto_1f
.end method
