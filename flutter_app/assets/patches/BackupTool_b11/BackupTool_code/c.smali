.class Lcom/nh/backuptool/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# static fields
.field private static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    const-string v0, "`l\u001aWA\u001a:Mb\u0015cf\u0005\u0001V]\u0018H\\"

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

    const/16 v0, 0x6e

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

    sput-object v0, Lcom/nh/backuptool/c;->a:Ljava/lang/String;

    return-void

    :pswitch_33  #0x0
    const/16 v0, 0x22

    goto :goto_18

    :pswitch_36  #0x1
    const/16 v0, 0xd

    goto :goto_18

    :pswitch_39  #0x2
    const/16 v0, 0x79

    goto :goto_18

    :pswitch_3c  #0x3
    const/16 v0, 0x3c

    goto :goto_18

    :pswitch_3f  #0x4
    const/16 v0, 0x34

    goto :goto_18

    :pswitch_42  #0x5
    const/16 v0, 0x6a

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

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2
    .annotation runtime Ljava/lang/Override;
    .end annotation

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5
    .annotation runtime Ljava/lang/Override;
    .end annotation

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 8
    .annotation runtime Ljava/lang/Override;
    .end annotation

    :try_start_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_4e

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/nh/backuptool/c;->a:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->g()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->a(Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_4e} :catch_4f

    :cond_4e
    return-void

    :catch_4f
    move-exception v0

    throw v0
.end method
