.class public Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;
.super Ljava/lang/Object;
.source "PPPoEConfig.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

.field private mPppoeManager:Landroid/provider/fhagent/network/PPPoEManagerImpl;

.field private mWifiManager:Landroid/provider/fhagent/network/WifiManagerImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->mContext:Landroid/content/Context;

    .line 34
    new-instance v0, Landroid/provider/fhagent/network/WifiManagerImpl;

    invoke-direct {v0, p1}, Landroid/provider/fhagent/network/WifiManagerImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->mWifiManager:Landroid/provider/fhagent/network/WifiManagerImpl;

    .line 35
    new-instance v0, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    invoke-direct {v0, p1}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->mPppoeManager:Landroid/provider/fhagent/network/PPPoEManagerImpl;

    .line 36
    new-instance v0, Landroid/provider/fhagent/network/EthernetManagerImpl;

    invoke-direct {v0, p1}, Landroid/provider/fhagent/network/EthernetManagerImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    .line 37
    return-void
.end method


# virtual methods
.method public getNetworkInfo(Landroid/content/Context;I)Landroid/net/NetworkInfo;
    .registers 5
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "type"  # I

    .prologue
    .line 171
    const-string v1, "connectivity"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 173
    .local v0, "connMgr":Landroid/net/ConnectivityManager;
    if-eqz v0, :cond_f

    invoke-virtual {v0, p2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v1

    :goto_e
    return-object v1

    :cond_f
    const/4 v1, 0x0

    goto :goto_e
.end method

.method public isConnected(Landroid/content/Context;I)Z
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "type"  # I

    .prologue
    const/4 v3, 0x0

    .line 184
    invoke-virtual {p0, p1, p2}, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->getNetworkInfo(Landroid/content/Context;I)Landroid/net/NetworkInfo;

    move-result-object v2

    .line 185
    .local v2, "netinfo":Landroid/net/NetworkInfo;
    if-eqz v2, :cond_14

    .line 186
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v0

    .line 187
    .local v0, "isAvailable":Z
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    .line 188
    .local v1, "isConnected":Z
    if-eqz v0, :cond_14

    if-eqz v1, :cond_14

    const/4 v3, 0x1

    .line 190
    .end local v0  # "isAvailable":Z
    .end local v1  # "isConnected":Z
    :cond_14
    return v3
.end method

.method public isPppOverWifi()Z
    .registers 3

    .prologue
    .line 208
    const-string v0, "net.pppoe.phyif"

    const-string v1, "unknown"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "wlan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
