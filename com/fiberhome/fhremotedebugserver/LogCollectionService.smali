.class public Lcom/fiberhome/fhremotedebugserver/LogCollectionService;
.super Landroid/app/Service;
.source "LogCollectionService.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private handler:Landroid/os/Handler;

.field mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 26
    const-class v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .prologue
    .line 22
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 35
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$1;-><init>(Lcom/fiberhome/fhremotedebugserver/LogCollectionService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .prologue
    .line 22
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private commandLogger(Landroid/content/Intent;)V
    .registers 7
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 145
    const-string v2, "request_type"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 146
    .local v1, "type":Ljava/lang/String;
    const-string v2, "command_type"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 147
    .local v0, "command":Ljava/lang/String;
    sget-object v2, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "commandLogger, type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " command:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    const-string v2, "request_logger_settings"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 149
    const-string v2, "start"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 150
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->doStartCollectLogger()V

    .line 157
    :cond_41
    :goto_41
    return-void

    .line 151
    :cond_42
    const-string v2, "stop"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 152
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->doStopCollectLogger()V

    goto :goto_41

    .line 153
    :cond_4e
    const-string v2, "copy"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 154
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->doLogCopyToUSB()V

    goto :goto_41
.end method

.method private doLogCopyToUSB()V
    .registers 4

    .prologue
    .line 129
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->getInstance(Landroid/content/Context;)Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    move-result-object v0

    .line 130
    .local v0, "loadview":Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->updageFloatView(I)V

    .line 131
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$4;

    invoke-direct {v2, p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$4;-><init>(Lcom/fiberhome/fhremotedebugserver/LogCollectionService;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 141
    .local v1, "thread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 142
    return-void
.end method

.method private doStartCollectLogger()V
    .registers 4

    .prologue
    .line 90
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->getInstance(Landroid/content/Context;)Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    move-result-object v0

    .line 91
    .local v0, "loadview":Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->dismissFloatView()V

    .line 92
    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->createFloatView()V

    .line 93
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->updageFloatView(I)V

    .line 94
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$2;

    invoke-direct {v2, p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$2;-><init>(Lcom/fiberhome/fhremotedebugserver/LogCollectionService;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 104
    .local v1, "thread":Ljava/lang/Thread;
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 105
    return-void
.end method

.method private doStopCollectLogger()V
    .registers 3

    .prologue
    .line 108
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$3;

    invoke-direct {v1, p0}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$3;-><init>(Lcom/fiberhome/fhremotedebugserver/LogCollectionService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 125
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 126
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 85
    iput-object p0, p0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->mContext:Landroid/content/Context;

    .line 86
    const/4 v0, 0x0

    return-object v0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 6
    .param p1, "intent"  # Landroid/content/Intent;
    .param p2, "flags"  # I
    .param p3, "startId"  # I

    .prologue
    .line 75
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->TAG:Ljava/lang/String;

    const-string v1, "onStartCommand invoke"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 76
    if-eqz p1, :cond_13

    .line 77
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->TAG:Ljava/lang/String;

    const-string v1, "onStartCommand invoke"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    invoke-direct {p0, p1}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->commandLogger(Landroid/content/Intent;)V

    .line 80
    :cond_13
    const/4 v0, 0x3

    invoke-super {p0, p1, v0, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result v0

    return v0
.end method
