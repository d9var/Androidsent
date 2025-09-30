.class public Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;
.super Landroid/app/Activity;
.source "OneKeyLogCollectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static managerImpl:Landroid/provider/fhagent/media/LocalMediaManagerImpl;


# instance fields
.field private SecureSwitch:Ljava/lang/String;

.field private adbIcon:Landroid/widget/ImageView;

.field private adbSwitch:Landroid/widget/LinearLayout;

.field private bootlogIcon:Landroid/widget/ImageView;

.field private bootlogSwitch:Landroid/widget/LinearLayout;

.field private debugIcon:Landroid/widget/ImageView;

.field private debugSwitch:Landroid/widget/LinearLayout;

.field private enableBootlogger:Z

.field private enbleLogger:Z

.field private islogCheck:Z

.field private ispkgCheck:Z

.field private logIcon:Landroid/widget/ImageView;

.field private logSwitch:Landroid/widget/LinearLayout;

.field private mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

.field mHandler:Landroid/os/Handler;

.field mReceiver:Landroid/content/BroadcastReceiver;

.field mReceiversh:Landroid/content/BroadcastReceiver;

.field private secureCRTIcon:Landroid/widget/ImageView;

.field private secureCRTSwitch:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 51
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 57
    iput-boolean v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    .line 58
    iput-boolean v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    .line 70
    const-string v0, "0"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    .line 77
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    .line 105
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiversh:Landroid/content/BroadcastReceiver;

    .line 125
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 404
    iput-boolean v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->islogCheck:Z

    .line 405
    iput-boolean v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->ispkgCheck:Z

    return-void
.end method

