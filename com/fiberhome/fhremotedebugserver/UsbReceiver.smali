.class public Lcom/fiberhome/fhremotedebugserver/UsbReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UsbReceiver.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field setPropThread:Ljava/lang/Thread;

.field startCopyThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 15
    const-class v0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 105
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/UsbReceiver$1;-><init>(Lcom/fiberhome/fhremotedebugserver/UsbReceiver;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->setPropThread:Ljava/lang/Thread;

    .line 117
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/UsbReceiver$2;-><init>(Lcom/fiberhome/fhremotedebugserver/UsbReceiver;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->startCopyThread:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 15
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    const/16 v11, 0x1a

    const/4 v10, 0x0

    .line 19
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onReceive:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v10, [Ljava/lang/Object;

    invoke-static {v7, v8, v9}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 21
    const-string v7, "enable_boot_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 22
    .local v2, "isEnableBootlog":Z
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isEnableBootlog: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    const-string v7, "enable_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 24
    .local v3, "isEnablelog":Z
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "isEnablelog: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-static {p1}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->getInstance(Landroid/content/Context;)Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    move-result-object v4

    .line 27
    .local v4, "loadview":Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.intent.action.MEDIA_MOUNTED"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_cd

    .line 29
    const-string v7, "persist.sys.onekeyct"

    invoke-static {v7}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 30
    .local v1, "flag":Ljava/lang/String;
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "flag:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-array v9, v10, [Ljava/lang/Object;

    invoke-static {v7, v8, v9}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 31
    const-string v7, "1"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c1

    .line 32
    if-eqz v2, :cond_c1

    .line 33
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    const-string v8, "onekeycollect.sh start self, no need to start in app ........."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 35
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->dismissFloatView()V

    .line 36
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->createFloatView()V

    .line 37
    const/4 v7, 0x2

    invoke-virtual {v4, v7}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->updageFloatView(I)V

    .line 39
    iget-object v7, p0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->setPropThread:Ljava/lang/Thread;

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    .line 43
    :cond_c1
    if-eqz v3, :cond_cc

    .line 44
    const-string v7, "enable_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 103
    .end local v1  # "flag":Ljava/lang/String;
    :cond_cc
    :goto_cc
    return-void

    .line 46
    :cond_cd
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_122

    .line 47
    const-string v7, "ctl.stop"

    const-string v8, "onekeycollect"

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 49
    .local v6, "version":I
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "######### ACTION_MEDIA_UNMOUNTED, SDK_INT: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    if-lt v6, v11, :cond_113

    .line 51
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    const-string v8, "ACTION_MEDIA_UNMOUNTED, android 8 kill shell"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    const/4 v5, 0x0

    .line 53
    .local v5, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v5, Lcom/fiberhome/tools/SocketUtils;

    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "upgradeserver"

    invoke-direct {v5, v7}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 54
    .restart local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v5, v7}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 55
    invoke-virtual {v5}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 58
    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    :cond_113
    if-eqz v3, :cond_11e

    .line 59
    const-string v7, "enable_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 61
    :cond_11e
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->dismissFloatView()V

    goto :goto_cc

    .line 63
    .end local v6  # "version":I
    :cond_122
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    const-string v8, "ONEKEYCOLLECT_BROADCAST"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_cc

    .line 64
    const-string v7, "actionName"

    invoke-virtual {p2, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    .local v0, "action":Ljava/lang/String;
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "receive broadcast from .sh , actionname: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    const-string v7, "realTimeOver"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_19e

    .line 68
    if-eqz v3, :cond_199

    .line 69
    const-string v7, "enable_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 70
    const-string v7, "ctl.stop"

    const-string v8, "onekeycollect"

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .restart local v6  # "version":I
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "######### debug log enable and realTimeOver, SDK_INT: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    if-lt v6, v11, :cond_199

    .line 74
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    const-string v8, "debug log enable and realTimeOver, android 8 kill shell"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    const/4 v5, 0x0

    .line 76
    .restart local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v5, Lcom/fiberhome/tools/SocketUtils;

    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "upgradeserver"

    invoke-direct {v5, v7}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 77
    .restart local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v5, v7}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 78
    invoke-virtual {v5}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 81
    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    .end local v6  # "version":I
    :cond_199
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->dismissFloatView()V

    goto/16 :goto_cc

    .line 82
    :cond_19e
    const-string v7, "startupOver"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1f2

    .line 84
    if-eqz v2, :cond_cc

    .line 85
    const-string v7, "enable_boot_logger"

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 86
    const-string v7, "ctl.stop"

    const-string v8, "onekeycollect"

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 88
    .restart local v6  # "version":I
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "######### bootlog enable and startupOver, SDK_INT: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    if-lt v6, v11, :cond_1eb

    .line 90
    sget-object v7, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->TAG:Ljava/lang/String;

    const-string v8, "bootlog enable and startupOver, android 8 kill shell"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    const/4 v5, 0x0

    .line 92
    .restart local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v5, Lcom/fiberhome/tools/SocketUtils;

    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "upgradeserver"

    invoke-direct {v5, v7}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 93
    .restart local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v7, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v5, v7}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 94
    invoke-virtual {v5}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 96
    .end local v5  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    :cond_1eb
    iget-object v7, p0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver;->startCopyThread:Ljava/lang/Thread;

    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    goto/16 :goto_cc

    .line 98
    .end local v6  # "version":I
    :cond_1f2
    const-string v7, "copyOver"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_cc

    .line 100
    const/4 v7, 0x4

    invoke-virtual {v4, v7}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->updageFloatView(I)V

    goto/16 :goto_cc
.end method
