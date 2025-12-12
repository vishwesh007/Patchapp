.class public Lcom/android/support/MTileService;
.super Landroid/service/quicksettings/TileService;
.source "MTileService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick()V
    .locals 3

    .line 13
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onClick()V

    .line 15
    invoke-virtual {p0}, Lcom/android/support/MTileService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/support/MTileService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 16
    .local v0, "launchIntent":Landroid/content/Intent;
    if-nez v0, :cond_0

    return-void

    .line 18
    :cond_0
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 20
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_1

    .line 22
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 28
    .local v1, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {p0, v1}, Lcom/android/support/MTileService;->startActivityAndCollapse(Landroid/app/PendingIntent;)V

    .line 29
    .end local v1    # "pendingIntent":Landroid/app/PendingIntent;
    goto :goto_0

    .line 31
    :cond_1
    invoke-virtual {p0, v0}, Lcom/android/support/MTileService;->startActivityAndCollapse(Landroid/content/Intent;)V

    .line 33
    :goto_0
    return-void
.end method

.method public onTileAdded()V
    .locals 0

    .line 36
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onTileAdded()V

    .line 37
    return-void
.end method