.method static synthetic access$000(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logIcon:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V
    .registers 3
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;
    .param p1, "x1"  # Z
    .param p2, "x2"  # Landroid/widget/ImageView;

    .prologue
    .line 51
    invoke-direct {p0, p1, p2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$200(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    .prologue
    .line 51
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogIcon:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$300(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    .prologue
    .line 51
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->islogCheck:Z

    return v0
.end method

.method static synthetic access$302(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;
    .param p1, "x1"  # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->islogCheck:Z

    return p1
.end method

.method static synthetic access$400(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    .prologue
    .line 51
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->ispkgCheck:Z

    return v0
.end method

.method static synthetic access$402(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;
    .param p1, "x1"  # Z

    .prologue
    .line 51
    iput-boolean p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->ispkgCheck:Z

    return p1
.end method

.method public static getUSBPath(Landroid/content/Context;)Ljava/lang/String;
    .registers 8
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 382
    const/4 v3, 0x0

    .line 383
    .local v3, "usb":Ljava/lang/String;
    new-instance v4, Landroid/provider/fhagent/media/LocalMediaManagerImpl;

    invoke-direct {v4}, Landroid/provider/fhagent/media/LocalMediaManagerImpl;-><init>()V

    sput-object v4, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->managerImpl:Landroid/provider/fhagent/media/LocalMediaManagerImpl;

    .line 384
    sget-object v4, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->managerImpl:Landroid/provider/fhagent/media/LocalMediaManagerImpl;

    invoke-virtual {v4, p0}, Landroid/provider/fhagent/media/LocalMediaManagerImpl;->getStorageList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 385
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 387
    .local v2, "path":Ljava/lang/String;
    const-string v4, "/storage/emulated/0"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_12

    const-string v4, "/mnt/sdcard"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 391
    move-object v3, v2

    .line 392
    const-string v4, "OneKeyLogCollectionActivity"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getUSBPath = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    .end local v2  # "path":Ljava/lang/String;
    :cond_47
    return-object v3
.end method

.method private isMntEnable()Z
    .registers 7

    .prologue
    .line 362
    const/4 v1, 0x0

    .line 363
    .local v1, "ret":Z
    const-string v4, "storage"

    invoke-virtual {p0, v4}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageManager;

    .line 364
    .local v3, "storageManager":Landroid/os/storage/StorageManager;
    if-nez v3, :cond_14

    .line 365
    const-string v4, "OneKeyLogCollectionActivity"

    const-string v5, "Invalid reference to StorageManager received."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v1

    .line 378
    .end local v1  # "ret":Z
    .local v2, "ret":I
    :goto_13
    return v2

    .line 370
    .end local v2  # "ret":I
    .restart local v1  # "ret":Z
    :cond_14
    :try_start_14
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getUSBPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_32

    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getUSBPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/storage/StorageManager;->getVolumeState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "mounted"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    .line 372
    const-string v4, "OneKeyLogCollectionActivity"

    const-string v5, "MEDIA_MOUNTED."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_31} :catch_34

    .line 373
    const/4 v1, 0x1

    :cond_32
    :goto_32
    move v2, v1

    .line 378
    .restart local v2  # "ret":I
    goto :goto_13

    .line 375
    .end local v2  # "ret":I
    :catch_34
    move-exception v0

    .line 376
    .local v0, "e":Ljava/lang/Exception;
    const-string v4, "OneKeyLogCollectionActivity"

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_32
.end method

.method private showCollectInfoDialog(I)V
    .registers 12
    .param p1, "id"  # I

    .prologue
    const v9, 0x7f020007

    const/4 v8, 0x1

    .line 407
    const-string v5, "OneKeyLogCollectionActivity"

    const-string v6, " showCollectInfoDialog() "

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 408
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 409
    .local v0, "dialog":Landroid/app/AlertDialog;
    const v5, 0x7f030003

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->setContentView(I)V

    .line 410
    const v5, 0x7f080012

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 411
    .local v2, "logll":Landroid/widget/LinearLayout;
    const v5, 0x7f080015

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 412
    .local v4, "pkgll":Landroid/widget/LinearLayout;
    const v5, 0x7f080014

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 413
    .local v1, "logIcon":Landroid/widget/ImageView;
    const v5, 0x7f080017

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 414
    .local v3, "pkgIcon":Landroid/widget/ImageView;
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 416
    const-string v5, "1"

    const-string v6, "persist.sys.collect.info"

    const-string v7, ""

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_64

    const-string v5, "3"

    const-string v6, "persist.sys.collect.info"

    const-string v7, ""

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_69

    .line 418
    :cond_64
    iput-boolean v8, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->islogCheck:Z

    .line 419
    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 421
    :cond_69
    const-string v5, "2"

    const-string v6, "persist.sys.collect.info"

    const-string v7, ""

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_89

    const-string v5, "3"

    const-string v6, "persist.sys.collect.info"

    const-string v7, ""

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8e

    .line 423
    :cond_89
    iput-boolean v8, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->ispkgCheck:Z

    .line 424
    invoke-virtual {v3, v9}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 426
    :cond_8e
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$4;

    invoke-direct {v5, p0, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$4;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 440
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;

    invoke-direct {v5, p0, v3}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;

    invoke-direct {v5, p0, p1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;-><init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;I)V

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 482
    return-void
.end method

.method private updateView(ZLandroid/widget/ImageView;)V
    .registers 5
    .param p1, "exist"  # Z
    .param p2, "icon"  # Landroid/widget/ImageView;

    .prologue
    .line 335
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "updateView------------"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    if-eqz p1, :cond_10

    .line 337
    const v0, 0x7f02000f

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 341
    :goto_f
    return-void

    .line 339
    :cond_10
    const v0, 0x7f020008

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_f
.end method


# virtual methods
.method public isServiceWork(Ljava/lang/String;)Z
    .registers 10
    .param p1, "serviceName"  # Ljava/lang/String;

    .prologue
    .line 344
    const/4 v1, 0x0

    .line 345
    .local v1, "isWork":Z
    const-string v5, "activity"

    invoke-virtual {p0, v5}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 346
    .local v3, "myAM":Landroid/app/ActivityManager;
    const/16 v5, 0x28

    invoke-virtual {v3, v5}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v4

    .line 347
    .local v4, "myList":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningServiceInfo;>;"
    if-eqz v4, :cond_17

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-gtz v5, :cond_19

    .line 348
    :cond_17
    const/4 v5, 0x0

    .line 358
    :goto_18
    return v5

    .line 350
    :cond_19
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1a
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_37

    .line 351
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ActivityManager$RunningServiceInfo;

    iget-object v5, v5, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v2

    .line 352
    .local v2, "mName":Ljava/lang/String;
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 353
    const/4 v1, 0x1

    .line 357
    .end local v2  # "mName":Ljava/lang/String;
    :cond_37
    const-string v5, "OneKeyLogCollectionActivity"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "****** isServiceWork: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v5, v1

    .line 358
    goto :goto_18

    .line 350
    .restart local v2  # "mName":Ljava/lang/String;
    :cond_51
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a
.end method

.method public onClick(Landroid/view/View;)V
    .registers 10

    .prologue
    const v7, 0x7f080004

    const v6, 0x7f06000f

    const/4 v5, -0x1

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 216
    const-string v0, "enable_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    .line 217
    const-string v0, "OneKeyLogCollectionActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onclick log , enbleLogger:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const-string v0, "enable_boot_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    .line 219
    const-string v0, "OneKeyLogCollectionActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onclick bootlog , enableBootlogger:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const-string v0, "persist.sys.console.enable"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    .line 221
    const-string v0, "OneKeyLogCollectionActivity"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SecureSwitch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 223
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_28c

    .line 332
    :cond_8c
    :goto_8c
    :pswitch_8c  #0x7f080001, 0x7f080003, 0x7f080005, 0x7f080007
    return-void

    .line 225
    :pswitch_8d  #0x7f080002
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

    invoke-virtual {v0}, Landroid/provider/fhagent/AdbManagerImpl;->getAdbState()Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 226
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

    invoke-virtual {v0, v3}, Landroid/provider/fhagent/AdbManagerImpl;->enableAdb(Z)V

    .line 227
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    goto :goto_8c

    .line 229
    :cond_a0
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

    invoke-virtual {v0, v4}, Landroid/provider/fhagent/AdbManagerImpl;->enableAdb(Z)V

    .line 230
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v4, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    goto :goto_8c

    .line 234
    :pswitch_ab  #0x7f080000
    const-string v0, "com.fiberhome.fhremotedebugserver.STBRemoteServer"

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->isServiceWork(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ea

    .line 235
    const-string v0, ""

    const-string v1, "persist.sys.debugserver.defopen"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d3

    .line 236
    const-string v0, "persist.sys.debugserver.defopen"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "close debugserver, and setprop persist.sys.debugserver.defopen 0"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 239
    :cond_d3
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "send STOP_SERVICE_ACTION......"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.STOP_REMOTESERVER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 241
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    goto :goto_8c

    .line 243
    :cond_ea
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "send START_SERVICE_ACTION......"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.START_REMOTESERVER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 245
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v4, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    .line 246
    const-string v0, ""

    const-string v1, "persist.sys.debugserver.defopen"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8c

    .line 247
    const-string v0, "persist.sys.debugserver.defopen"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "open debugserver, and setprop persist.sys.debugserver.defopen 1"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_8c

    .line 253
    :pswitch_122  #0x7f080004
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    if-eqz v0, :cond_155

    .line 254
    const-string v0, "enable_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 255
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    .line 256
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->getInstance(Landroid/content/Context;)Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    move-result-object v0

    .line 257
    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->dismissFloatView()V

    .line 259
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 260
    const-string v1, "request_type"

    const-string v2, "request_logger_settings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 261
    const-string v1, "command_type"

    const-string v2, "stop"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 262
    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_8c

    .line 264
    :cond_155
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->isMntEnable()Z

    move-result v0

    if-nez v0, :cond_164

    .line 265
    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_8c

    .line 268
    :cond_164
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    if-eqz v0, :cond_174

    .line 269
    const v0, 0x7f06001a

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_8c

    .line 272
    :cond_174
    const-string v0, ""

    const-string v1, "persist.sys.collect.info"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_191

    .line 273
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    invoke-static {v0, v4, v7, v5}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 274
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_8c

    .line 276
    :cond_191
    invoke-direct {p0, v7}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->showCollectInfoDialog(I)V

    goto/16 :goto_8c

    .line 281
    :pswitch_196  #0x7f080006
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    if-eqz v0, :cond_20b

    .line 282
    const-string v0, "enable_boot_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 283
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    .line 285
    const-string v0, "persist.sys.onekeyct"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    const-string v0, "ctl.stop"

    const-string v1, "onekeycollect"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 288
    const-string v1, "OneKeyLogCollectionActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "######### close boot log, SDK_INT: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 289
    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1ea

    .line 290
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "close boot log, android 8 kill shell"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    new-instance v0, Lcom/fiberhome/tools/SocketUtils;

    const-string v1, "upgradeserver"

    invoke-direct {v0, v1}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 293
    const-string v1, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v0, v1}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 294
    invoke-virtual {v0}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 296
    :cond_1ea
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 297
    const-string v1, "request_type"

    const-string v2, "request_logger_settings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 298
    const-string v1, "command_type"

    const-string v2, "copy"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 299
    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 300
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "stop boot trace log...."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_8c

    .line 302
    :cond_20b
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->isMntEnable()Z

    move-result v0

    if-nez v0, :cond_21a

    .line 303
    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_8c

    .line 306
    :cond_21a
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    if-eqz v0, :cond_22a

    .line 307
    const v0, 0x7f060019

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_8c

    .line 310
    :cond_22a
    const-string v0, ""

    const-string v1, "persist.sys.collect.info"

    const-string v2, ""

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24a

    .line 311
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    const v1, 0x7f080006

    invoke-static {v0, v4, v1, v5}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 312
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_8c

    .line 314
    :cond_24a
    const v0, 0x7f080006

    invoke-direct {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->showCollectInfoDialog(I)V

    goto/16 :goto_8c

    .line 319
    :pswitch_252  #0x7f080008
    const-string v0, "1"

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_274

    .line 320
    const v0, 0x7f06000e

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 321
    const-string v0, "persist.sys.console.enable"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    goto/16 :goto_8c

    .line 324
    :cond_274
    const v0, 0x7f06000d

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 325
    const-string v0, "persist.sys.console.enable"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v4, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    goto/16 :goto_8c

    .line 223
    :pswitch_data_28c
    .packed-switch 0x7f080000
        :pswitch_ab  #7f080000
        :pswitch_8c  #7f080001
        :pswitch_8d  #7f080002
        :pswitch_8c  #7f080003
        :pswitch_122  #7f080004
        :pswitch_8c  #7f080005
        :pswitch_196  #7f080006
        :pswitch_8c  #7f080007
        :pswitch_252  #7f080008
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10
    .param p1, "savedInstanceState"  # Landroid/os/Bundle;

    .prologue
    const v4, 0x7f080002

    const v7, 0x7f02000f

    const v6, 0x7f020008

    const/4 v5, 0x0

    .line 137
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 138
    const/high16 v2, 0x7f030000

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->setContentView(I)V

    .line 139
    invoke-virtual {p0, v4}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 140
    .local v0, "adbLayout":Landroid/widget/LinearLayout;
    const-string v2, "ro.config.adb.switch"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 141
    .local v1, "adbShow":Ljava/lang/String;
    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_157

    .line 142
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 146
    :goto_2b
    const/high16 v2, 0x7f080000

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugSwitch:Landroid/widget/LinearLayout;

    .line 147
    invoke-virtual {p0, v4}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbSwitch:Landroid/widget/LinearLayout;

    .line 148
    const v2, 0x7f080004

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logSwitch:Landroid/widget/LinearLayout;

    .line 149
    const v2, 0x7f080006

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogSwitch:Landroid/widget/LinearLayout;

    .line 150
    const v2, 0x7f080008

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTSwitch:Landroid/widget/LinearLayout;

    .line 151
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugSwitch:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbSwitch:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logSwitch:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogSwitch:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTSwitch:Landroid/widget/LinearLayout;

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    const v2, 0x7f080001

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugIcon:Landroid/widget/ImageView;

    .line 158
    const v2, 0x7f080003

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbIcon:Landroid/widget/ImageView;

    .line 159
    const v2, 0x7f080005

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logIcon:Landroid/widget/ImageView;

    .line 160
    const v2, 0x7f080007

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogIcon:Landroid/widget/ImageView;

    .line 161
    const v2, 0x7f080009

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTIcon:Landroid/widget/ImageView;

    .line 163
    new-instance v2, Landroid/provider/fhagent/AdbManagerImpl;

    invoke-direct {v2, p0}, Landroid/provider/fhagent/AdbManagerImpl;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

    .line 164
    const-string v2, "enable_logger"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    .line 165
    const-string v2, "OneKeyLogCollectionActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enbleLogger: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enbleLogger:Z

    if-eqz v2, :cond_15e

    .line 167
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 172
    :goto_ec
    const-string v2, "enable_boot_logger"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iput-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    .line 173
    const-string v2, "OneKeyLogCollectionActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enableBootlogger: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 174
    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->enableBootlogger:Z

    if-eqz v2, :cond_164

    .line 175
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 180
    :goto_123
    const-string v2, "persist.sys.console.enable"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    .line 181
    const-string v2, "OneKeyLogCollectionActivity"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SecureSwitch: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 182
    const-string v2, "1"

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->SecureSwitch:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16a

    .line 183
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 187
    :goto_156
    return-void

    .line 144
    :cond_157
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_2b

    .line 169
    :cond_15e
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->logIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_ec

    .line 177
    :cond_164
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->bootlogIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_123

    .line 185
    :cond_16a
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->secureCRTIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_156
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5
    .param p1, "keyCode"  # I
    .param p2, "event"  # Landroid/view/KeyEvent;

    .prologue
    .line 206
    const/4 v0, 0x4

    if-ne p1, v0, :cond_f

    .line 207
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "back clicked........"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->finish()V

    .line 209
    const/4 v0, 0x1

    .line 211
    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method protected onPause()V
    .registers 2

    .prologue
    .line 400
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 401
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 402
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiversh:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 403
    return-void
.end method

.method protected onResume()V
    .registers 7

    .prologue
    .line 191
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 192
    new-instance v0, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-direct {v0, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 193
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v3, "file"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 194
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 195
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 196
    .local v1, "filtersh":Landroid/content/IntentFilter;
    const-string v3, "ONEKEYCOLLECT_BROADCAST"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 197
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mReceiversh:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 198
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mAdbManager:Landroid/provider/fhagent/AdbManagerImpl;

    invoke-virtual {v3}, Landroid/provider/fhagent/AdbManagerImpl;->getAdbState()Z

    move-result v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->adbIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v4}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    .line 199
    const-string v3, "com.fiberhome.fhremotedebugserver.STBRemoteServer"

    invoke-virtual {p0, v3}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->isServiceWork(Ljava/lang/String;)Z

    move-result v2

    .line 200
    .local v2, "isWork":Z
    const-string v3, "OneKeyLogCollectionActivity"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isServiceWork "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->debugIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v3}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->updateView(ZLandroid/widget/ImageView;)V

    .line 202
    return-void
.end method
