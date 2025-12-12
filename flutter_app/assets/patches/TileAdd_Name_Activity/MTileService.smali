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

    .line 16
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/grx/tile/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 17
    .local v0, "launchIntent":Landroid/content/Intent;
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 19
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    .line 21
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 27
    .local v1, "pendingIntent":Landroid/app/PendingIntent;
    invoke-virtual {p0, v1}, Lcom/android/support/MTileService;->startActivityAndCollapse(Landroid/app/PendingIntent;)V

    .line 28
    .end local v1    # "pendingIntent":Landroid/app/PendingIntent;
    goto :goto_0

    .line 30
    :cond_0
    invoke-virtual {p0, v0}, Lcom/android/support/MTileService;->startActivityAndCollapse(Landroid/content/Intent;)V

    .line 32
    :goto_0
    return-void
.end method

.method public onTileAdded()V
    .locals 0

    .line 35
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onTileAdded()V

    .line 36
    return-void
.end method
