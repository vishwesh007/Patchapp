.class public Lcom/nh/backuptool/BackupTool;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljava/lang/String;

.field private static b:Z

.field private static c:Lcom/nh/backuptool/BackupToolActivity;

.field private static d:Ljava/util/List;

.field private static e:Landroid/app/AlertDialog;

.field private static f:Ljava/lang/String;

.field private static g:Landroid/content/SharedPreferences;

.field private static h:I

.field private static i:Ljava/lang/String;

.field private static j:Landroid/widget/LinearLayout$LayoutParams;

.field private static k:Landroid/widget/LinearLayout$LayoutParams;

.field public static l:Z

.field private static m:I

.field private static n:I

.field private static o:Ljava/lang/String;

.field private static p:Landroid/content/Context;

.field private static final q:[Ljava/lang/String;


# direct methods
.method static final constructor <clinit>()V
    .registers 14

    const/16 v0, 0x38

    new-array v13, v0, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v2, "y\u0007\u0010*(?Od<v/K|[3\u0010M\u0007ЊѓЄЧЮѓѺ\u00122\u0010Z\u0004\u0004cR2!_\u0004\u000edFI\fQ\u000b\u0010мѕЎХѝФ\u0016љѓЇќћУ\u00183M)ЏШЏЧѕЬѽФCѺїќЪ\u0016ЬЮЄїњС\u0016УљЎѐѕЪѷђCЃђEРѻЧѓЁљљ0\u000bЏѝѿЦЧСЋУёЅI)|\rZ\u0015\nxR3\u0013[\u0015\bxEn\nQ\tKFdT7{8 IbX1p&)NeI,l&\"T\u0005ЌЮЄїњ\u001cоїЎќѐЬЎШCЌЧѐЭЃРўѵТEѕІФјЀѕK?\u0018\u0014нѓѿјѕЫЈЯљЎGССЏЦѝЌIK?\bt\rJ\u0002\u0017\u007fWq\u00043\u0019W\u0017\u00052\u0017[\n\u0015$2\u0010Z\u0004\u0004cR2\u0005Q\u000b\u0001tD,O\u0011\u0014\u0001rWo\u0007\u0011#&X{2\u0005Q\u000b\u0001tD/\u0003g\nN%ољЎѐѕЬЋЭЬ\u001eјѕЮЌЭCЏЪџСЉУё\u001eњѐ1ѷўЪЋЦЧУѵШС\u0013[\nR\u0002EfDt\u0017[G\u0003p_q\u0006Z]E\u0013_\u0002]\f\u0010abr\fR87~Yi3_\u0013\r\'ЌЮЄїњњ\u0016ЩјѱGШѓЈЮѝ\u001eјХЩЍУѕЋњѝў\u0016Рі\u001eњѕШЂШўѵF\u0019ЂіѾђђСЉўТѼџЧѝ\u0016ТУІќћЧЃРћЋX\rЂіѾђђСЉўТѼџЧѝ%ЉѝЏїїЩѴёCЊЧЦТЎШCЁїњЫЎ5ФЋЧѐЦ\u0016ЪѓЁШЧђѸ4Y\u0019ЂѓЁѝѕ1ѷУЦѾїјФЋХЬ\u001eіШЫІТѝЌ]\u0007ЊѓЄЧЮѓѺ\bx\u001bJ\u0002\u0017\u007fWq\t2\u0007_\u0013\u0004?Lt\u0013\u0015ЇѝЁџХЯЄЭўІђEѕІФјЀѕK?\u0018\t2\u0007_\u0013\u0004?Lt\u0013\u0004~\fN\u001eK!\u0002\u001e\u000f\u0017tP AV\u0013\u0011aE\'L\u0011S\u0015uW3\u0017QH\u0003~Dh\u000e\u0011\u000e\u000buSeMN\u000f\u0015.Eu\fI\u0012\u0016tD U\tRR%\u0006/A\u0000\u0005\u001c1xr<v\u0006\b|So_\u0011\u0006[\u0006y\u0006R\u0002\u0011t\u001aЀі\u001eјћЫІЪШЌїЧѝ\u0016ЩћЎќћТ\u0016ќўЀѕѕ\u0014ЌЮЄїњ1ѵќќЋЯјЯ\u0016ќѝЉѓѕЬ\b2\u0001_\u0004\u000edFB\u00052\nP\u0001\n\u0004s\u0016R\u000b\u0014ЌЮЄїњ1ЈЧѓЉїўѐѹ=ќѽЦЧ0\u0005~\fN\u001eW\u00052\u0017[\n\u0015\'Ѐі\u001eћћТѵ=ќЀќЦіЎџЯ\u001eѓћѐѴўќ\u001eѝEЮІТљЋGєќЌЭќЀѕ\tX\u001b]\u0002\u0015e_r\r\u0007ЏШЏЧѕѓѺ\u00122\u0010Z\u0004\u0004cR2!_\u0004\u000edFI\fQ\u000b\n_\u0002]\f\u0010abr\fR\n2MZ\u000e\u0016pTq\u0006Z\u001aЏШЏђХЩѴШCЁїњЫЎ=їЅШEРѻЧѓЁї_\u0005h\rD\u000e\u0015\u0015ЇѝЁџХЯЄЭўІђEѕІФјЀѕK?\u0018\'Ѐі\u001eћћТѵ=ќЀќЦіЎџЯ\u001eѓћѐѴўќ\u001eѝEЮІТљЋGєќЌЭќЀѕUЂѝЈїўђЏќСЎKEЮѶШїЀЦЧСЄёСЋG2C\u007fI&a\"=EsO-\u007f+:BbR1\u007f  1Ў=.\u007f)$VsB&f3 Cx\\/a41^d\\${GХСЁѝіѶђјЩѹ3\u0006y\u0006R\u0002\u0011t\u0004t\rX\b\u0006{\fR\u0003\u0000c\u000eЏШЏђХЩѴШCЏЪџСЉ"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v7, 0x11

    const/4 v1, -0x1

    move v3, v1

    :goto_f
    add-int/lit8 v8, v3, 0x1

    add-int v1, v8, v7

    invoke-virtual {v2, v8, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v1, -0x1

    move v4, v1

    move-object v5, v3

    :goto_1a
    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    array-length v3, v1

    const/4 v5, 0x0

    const/4 v9, 0x1

    if-gt v3, v9, :cond_3d

    :cond_23
    move v9, v5

    move-object v10, v1

    move-object v11, v1

    move v12, v5

    :goto_27
    aget-char v5, v10, v9

    rem-int/lit8 v1, v12, 0x7

    packed-switch v1, :pswitch_data_cc

    const/16 v1, 0x36

    :goto_30
    xor-int/2addr v1, v5

    int-to-char v1, v1

    aput-char v1, v10, v9

    add-int/lit8 v5, v12, 0x1

    if-nez v3, :cond_3c

    move v9, v3

    move-object v10, v11

    move v12, v5

    goto :goto_27

    :cond_3c
    move-object v1, v11

    :cond_3d
    if-gt v3, v5, :cond_23

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v3}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v3

    packed-switch v4, :pswitch_data_dc

    add-int/lit8 v1, v6, 0x1

    aput-object v3, v13, v6

    add-int v3, v8, v7

    if-ge v3, v0, :cond_59

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    move v6, v1

    goto :goto_f

    :cond_59
    const-string v2, "ЂУЀјЦѐѴХСѲGњСЉЧР\u001eіѝРЍХѝѼђџK!\u0002\u001e\u000f\u0017tP AV\u0013\u0011aE\'L\u0011S\u0015uW3\u0017QH\u0003~Dh\u000e\u0011\u000e\u000buSeMN\u000f\u0015.Eu\fI\u0012\u0016tD U\tRR%\u0006/A\u0000\u0005\u001c1xr<v\u0006\b|So_\u0011\u0006["

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x1a

    const/4 v4, -0x1

    :goto_62
    add-int/lit8 v8, v4, 0x1

    add-int v4, v8, v3

    invoke-virtual {v2, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    move v6, v1

    move v7, v3

    goto :goto_1a

    :pswitch_6e  #0x0
    add-int/lit8 v1, v6, 0x1

    aput-object v3, v13, v6

    add-int v4, v8, v7

    if-ge v4, v0, :cond_7b

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    goto :goto_62

    :cond_7b
    sput-object v13, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/nh/backuptool/BackupTool;->b:Z

    const/4 v0, 0x0

    sput v0, Lcom/nh/backuptool/BackupTool;->h:I

    const/4 v0, 0x0

    sput v0, Lcom/nh/backuptool/BackupTool;->m:I

    const/4 v0, 0x0

    sput v0, Lcom/nh/backuptool/BackupTool;->n:I

    const-string v0, ""

    sput-object v0, Lcom/nh/backuptool/BackupTool;->o:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    const-string v0, ""

    sput-object v0, Lcom/nh/backuptool/BackupTool;->i:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    sput-object v0, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    sput-object v0, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    return-void

    :pswitch_b3  #0x0
    const/16 v1, 0x1d

    goto/16 :goto_30

    :pswitch_b7  #0x1
    const/16 v1, 0x63

    goto/16 :goto_30

    :pswitch_bb  #0x2
    const/16 v1, 0x3e

    goto/16 :goto_30

    :pswitch_bf  #0x3
    const/16 v1, 0x67

    goto/16 :goto_30

    :pswitch_c3  #0x4
    const/16 v1, 0x65

    goto/16 :goto_30

    :pswitch_c7  #0x5
    const/16 v1, 0x11

    goto/16 :goto_30

    nop

    :pswitch_data_cc
    .packed-switch 0x0
        :pswitch_b3  #00000000
        :pswitch_b7  #00000001
        :pswitch_bb  #00000002
        :pswitch_bf  #00000003
        :pswitch_c3  #00000004
        :pswitch_c7  #00000005
    .end packed-switch

    :pswitch_data_dc
    .packed-switch 0x0
        :pswitch_6e  #00000000
    .end packed-switch
.end method

.method public static ShowBackupDialog(Lcom/nh/backuptool/BackupToolActivity;)Z
    .registers 16

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_4} :catch_48

    if-nez v1, :cond_d

    const/16 v2, 0x1c

    if-le v0, v2, :cond_52

    const v0, 0x10302e3

    :cond_d
    :goto_d
    new-instance v2, Landroid/view/ContextThemeWrapper;

    invoke-direct {v2, p0, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    sput-object v2, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sput-object p0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    :try_start_16
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x0

    :cond_23
    array-length v3, v2
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_24} :catch_304

    if-lt v0, v3, :cond_56

    :goto_26
    :try_start_26
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->n()Z
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_4a

    move-result v0

    if-nez v1, :cond_47

    if-eqz v0, :cond_36

    :try_start_2e
    invoke-static {}, Lcom/nh/backuptool/BackupTool;->b()Z
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_4e

    move-result v0

    if-nez v1, :cond_47

    if-nez v0, :cond_79

    :cond_36
    :try_start_36
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x31

    aget-object v1, v1, v2

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_46} :catch_50

    const/4 v0, 0x0

    :cond_47
    :goto_47
    return v0

    :catch_48
    move-exception v0

    throw v0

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
    .catch Ljava/io/IOException; {:try_start_4d .. :try_end_4e} :catch_4e

    :catch_4e
    move-exception v0

    :try_start_4f
    throw v0
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_50} :catch_50

    :catch_50
    move-exception v0

    throw v0

    :cond_52
    const v0, 0x1030128

    goto :goto_d

    :cond_56
    aget-object v3, v2, v0

    if-nez v1, :cond_77

    :try_start_5a
    sget-object v4, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v5, 0xb

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_63} :catch_2fe

    move-result v4

    if-eqz v4, :cond_75

    :try_start_66
    sget-object v4, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_6b} :catch_300

    move-result v4

    if-nez v1, :cond_75

    if-nez v4, :cond_75

    :try_start_70
    sget-object v4, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_75} :catch_302

    :cond_75
    add-int/lit8 v0, v0, 0x1

    :cond_77
    if-eqz v1, :cond_23

    :cond_79
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->g:Landroid/content/SharedPreferences;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->g:Landroid/content/SharedPreferences;

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v3, 0x11

    aget-object v3, v2, v3

    const/16 v4, 0x2a

    aget-object v4, v2, v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->o:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v4, Lcom/nh/backuptool/BackupTool;->o:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v3, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v3, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const/16 v3, 0x2c

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_d8
    sput-object v0, Lcom/nh/backuptool/BackupTool;->i:Ljava/lang/String;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    :try_end_e2
    .catch Ljava/io/IOException; {:try_start_d8 .. :try_end_e2} :catch_307

    move-result v0

    if-nez v1, :cond_e8

    if-eqz v0, :cond_ea

    const/4 v0, 0x0

    :cond_e8
    if-eqz v1, :cond_47

    :cond_ea
    new-instance v0, Landroid/widget/TextView;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v1, 0x2d

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/widget/CheckBox;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    new-instance v6, Landroid/widget/CheckBox;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v6, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v6, v1}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    const-string v4, ""

    invoke-virtual {v1, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v6, v1}, Landroid/widget/CheckBox;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v4, Landroid/widget/TextView;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x15

    aget-object v1, v2, v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v7, Landroid/widget/EditText;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v7, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const/16 v1, 0xd

    aget-object v1, v2, v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    new-instance v8, Landroid/widget/CheckBox;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v8, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x36

    aget-object v1, v2, v1

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v5, Landroid/widget/TextView;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x16

    aget-object v1, v2, v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v9, Landroid/widget/EditText;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v9, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->j:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v1, 0x2

    aget-object v1, v2, v1

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->o:Ljava/lang/String;

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/nh/backuptool/c;

    invoke-direct {v1}, Lcom/nh/backuptool/c;-><init>()V

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v10, Landroid/widget/CheckBox;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v10, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v10, v1}, Landroid/widget/CheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x1f

    aget-object v1, v2, v1

    invoke-virtual {v10, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x12

    int-to-float v1, v1

    invoke-virtual {v10, v1}, Landroid/widget/CheckBox;->setTextSize(F)V

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v1, Landroid/widget/ScrollView;

    sget-object v11, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v1, v11}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/LinearLayout;

    sget-object v12, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v11}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x1e

    const/16 v4, 0x14

    const/16 v5, 0xa

    const/16 v9, 0x19

    invoke-virtual {v3, v0, v4, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v4, Landroid/widget/TextView;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v9, -0x2

    invoke-direct {v0, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x15

    int-to-float v0, v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Typeface;

    const/4 v5, 0x1

    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/16 v0, 0x2b

    aget-object v0, v2, v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/widget/TextView;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xa

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setLinksClickable(Z)V

    const/16 v0, 0x35

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setGravity(I)V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x30

    iput v9, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x18

    if-lt v0, v9, :cond_309

    const/16 v0, 0x37

    aget-object v0, v2, v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    :goto_2a7
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v2, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setCustomTitle(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const/16 v2, 0x14

    const/4 v3, 0x5

    const/16 v4, 0x14

    const/4 v5, 0x5

    invoke-virtual/range {v0 .. v5}, Landroid/app/AlertDialog;->setView(Landroid/view/View;IIII)V

    const/4 v1, -0x1

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/4 v3, 0x7

    aget-object v3, v2, v3

    new-instance v4, Lcom/nh/backuptool/f;

    invoke-direct {v4, v6, v8, v7, v10}, Lcom/nh/backuptool/f;-><init>(Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v1, -0x2

    const/4 v3, 0x5

    aget-object v3, v2, v3

    new-instance v4, Lcom/nh/backuptool/i;

    invoke-direct {v4, v10}, Lcom/nh/backuptool/i;-><init>(Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 v1, -0x3

    const/4 v3, 0x1

    aget-object v2, v2, v3

    new-instance v3, Lcom/nh/backuptool/l;

    invoke-direct {v3, v10}, Lcom/nh/backuptool/l;-><init>(Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const/4 v0, 0x1

    goto/16 :goto_47

    :catch_2fe
    move-exception v0

    :try_start_2ff
    throw v0
    :try_end_300
    .catch Ljava/io/IOException; {:try_start_2ff .. :try_end_300} :catch_300

    :catch_300
    move-exception v0

    :try_start_301
    throw v0
    :try_end_302
    .catch Ljava/io/IOException; {:try_start_301 .. :try_end_302} :catch_302

    :catch_302
    move-exception v0

    :try_start_303
    throw v0
    :try_end_304
    .catch Ljava/io/IOException; {:try_start_303 .. :try_end_304} :catch_304

    :catch_304
    move-exception v0

    goto/16 :goto_26

    :catch_307
    move-exception v0

    throw v0

    :cond_309
    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x1d

    aget-object v0, v0, v2

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    goto :goto_2a7
.end method

.method static a()Landroid/content/SharedPreferences;
    .registers 1

    sget-object v0, Lcom/nh/backuptool/BackupTool;->g:Landroid/content/SharedPreferences;

    return-object v0
.end method

.method static a(I)V
    .registers 1

    sput p0, Lcom/nh/backuptool/BackupTool;->h:I

    return-void
.end method

.method static a(Ljava/lang/String;)V
    .registers 1

    sput-object p0, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x33

    aget-object v1, v1, v2

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_b
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance v0, Ljava/io/OutputStreamWriter;

    invoke-direct {v0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v0, p0}, Ljava/io/OutputStreamWriter;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    invoke-virtual {v0}, Ljava/io/OutputStreamWriter;->close()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_24} :catch_25

    :goto_24
    return-void

    :catch_25
    move-exception v0

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x28

    aget-object v2, v1, v2

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v4, 0x10

    aget-object v1, v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_24
.end method

.method static a(Z)V
    .registers 1

    invoke-static {p0}, Lcom/nh/backuptool/BackupTool;->b(Z)V

    return-void
.end method

.method private static a(ZZLjava/lang/String;)V
    .registers 15

    const/4 v11, 0x1

    const/4 v3, 0x0

    sget-boolean v4, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_4
    sput-boolean p1, Lcom/nh/backuptool/BackupTool;->b:Z

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v5, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    sget-object v5, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v6, 0x21

    aget-object v5, v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    new-instance v2, Landroid/icu/text/SimpleDateFormat;

    sget-object v5, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/4 v6, 0x0

    aget-object v5, v5, v6

    invoke-direct {v2, v5}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x26

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    if-nez v4, :cond_e3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z
    :try_end_6b
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_6b} :catch_fa

    move-result v0

    if-eqz v0, :cond_1da

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    :try_start_73
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v5, 0xa

    aget-object v2, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_86
    .catch Ljava/lang/NullPointerException; {:try_start_73 .. :try_end_86} :catch_fc

    if-nez v4, :cond_1ee

    if-eqz p0, :cond_a0

    :try_start_8a
    sget-object v2, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v5, 0x18

    aget-object v2, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a0
    .catch Ljava/lang/NullPointerException; {:try_start_8a .. :try_end_a0} :catch_fe

    :cond_a0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    :goto_a4
    if-nez v4, :cond_bc

    if-nez v0, :cond_b2

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move v0, v3

    :goto_af
    :try_start_af
    array-length v5, v2

    if-lt v0, v5, :cond_108

    :cond_b2
    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v0

    sput v0, Lcom/nh/backuptool/BackupTool;->h:I
    :try_end_b8
    .catch Ljava/lang/NullPointerException; {:try_start_af .. :try_end_b8} :catch_100

    if-nez v4, :cond_e3

    :try_start_ba
    sget v0, Lcom/nh/backuptool/BackupTool;->h:I
    :try_end_bc
    .catch Ljava/lang/NullPointerException; {:try_start_ba .. :try_end_bc} :catch_102

    :cond_bc
    if-lez v0, :cond_1cf

    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x2f

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->f(Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const-string v2, ""

    :goto_d6
    :try_start_d6
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    :try_end_d9
    .catch Ljava/lang/NullPointerException; {:try_start_d6 .. :try_end_d9} :catch_104

    move-result v0

    if-nez v0, :cond_129

    if-nez v4, :cond_1eb

    :try_start_de
    sget-object v0, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/nh/backuptool/BackupTool;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e3
    .catch Ljava/lang/NullPointerException; {:try_start_de .. :try_end_e3} :catch_106

    :cond_e3
    :goto_e3
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x20

    aget-object v1, v1, v2

    invoke-static {v0, v1, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    return-void

    :catch_fa
    move-exception v0

    throw v0

    :catch_fc
    move-exception v0

    :try_start_fd
    throw v0
    :try_end_fe
    .catch Ljava/lang/NullPointerException; {:try_start_fd .. :try_end_fe} :catch_fe

    :catch_fe
    move-exception v0

    throw v0

    :catch_100
    move-exception v0

    :try_start_101
    throw v0
    :try_end_102
    .catch Ljava/lang/NullPointerException; {:try_start_101 .. :try_end_102} :catch_102

    :catch_102
    move-exception v0

    throw v0

    :catch_104
    move-exception v0

    :try_start_105
    throw v0
    :try_end_106
    .catch Ljava/lang/NullPointerException; {:try_start_105 .. :try_end_106} :catch_106

    :catch_106
    move-exception v0

    throw v0

    :cond_108
    aget-object v5, v2, v0

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v7, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v8, 0x34

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_af

    :cond_129
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    :goto_12d
    check-cast v0, Ljava/util/Map$Entry;

    new-instance v6, Lcom/nh/backuptool/h;

    invoke-direct {v6}, Lcom/nh/backuptool/h;-><init>()V

    const/4 v1, 0x3

    new-array v7, v1, [Ljava/lang/String;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v8, 0x1c

    aget-object v1, v1, v8

    aput-object v1, v7, v3

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aput-object v1, v7, v11

    const/4 v8, 0x2

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v9, Ljava/lang/StringBuffer;

    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v10, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v7, v8

    invoke-virtual {v6, v7}, Lcom/nh/backuptool/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v8, "="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_d6

    :cond_1cf
    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v1, 0x1e

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->c(Ljava/lang/String;)V

    goto/16 :goto_e3

    :cond_1da
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x27

    aget-object v1, v1, v2

    invoke-static {v0, v1, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_e3

    :cond_1eb
    move-object v0, v2

    goto/16 :goto_12d

    :cond_1ee
    move v0, p0

    goto/16 :goto_a4
.end method

.method static b(I)V
    .registers 1

    sput p0, Lcom/nh/backuptool/BackupTool;->n:I

    return-void
.end method

.method static b(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/nh/backuptool/BackupTool;->e(Ljava/lang/String;)V

    return-void
.end method

.method private static b(Z)V
    .registers 3

    if-eqz p0, :cond_13

    :try_start_2
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->i:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    :cond_13
    :goto_13
    return-void

    :catch_14
    move-exception v0

    goto :goto_13
.end method

.method static b(ZZLjava/lang/String;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/nh/backuptool/BackupTool;->a(ZZLjava/lang/String;)V

    return-void
.end method

.method private static b()Z
    .registers 3

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_4} :catch_14

    if-nez v1, :cond_13

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_1a

    :try_start_a
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-nez v1, :cond_13

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    :cond_13
    :goto_13
    return v0

    :catch_14
    move-exception v0

    throw v0
    :try_end_16
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_16} :catch_16

    :catch_16
    move-exception v0

    :try_start_17
    throw v0
    :try_end_18
    .catch Ljava/lang/NullPointerException; {:try_start_17 .. :try_end_18} :catch_18

    :catch_18
    move-exception v0

    throw v0

    :cond_1a
    const/4 v0, 0x1

    goto :goto_13
.end method

.method static c()V
    .registers 0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->e()V

    return-void
.end method

.method static c(I)V
    .registers 1

    sput p0, Lcom/nh/backuptool/BackupTool;->m:I

    return-void
.end method

.method private static c(Ljava/lang/String;)V
    .registers 5

    const/4 v3, 0x1

    sput v3, Lcom/nh/backuptool/BackupTool;->h:I

    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->f(Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    new-instance v0, Lcom/nh/backuptool/h;

    invoke-direct {v0}, Lcom/nh/backuptool/h;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    sget-object v2, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method static d()I
    .registers 1

    sget v0, Lcom/nh/backuptool/BackupTool;->m:I

    return v0
.end method

.method static d(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/nh/backuptool/BackupTool;->c(Ljava/lang/String;)V

    return-void
.end method

.method private static e()V
    .registers 7

    const/4 v4, 0x3

    const/4 v6, 0x1

    sput v6, Lcom/nh/backuptool/BackupTool;->h:I

    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    aget-object v1, v0, v4

    invoke-static {v1}, Lcom/nh/backuptool/BackupTool;->f(Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v1

    sput-object v1, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const/16 v3, 0x1b

    aget-object v3, v0, v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Lcom/nh/backuptool/h;

    invoke-direct {v2}, Lcom/nh/backuptool/h;-><init>()V

    new-array v3, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0xe

    aget-object v0, v0, v5

    aput-object v0, v3, v4

    sget-object v0, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    aput-object v0, v3, v6

    const/4 v0, 0x2

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    invoke-virtual {v2, v3}, Lcom/nh/backuptool/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private static e(Ljava/lang/String;)V
    .registers 10

    const/16 v8, 0x19

    const/4 v7, 0x1

    sget-boolean v0, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_5
    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v5, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_3d} :catch_10b

    move-result v3

    if-nez v0, :cond_45

    if-nez v3, :cond_45

    :try_start_42
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_42 .. :try_end_45} :catch_109

    :cond_45
    :try_start_45
    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v6, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    sget-object v4, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v5, 0x19

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8c
    .catchall {:try_start_45 .. :try_end_8c} :catchall_112

    :try_start_8c
    invoke-static {v1, v0}, Lcom/nh/backuptool/g;->b(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_10d

    :try_start_8f
    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/OutputStream;)V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_112

    :try_start_92
    invoke-static {v1}, Lcom/nh/backuptool/g;->a(Ljava/io/InputStream;)V
    :try_end_95
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_95} :catch_10b

    :goto_95
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v2, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    sput v7, Lcom/nh/backuptool/BackupTool;->h:I

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x9

    aget-object v2, v1, v2

    invoke-static {v2}, Lcom/nh/backuptool/BackupTool;->f(Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v2

    sput-object v2, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    new-instance v2, Lcom/nh/backuptool/h;

    invoke-direct {v2}, Lcom/nh/backuptool/h;-><init>()V

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v5, 0x2e

    aget-object v5, v1, v5

    aput-object v5, v3, v4

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    aget-object v5, v1, v8

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    const/4 v4, 0x2

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const/16 v5, 0x26

    aget-object v1, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v4

    invoke-virtual {v2, v3}, Lcom/nh/backuptool/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void

    :catch_109
    move-exception v0

    :try_start_10a
    throw v0
    :try_end_10b
    .catch Ljava/io/IOException; {:try_start_10a .. :try_end_10b} :catch_10b

    :catch_10b
    move-exception v0

    goto :goto_95

    :catchall_10d
    move-exception v2

    :try_start_10e
    invoke-static {v0}, Lcom/nh/backuptool/g;->a(Ljava/io/OutputStream;)V

    throw v2
    :try_end_112
    .catchall {:try_start_10e .. :try_end_112} :catchall_112

    :catchall_112
    move-exception v0

    :try_start_113
    invoke-static {v1}, Lcom/nh/backuptool/g;->a(Ljava/io/InputStream;)V

    throw v0
    :try_end_117
    .catch Ljava/io/IOException; {:try_start_113 .. :try_end_117} :catch_10b
.end method

.method private static f(Ljava/lang/String;)Landroid/app/AlertDialog;
    .registers 8

    const/16 v2, 0x14

    const/4 v3, 0x0

    new-instance v4, Landroid/app/AlertDialog$Builder;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    new-instance v1, Landroid/widget/ProgressBar;

    sget-object v5, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    const/4 v0, 0x0

    check-cast v0, Landroid/util/AttributeSet;

    const v6, 0x1010078

    invoke-direct {v1, v5, v0, v6}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->k:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    move v4, v2

    move v5, v3

    invoke-virtual/range {v0 .. v5}, Landroid/app/AlertDialog;->setView(Landroid/view/View;IIII)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-object v0
.end method

.method static f()V
    .registers 0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->l()V

    return-void
.end method

.method static g()Landroid/content/Context;
    .registers 1

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    return-object v0
.end method

.method private static g(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v1, v2

    new-array v1, v1, [B

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 v0, 0x0

    array-length v3, v1

    invoke-virtual {v2, v1, v0, v3}, Ljava/io/BufferedInputStream;->read([BII)I

    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_24

    :goto_23
    return-object v0

    :catch_24
    move-exception v0

    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v1, 0x23

    aget-object v0, v0, v1

    goto :goto_23
.end method

.method static h()Z
    .registers 1

    sget-boolean v0, Lcom/nh/backuptool/BackupTool;->b:Z

    return v0
.end method

.method private static i()V
    .registers 7

    const/4 v2, 0x1

    const/4 v1, 0x0

    sget-boolean v5, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    const/4 v0, 0x0

    :try_start_5
    sput v0, Lcom/nh/backuptool/BackupTool;->n:I

    sget-object v0, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_c} :catch_3d

    move-result v0

    if-nez v5, :cond_12

    if-gtz v0, :cond_45

    move v0, v1

    :cond_12
    :goto_12
    new-instance v4, Ljava/io/File;

    sget-object v3, Lcom/nh/backuptool/BackupTool;->o:Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-nez v5, :cond_113

    if-nez v0, :cond_47

    :try_start_1d
    invoke-virtual {v4}, Ljava/io/File;->exists()Z
    :try_end_20
    .catch Ljava/lang/NullPointerException; {:try_start_1d .. :try_end_20} :catch_3f

    move-result v3

    if-nez v5, :cond_48

    if-nez v3, :cond_47

    :try_start_25
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0xf

    aget-object v1, v1, v2

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/NullPointerException; {:try_start_25 .. :try_end_3c} :catch_43

    :cond_3c
    :goto_3c
    return-void

    :catch_3d
    move-exception v0

    throw v0

    :catch_3f
    move-exception v0

    :try_start_40
    throw v0
    :try_end_41
    .catch Ljava/lang/NullPointerException; {:try_start_40 .. :try_end_41} :catch_41

    :catch_41
    move-exception v0

    :try_start_42
    throw v0
    :try_end_43
    .catch Ljava/lang/NullPointerException; {:try_start_42 .. :try_end_43} :catch_43

    :catch_43
    move-exception v0

    throw v0

    :cond_45
    move v0, v2

    goto :goto_12

    :cond_47
    move v3, v0

    :cond_48
    :goto_48
    if-nez v5, :cond_78

    if-nez v3, :cond_6d

    :try_start_4c
    invoke-virtual {v4}, Ljava/io/File;->canWrite()Z
    :try_end_4f
    .catch Ljava/lang/NullPointerException; {:try_start_4c .. :try_end_4f} :catch_e8

    move-result v3

    if-nez v5, :cond_78

    if-nez v3, :cond_6d

    :try_start_54
    sget-object v3, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v4, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v6, 0x30

    aget-object v4, v4, v6

    const/4 v6, 0x1

    invoke-static {v3, v4, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    sget-object v3, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v4, ""

    invoke-virtual {v3, v4}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V
    :try_end_6b
    .catch Ljava/lang/NullPointerException; {:try_start_54 .. :try_end_6b} :catch_ec

    if-eqz v5, :cond_3c

    :cond_6d
    new-instance v4, Ljava/io/File;

    sget-object v3, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    :cond_78
    if-nez v5, :cond_110

    if-eqz v3, :cond_85

    :try_start_7c
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;
    :try_end_7f
    .catch Ljava/lang/NullPointerException; {:try_start_7c .. :try_end_7f} :catch_ee

    move-result-object v3

    if-nez v5, :cond_10e

    :try_start_82
    array-length v3, v3
    :try_end_83
    .catch Ljava/lang/NullPointerException; {:try_start_82 .. :try_end_83} :catch_f0

    if-ge v3, v2, :cond_a0

    :cond_85
    :goto_85
    if-nez v0, :cond_a0

    :try_start_87
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v3, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v6, 0x12

    aget-object v3, v3, v6

    const/4 v6, 0x1

    invoke-static {v0, v3, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v3, ""

    invoke-virtual {v0, v3}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V
    :try_end_9e
    .catch Ljava/lang/NullPointerException; {:try_start_87 .. :try_end_9e} :catch_f4

    if-eqz v5, :cond_3c

    :cond_a0
    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    :goto_a4
    move v3, v1

    :cond_a5
    :goto_a5
    array-length v4, v0

    if-lt v3, v4, :cond_f6

    new-instance v3, Landroid/app/AlertDialog$Builder;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v4, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v0, 0x35

    aget-object v0, v4, v0

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    sget-object v0, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    new-array v5, v1, [Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v5, Lcom/nh/backuptool/b;

    invoke-direct {v5}, Lcom/nh/backuptool/b;-><init>()V

    invoke-virtual {v3, v0, v1, v5}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/16 v0, 0x29

    aget-object v0, v4, v0

    new-instance v1, Lcom/nh/backuptool/d;

    invoke-direct {v1}, Lcom/nh/backuptool/d;-><init>()V

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    aget-object v0, v4, v2

    new-instance v1, Lcom/nh/backuptool/e;

    invoke-direct {v1}, Lcom/nh/backuptool/e;-><init>()V

    invoke-virtual {v3, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_3c

    :catch_e8
    move-exception v0

    :try_start_e9
    throw v0
    :try_end_ea
    .catch Ljava/lang/NullPointerException; {:try_start_e9 .. :try_end_ea} :catch_ea

    :catch_ea
    move-exception v0

    :try_start_eb
    throw v0
    :try_end_ec
    .catch Ljava/lang/NullPointerException; {:try_start_eb .. :try_end_ec} :catch_ec

    :catch_ec
    move-exception v0

    throw v0

    :catch_ee
    move-exception v0

    :try_start_ef
    throw v0
    :try_end_f0
    .catch Ljava/lang/NullPointerException; {:try_start_ef .. :try_end_f0} :catch_f0

    :catch_f0
    move-exception v0

    :try_start_f1
    throw v0
    :try_end_f2
    .catch Ljava/lang/NullPointerException; {:try_start_f1 .. :try_end_f2} :catch_f2

    :catch_f2
    move-exception v0

    throw v0

    :catch_f4
    move-exception v0

    throw v0

    :cond_f6
    aget-object v4, v0, v3

    if-nez v5, :cond_a5

    :try_start_fa
    sget-object v6, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    :try_end_ff
    .catch Ljava/lang/NullPointerException; {:try_start_fa .. :try_end_ff} :catch_10a

    move-result v6

    if-nez v6, :cond_107

    :try_start_102
    sget-object v6, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_107
    add-int/lit8 v3, v3, 0x1

    goto :goto_a5

    :catch_10a
    move-exception v0

    throw v0
    :try_end_10c
    .catch Ljava/lang/NullPointerException; {:try_start_102 .. :try_end_10c} :catch_10c

    :catch_10c
    move-exception v0

    throw v0

    :cond_10e
    move-object v0, v3

    goto :goto_a4

    :cond_110
    move v0, v3

    goto/16 :goto_85

    :cond_113
    move v3, v0

    goto/16 :goto_48
.end method

.method static j()V
    .registers 0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->p()V

    return-void
.end method

.method static k()Ljava/util/List;
    .registers 1

    sget-object v0, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    return-object v0
.end method

.method private static l()V
    .registers 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x13

    aget-object v2, v1, v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/16 v2, 0x14

    aget-object v2, v1, v2

    new-instance v3, Lcom/nh/backuptool/a;

    invoke-direct {v3}, Lcom/nh/backuptool/a;-><init>()V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/16 v2, 0x17

    aget-object v1, v1, v2

    new-instance v2, Lcom/nh/backuptool/k;

    invoke-direct {v2}, Lcom/nh/backuptool/k;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static m()Landroid/app/AlertDialog;
    .registers 1

    sget-object v0, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    return-object v0
.end method

.method private static n()Z
    .registers 4

    sget-boolean v1, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    :try_start_2
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v2, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_c} :catch_13

    move-result v0

    if-nez v1, :cond_12

    if-eqz v0, :cond_15

    const/4 v0, 0x0

    :cond_12
    :goto_12
    return v0

    :catch_13
    move-exception v0

    throw v0

    :cond_15
    const/4 v0, 0x1

    goto :goto_12
.end method

.method static o()I
    .registers 1

    sget v0, Lcom/nh/backuptool/BackupTool;->h:I

    return v0
.end method

.method private static p()V
    .registers 12

    const/4 v11, 0x1

    const/4 v1, 0x0

    sget-boolean v2, Lcom/nh/backuptool/BackupToolActivity;->b:Z

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v5, Lcom/nh/backuptool/BackupTool;->f:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    sget-object v0, Lcom/nh/backuptool/BackupTool;->d:Ljava/util/List;

    sget v5, Lcom/nh/backuptool/BackupTool;->n:I

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    sget-object v3, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v4, 0xc

    aget-object v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    :try_start_4d
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget-object v4, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const/16 v4, 0x22

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    move v0, v1

    :goto_74
    array-length v5, v3

    if-lt v0, v5, :cond_c0

    new-instance v0, Ljava/io/File;

    sget-object v3, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Lcom/nh/backuptool/j;

    invoke-direct {v3}, Lcom/nh/backuptool/j;-><init>()V

    invoke-virtual {v0, v3}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_86} :catch_a2

    move-result-object v3

    :try_start_87
    array-length v0, v3

    sput v0, Lcom/nh/backuptool/BackupTool;->h:I

    if-nez v2, :cond_9f

    sget v0, Lcom/nh/backuptool/BackupTool;->h:I
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_8e} :catch_a0

    if-lez v0, :cond_129

    :try_start_90
    sget-object v0, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x1a

    aget-object v0, v0, v2

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->f(Ljava/lang/String;)Landroid/app/AlertDialog;

    move-result-object v0

    sput-object v0, Lcom/nh/backuptool/BackupTool;->e:Landroid/app/AlertDialog;

    :goto_9c
    array-length v0, v3

    if-lt v1, v0, :cond_d4

    :cond_9f
    :goto_9f
    return-void

    :catch_a0
    move-exception v0

    throw v0
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_a2} :catch_a2

    :catch_a2
    move-exception v0

    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/4 v2, 0x4

    aget-object v2, v1, v2

    invoke-static {v0, v2, v11}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/16 v0, 0x1e

    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->c(Ljava/lang/String;)V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V

    goto :goto_9f

    :cond_c0
    :try_start_c0
    aget-object v5, v3, v0

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aget-object v6, v5, v6

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-virtual {v4, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d1
    .catch Ljava/lang/Exception; {:try_start_c0 .. :try_end_d1} :catch_a2

    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    :cond_d4
    aget-object v0, v3, v1

    :try_start_d6
    new-instance v2, Lcom/nh/backuptool/h;

    invoke-direct {v2}, Lcom/nh/backuptool/h;-><init>()V

    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    sget-object v9, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v10, 0x25

    aget-object v9, v9, v10

    aput-object v9, v7, v8

    const/4 v8, 0x1

    sget-object v9, Lcom/nh/backuptool/BackupTool;->a:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v9, "/"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v7, v8

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v7, v5

    invoke-virtual {v2, v7}, Lcom/nh/backuptool/h;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_9c

    :cond_129
    sget-object v0, Lcom/nh/backuptool/BackupTool;->p:Landroid/content/Context;

    sget-object v1, Lcom/nh/backuptool/BackupTool;->q:[Ljava/lang/String;

    const/16 v2, 0x24

    aget-object v2, v1, v2

    const/4 v3, 0x1

    invoke-static {v0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/16 v0, 0x32

    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/nh/backuptool/BackupTool;->c(Ljava/lang/String;)V

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/nh/backuptool/BackupToolActivity;->a(Ljava/lang/String;)V
    :try_end_147
    .catch Ljava/lang/Exception; {:try_start_d6 .. :try_end_147} :catch_a2

    goto/16 :goto_9f
.end method

.method static q()V
    .registers 0

    invoke-static {}, Lcom/nh/backuptool/BackupTool;->i()V

    return-void
.end method

.method static r()I
    .registers 1

    sget v0, Lcom/nh/backuptool/BackupTool;->n:I

    return v0
.end method

.method static s()Lcom/nh/backuptool/BackupToolActivity;
    .registers 1

    sget-object v0, Lcom/nh/backuptool/BackupTool;->c:Lcom/nh/backuptool/BackupToolActivity;

    return-object v0
.end method
