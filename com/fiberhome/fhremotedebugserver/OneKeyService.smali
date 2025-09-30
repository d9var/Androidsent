.class public Lcom/fiberhome/fhremotedebugserver/OneKeyService;
.super Landroid/app/Service;
.source "OneKeyService.java"


# instance fields
.field captureRunnable:Ljava/lang/Runnable;

.field configinfosRunnable:Ljava/lang/Runnable;

.field private context:Landroid/content/Context;

.field private eventTypeMSG:Ljava/lang/String;

.field private handler:Landroid/os/Handler;

.field systemlogRunnable:Ljava/lang/Runnable;

.field systemstatusRunnable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 31
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 34
    const-string v0, ""

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->eventTypeMSG:Ljava/lang/String;

    .line 45
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->handler:Landroid/os/Handler;

    .line 65
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$2;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->captureRunnable:Ljava/lang/Runnable;

    .line 80
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$3;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$3;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->systemlogRunnable:Ljava/lang/Runnable;

    .line 98
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$4;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$4;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->systemstatusRunnable:Ljava/lang/Runnable;

    .line 150
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$5;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$5;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->configinfosRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)Landroid/content/Context;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$100(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V
    .registers 1
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->doStartCollect()V

    return-void
.end method

.method static synthetic access$200(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V
    .registers 1
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->doSaveBootInfo()V

    return-void
.end method

.method private doSaveBootInfo()V
    .registers 4

    .prologue
    .line 220
    const-string v0, "OneKeyService"

    const-string v1, "Doing: set save boot info flag!........... "

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 221
    const-string v0, "touch /params/bootinfo_enable"

    invoke-direct {p0, v0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->executeCMD(Ljava/lang/String;)V

    .line 222
    return-void
.end method

.method private doStartCollect()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    .line 198
    const-string v4, "OneKeyService"

    const-string v5, "Doing: network capture........... "

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 200
    .local v0, "captureMsg":Landroid/os/Message;
    const/4 v4, 0x1

    iput v4, v0, Landroid/os/Message;->what:I

    .line 201
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 203
    const-string v4, "OneKeyService"

    const-string v5, "Doing: system log........... "

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 204
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    .line 205
    .local v2, "syslogMsg":Landroid/os/Message;
    const/4 v4, 0x2

    iput v4, v2, Landroid/os/Message;->what:I

    .line 206
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 208
    const-string v4, "OneKeyService"

    const-string v5, "Doing: system status........... "

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    new-instance v3, Landroid/os/Message;

    invoke-direct {v3}, Landroid/os/Message;-><init>()V

    .line 210
    .local v3, "sysstatusMsg":Landroid/os/Message;
    const/4 v4, 0x3

    iput v4, v3, Landroid/os/Message;->what:I

    .line 211
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 213
    const-string v4, "OneKeyService"

    const-string v5, "Doing: config info........... "

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 214
    new-instance v1, Landroid/os/Message;

    invoke-direct {v1}, Landroid/os/Message;-><init>()V

    .line 215
    .local v1, "configinfoMsg":Landroid/os/Message;
    const/4 v4, 0x4

    iput v4, v1, Landroid/os/Message;->what:I

    .line 216
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->handler:Landroid/os/Handler;

    invoke-virtual {v4, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 217
    return-void
.end method

.method private executeCMD(Ljava/lang/String;)V
    .registers 5
    .param p1, "cmd"  # Ljava/lang/String;

    .prologue
    .line 225
    const/4 v0, 0x0

    .line 226
    .local v0, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v0, Lcom/fiberhome/tools/SocketUtils;

    .end local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    invoke-direct {v0}, Lcom/fiberhome/tools/SocketUtils;-><init>()V

    .line 227
    .restart local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "system "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 229
    return-void
.end method

.method private showChooseDialog()V
    .registers 8

    .prologue
    .line 232
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f030001

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 236
    .local v3, "view":Landroid/view/View;
    const v4, 0x7f08000e

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 237
    .local v2, "sureBtn":Landroid/widget/Button;
    const v4, 0x7f08000f

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 238
    .local v0, "cancelBtn":Landroid/widget/Button;
    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    .line 239
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 240
    .local v1, "mChooseDialog":Landroid/app/Dialog;
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$6;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$6;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$7;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$7;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 256
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x7d3

    invoke-virtual {v4, v5}, Landroid/view/Window;->setType(I)V

    .line 257
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 259
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$8;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$8;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 281
    return-void
.end method

.method private showSaveBootInforDialog()V
    .registers 8

    .prologue
    .line 284
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f030002

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 288
    .local v3, "view":Landroid/view/View;
    const v4, 0x7f080010

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 289
    .local v2, "sureBtn":Landroid/widget/Button;
    const v4, 0x7f080011

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 290
    .local v0, "cancelBtn":Landroid/widget/Button;
    invoke-virtual {v0}, Landroid/widget/Button;->requestFocus()Z

    .line 291
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 292
    .local v1, "mChooseDialog":Landroid/app/Dialog;
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$10;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$10;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 308
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    const/16 v5, 0x7d3

    invoke-virtual {v4, v5}, Landroid/view/Window;->setType(I)V

    .line 309
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 311
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;

    invoke-direct {v4, p0, v1}, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;-><init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 333
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "intent"  # Landroid/content/Intent;

    .prologue
    .line 159
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 1

    .prologue
    .line 164
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 165
    iput-object p0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->context:Landroid/content/Context;

    .line 166
    return-void
.end method

.method public onDestroy()V
    .registers 1

    .prologue
    .line 170
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 171
    return-void
.end method

.method public onStart(Landroid/content/Intent;I)V
    .registers 6
    .param p1, "intent"  # Landroid/content/Intent;
    .param p2, "startId"  # I

    .prologue
    const/4 v2, 0x0

    .line 176
    if-nez p1, :cond_4

    .line 193
    :goto_3
    return-void

    .line 179
    :cond_4
    const-string v0, "EVENTTYPE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 180
    const-string v0, "EVENTTYPE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->eventTypeMSG:Ljava/lang/String;

    .line 183
    :cond_14
    const-string v0, "OneKeyCollection"

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->eventTypeMSG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 184
    const-string v0, "OneKeyService"

    const-string v1, "Start One key information collection! ........... "

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->showChooseDialog()V

    goto :goto_3

    .line 187
    :cond_2b
    const-string v0, "OneKeyCollectionForBoot"

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->eventTypeMSG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 188
    const-string v0, "OneKeyService"

    const-string v1, "Start One key information collection for reboot! ........... "

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 189
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->showSaveBootInforDialog()V

    goto :goto_3

    .line 192
    :cond_42
    const-string v0, "OneKeyService"

    const-string v1, "Warning: One key information collection!!!........... "

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3
.end method
