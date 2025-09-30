.class public Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;
.super Ljava/lang/Object;
.source "LogDumperTools.java"


# instance fields
.field private mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

.field private mSocket:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Ljava/net/Socket;)V
    .registers 4
    .param p1, "socket"  # Ljava/net/Socket;

    .prologue
    const/4 v0, 0x0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    .line 12
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mSocket:Ljava/net/Socket;

    .line 18
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mSocket:Ljava/net/Socket;

    .line 19
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mSocket:Ljava/net/Socket;

    invoke-direct {v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;-><init>(Ljava/net/Socket;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    .line 20
    return-void
.end method


# virtual methods
.method public startLogPrint()V
    .registers 4

    .prologue
    .line 26
    const-string v0, "LogDumperTools"

    const-string v1, "startLogPrint() ......"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 27
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->start()V

    .line 28
    return-void
.end method

.method public stopLogPrint()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 34
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    if-eqz v2, :cond_3b

    .line 35
    const-string v2, "LogDumperTools"

    const-string v3, "stopLogPrint().........."

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 37
    const/4 v1, 0x0

    .line 38
    .local v1, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v1, Lcom/fiberhome/tools/SocketUtils;

    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v1, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 39
    .restart local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v0, "busybox killall -9 logcat"

    .line 40
    .local v0, "msg":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "system "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v1}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 42
    sput v5, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 43
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    invoke-virtual {v2}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->stopLogs()V

    .line 44
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->mLogDumper:Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;

    .line 46
    .end local v0  # "msg":Ljava/lang/String;
    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    :cond_3b
    return-void
.end method
