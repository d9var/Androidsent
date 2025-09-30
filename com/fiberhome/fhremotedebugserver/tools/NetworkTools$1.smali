.class final Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;
.super Ljava/lang/Object;
.source "NetworkTools.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->startIPoE(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$ipoePass:Ljava/lang/String;

.field final synthetic val$ipoeUser:Ljava/lang/String;

.field final synthetic val$mPppoeManager:Landroid/provider/fhagent/network/PPPoEManagerImpl;


# direct methods
.method constructor <init>(Landroid/provider/fhagent/network/PPPoEManagerImpl;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 675
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$mPppoeManager:Landroid/provider/fhagent/network/PPPoEManagerImpl;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$ipoeUser:Ljava/lang/String;

    iput-object p3, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$ipoePass:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 678
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$mPppoeManager:Landroid/provider/fhagent/network/PPPoEManagerImpl;

    const-string v1, "eth0"

    invoke-virtual {v0, v1}, Landroid/provider/fhagent/network/PPPoEManagerImpl;->disconnect(Ljava/lang/String;)V

    .line 679
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->access$000()Landroid/provider/fhagent/network/EthernetManagerImpl;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$ipoeUser:Ljava/lang/String;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;->val$ipoePass:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Landroid/provider/fhagent/network/EthernetManagerImpl;->setDhcpOption60(ZLjava/lang/String;Ljava/lang/String;)V

    .line 680
    return-void
.end method
