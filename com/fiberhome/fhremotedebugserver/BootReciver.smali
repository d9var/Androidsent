.class public Lcom/fiberhome/fhremotedebugserver/BootReciver;
.super Landroid/content/BroadcastReceiver;
.source "BootReciver.java"


# instance fields
.field private ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 9
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    .line 18
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 19
    .local v0, "action":Ljava/lang/String;
    const-string v1, "BootReciver"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "BootReciver:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 20
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/BootReciver;->ctx:Landroid/content/Context;

    .line 21
    const-string v1, "android.intent.action.START_REMOTESERVER"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 22
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/BootReciver;->startDebugServer()V

    .line 26
    :cond_2c
    :goto_2c
    return-void

    .line 23
    :cond_2d
    const-string v1, "android.intent.action.STOP_REMOTESERVER"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 24
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/BootReciver;->stopDebugServer()V

    goto :goto_2c
.end method

.method startDebugServer()V
    .registers 4

    .prologue
    .line 29
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/BootReciver;->ctx:Landroid/content/Context;

    const-class v2, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 30
    const-string v1, "com.fiberhome.fhitvstbremoteserver.STBRemoteServer"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 31
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/BootReciver;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 32
    return-void
.end method

.method stopDebugServer()V
    .registers 4

    .prologue
    .line 35
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/BootReciver;->ctx:Landroid/content/Context;

    const-class v2, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 36
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/BootReciver;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    .line 37
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 38
    return-void
.end method
