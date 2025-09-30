.class Lcom/fiberhome/fhremotedebugserver/LogCollectionService$2;
.super Ljava/lang/Object;
.source "LogCollectionService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/LogCollectionService;->doStartCollectLogger()V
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
    .line 94
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/LogCollectionService$2;->this$0:Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 98
    const/4 v0, 0x0

    .line 99
    .local v0, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v0, Lcom/fiberhome/tools/SocketUtils;

    .end local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v1, "upgradeserver"

    invoke-direct {v0, v1}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 100
    .restart local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v1, "system /system/bin/opt/etc/onekeycollect.sh start"

    invoke-virtual {v0, v1}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 102
    return-void
.end method
