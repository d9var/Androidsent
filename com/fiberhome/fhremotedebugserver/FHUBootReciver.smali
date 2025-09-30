.class public Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;
.super Landroid/content/BroadcastReceiver;
.source "FHUBootReciver.java"


# instance fields
.field ctx:Landroid/content/Context;

.field private logFileName:Ljava/lang/String;

.field setPropThread:Ljava/lang/Thread;

.field private stbLogName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .prologue
    .line 20
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 25
    const-string v0, "stbRebootLog"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->stbLogName:Ljava/lang/String;

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->stbLogName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".log"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->logFileName:Ljava/lang/String;

    .line 63
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver$1;-><init>(Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->setPropThread:Ljava/lang/Thread;

    return-void
.end method

.method private isRebootLog()V
    .registers 6

    .prologue
    .line 45
    const-string v2, "persist.sys.onekeyct"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 46
    .local v0, "flag":Ljava/lang/String;
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->ctx:Landroid/content/Context;

    const-string v3, "enable_boot_logger"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 47
    .local v1, "isEnableBootlog":Z
    const-string v2, "FHUBootReciver"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isEnableBootlog: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    if-nez v1, :cond_4a

    .line 50
    const-string v2, "FHUBootReciver"

    const-string v3, "onekeycollect.sh already start self############# start service"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->startDebugService()V

    .line 54
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->setPropThread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 56
    :cond_4a
    return-void
.end method

.method private startDebugService()V
    .registers 4

    .prologue
    .line 58
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->ctx:Landroid/content/Context;

    const-class v2, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    const-string v1, "com.fiberhome.fhitvstbremoteserver.STBRemoteServer"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 61
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    .line 33
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 34
    .local v0, "action":Ljava/lang/String;
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->ctx:Landroid/content/Context;

    .line 35
    const-string v1, "FHUBootReciver"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FHUBootReciver:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 36
    const-string v1, "1"

    const-string v2, "persist.sys.debugserver.defopen"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 37
    const-string v1, "FHUBootReciver"

    const-string v2, "get persist.sys.debugserver.defopen 1, open server"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->startDebugService()V

    .line 40
    :cond_3b
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;->isRebootLog()V

    .line 41
    return-void
.end method
