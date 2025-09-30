.class Lcom/fiberhome/fhremotedebugserver/LogCollectionService$3;
.super Ljava/lang/Object;
.source "LogCollectionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->doStopCollectLogger()V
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
    .line 108
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$3;->this$0:Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 112
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "doStopCollectLogger(), ctl.stop onekeycollect"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    const-string v2, "ctl.stop"

    const-string v3, "onekeycollect"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 115
    .local v1, "version":I
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "######### doStopCollectLogger(), SDK_INT: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    const/16 v2, 0x1a

    if-lt v1, v2, :cond_49

    .line 117
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->access$000()Ljava/lang/String;

    move-result-object v2

    const-string v3, "doStopCollectLogger(), android 8 kill shell"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    const/4 v0, 0x0

    .line 119
    .local v0, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v0, Lcom/fiberhome/tools/SocketUtils;

    .end local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v0, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 120
    .restart local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v0, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 121
    invoke-virtual {v0}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 123
    .end local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    :cond_49
    return-void
.end method
