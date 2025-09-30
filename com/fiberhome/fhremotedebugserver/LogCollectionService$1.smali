.class Lcom/fiberhome/fhremotedebugserver/LogCollectionService$1;
.super Landroid/os/Handler;
.source "LogCollectionService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/LogCollectionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/LogCollectionService;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/LogCollectionService;)V
    .registers 2

    .prologue
    .line 35
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"  # Landroid/os/Message;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "HandlerLeak"
        }
    .end annotation

    .prologue
    .line 39
    const/4 v1, 0x0

    .line 40
    .local v1, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    iget v2, p1, Landroid/os/Message;->what:I

    packed-switch v2, :pswitch_data_5c

    .line 70
    :goto_6
    return-void

    .line 42
    :pswitch_7  #0x1
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "start log collect"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    new-instance v1, Lcom/fiberhome/tools/SocketUtils;

    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v1, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 45
    .restart local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "system /system/bin/opt/etc/onekeycollect.sh start"

    invoke-virtual {v1, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 46
    invoke-virtual {v1}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    goto :goto_6

    .line 49
    :pswitch_20  #0x2
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "stop log collect"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    new-instance v1, Lcom/fiberhome/tools/SocketUtils;

    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v1, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 53
    .restart local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "system /system/bin/opt/etc/onekeycollect.sh "

    invoke-virtual {v1, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 54
    invoke-virtual {v1}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    goto :goto_6

    .line 57
    :pswitch_39  #0x3
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "copy boot log to USB "

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    const-wide/16 v2, 0x7d0

    :try_start_44
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_47
    .catch Ljava/lang/InterruptedException; {:try_start_44 .. :try_end_47} :catch_57

    .line 65
    :goto_47
    new-instance v1, Lcom/fiberhome/tools/SocketUtils;

    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v1, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 66
    .restart local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "system /system/bin/opt/etc/onekeycollect.sh stop"

    invoke-virtual {v1, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v1}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    goto :goto_6

    .line 60
    :catch_57
    move-exception v0

    .line 61
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_47

    .line 40
    :pswitch_data_5c
    .packed-switch 0x1
        :pswitch_7  #00000001
        :pswitch_20  #00000002
        :pswitch_39  #00000003
    .end packed-switch
.end method
