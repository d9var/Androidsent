.class public Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;
.super Ljava/lang/Object;
.source "NetworkTools.java"


# static fields
.field private static mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Landroid/provider/fhagent/network/EthernetManagerImpl;

    invoke-direct {v0, p1}, Landroid/provider/fhagent/network/EthernetManagerImpl;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    .line 52
    return-void
.end method

.method static synthetic access$000()Landroid/provider/fhagent/network/EthernetManagerImpl;
    .registers 1

    .prologue
    .line 39
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    return-object v0
.end method

.method private static buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 625
    const-string v0, "NetworkTools"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paramName "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 626
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 627
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 628
    const-string v0, "NetworkTools"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paramValue "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 629
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 630
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 631
    return-void
.end method

.method public static getNetConfig(Landroid/content/Context;Ljava/net/Socket;)V
    .registers 27
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 55
    const-string v21, "NetworkTools"

    const-string v22, "getNetConfig()----- "

    invoke-static/range {v21 .. v22}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    const-string v9, ""

    .line 57
    .local v9, "msgBuf":Ljava/lang/String;
    const/4 v10, 0x0

    .line 58
    .local v10, "msgLen":I
    const/4 v2, 0x0

    .line 59
    .local v2, "cmdId":I
    const/4 v14, 0x0

    .line 60
    .local v14, "ret":Z
    const/4 v15, 0x0

    .line 61
    .local v15, "strB":Ljava/lang/StringBuffer;
    new-instance v15, Ljava/lang/StringBuffer;

    .end local v15  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v15}, Ljava/lang/StringBuffer;-><init>()V

    .line 62
    .restart local v15  # "strB":Ljava/lang/StringBuffer;
    const-string v21, "\n"

    move-object/from16 v0, v21

    invoke-virtual {v15, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 64
    const-string v11, "0"

    .line 65
    .local v11, "nettype":Ljava/lang/String;
    const-string v7, "dhcp_ipv4"

    .line 66
    .local v7, "linktype":Ljava/lang/String;
    sget-object v21, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    invoke-virtual/range {v21 .. v21}, Landroid/provider/fhagent/network/EthernetManagerImpl;->getEthernetMode()Ljava/lang/String;

    move-result-object v8

    .line 67
    .local v8, "mEthMode":Ljava/lang/String;
    const-string v21, "NetworkTools"

    new-instance v22, Ljava/lang/StringBuilder;

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuilder;-><init>()V

    const-string v23, "getNetConfig, mEthMode: "

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    move-object/from16 v0, v22

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v21 .. v22}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    const-string v21, "pppoe"

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_262

    .line 69
    const-string v11, "1"

    .line 77
    :cond_49
    :goto_49
    const-string v21, "NetworkTools"

    new-instance v22, Ljava/lang/StringBuilder;

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuilder;-><init>()V

    const-string v23, "getNetConfig, nettype: "

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    move-object/from16 v0, v22

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    invoke-static/range {v21 .. v22}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    const-string v6, "0"

    .line 81
    .local v6, "lineEnable":Ljava/lang/String;
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->isNetWorkConnected(Landroid/content/Context;)Z

    move-result v21

    if-eqz v21, :cond_28c

    .line 82
    const-string v6, "1"

    .line 93
    const-string v21, "network.line.enable"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v6}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v21, "network.type"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v11}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v21

    sget-object v22, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v23, "network.pppoe.username"

    const-string v24, ""

    invoke-static/range {v21 .. v24}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 98
    .local v13, "pppoeUser":Ljava/lang/String;
    const-string v21, "network.pppoe.username"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v13}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v21

    sget-object v22, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v23, "network.pppoe.password"

    const-string v24, ""

    invoke-static/range {v21 .. v24}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 101
    .local v12, "pppoePwd":Ljava/lang/String;
    const-string v21, "network.pppoe.password"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v12}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v21

    sget-object v22, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v23, "network.dhcp.username"

    const-string v24, ""

    invoke-static/range {v21 .. v24}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 104
    .local v4, "dhcpUer":Ljava/lang/String;
    const-string v21, "network.dhcp.username"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v4}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v21

    sget-object v22, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v23, "network.dhcp.password"

    const-string v24, ""

    invoke-static/range {v21 .. v24}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 107
    .local v3, "dhcpPws":Ljava/lang/String;
    const-string v21, "network.dhcp.password"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v3}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    sget-object v21, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Landroid/provider/fhagent/network/EthernetManagerImpl;->getNetInfoForAll(Landroid/content/Context;)Landroid/net/DhcpInfo;

    move-result-object v5

    .line 110
    .local v5, "dhcpinfo":Landroid/net/DhcpInfo;
    const-string v19, ""

    .line 111
    .local v19, "strIp":Ljava/lang/String;
    const-string v20, ""

    .line 112
    .local v20, "strNetmask":Ljava/lang/String;
    const-string v18, ""

    .line 113
    .local v18, "strGateway":Ljava/lang/String;
    const-string v16, ""

    .line 114
    .local v16, "strDns1":Ljava/lang/String;
    const-string v17, ""

    .line 115
    .local v17, "strDns2":Ljava/lang/String;
    const-string v21, "NetworkTools"

    new-instance v22, Ljava/lang/StringBuilder;

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuilder;-><init>()V

    const-string v23, "dhcpinfo: "

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    move-object/from16 v0, v22

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    if-eqz v5, :cond_143

    .line 117
    iget v0, v5, Landroid/net/DhcpInfo;->ipAddress:I

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v19

    .line 118
    iget v0, v5, Landroid/net/DhcpInfo;->netmask:I

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v20

    .line 119
    iget v0, v5, Landroid/net/DhcpInfo;->gateway:I

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v18

    .line 120
    iget v0, v5, Landroid/net/DhcpInfo;->dns1:I

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v16

    .line 121
    iget v0, v5, Landroid/net/DhcpInfo;->dns2:I

    move/from16 v21, v0

    invoke-static/range {v21 .. v21}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v17

    .line 123
    :cond_143
    const-string v21, "NetworkTools"

    new-instance v22, Ljava/lang/StringBuilder;

    invoke-direct/range {v22 .. v22}, Ljava/lang/StringBuilder;-><init>()V

    const-string v23, "ip: "

    invoke-virtual/range {v22 .. v23}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    move-object/from16 v0, v22

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    const-string v21, "1"

    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_1ad

    .line 125
    const-string v21, "NetworkTools"

    const-string v22, "*************PPPOE*****************"

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 139
    const-string v21, "IP"

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v21, "MASK"

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v21, "GATEWAY"

    move-object/from16 v0, v21

    move-object/from16 v1, v18

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    const-string v21, "DNS"

    move-object/from16 v0, v21

    move-object/from16 v1, v16

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v21, "DNS2"

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    :cond_1ad
    const-string v21, "2"

    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-nez v21, :cond_1c1

    const-string v21, "4"

    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_1fd

    .line 151
    :cond_1c1
    const-string v21, "NetworkTools"

    const-string v22, "*************dhcp*****************"

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 152
    const-string v21, "IP"

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    const-string v21, "MASK"

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    const-string v21, "GATEWAY"

    move-object/from16 v0, v21

    move-object/from16 v1, v18

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    const-string v21, "DNS"

    move-object/from16 v0, v21

    move-object/from16 v1, v16

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v21, "DNS2"

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    :cond_1fd
    const-string v21, "3"

    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_243

    .line 199
    const-string v21, "NetworkTools"

    const-string v22, "*************static*****************"

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 200
    const-string v21, "IP"

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string v21, "MASK"

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 204
    const-string v21, "GATEWAY"

    move-object/from16 v0, v21

    move-object/from16 v1, v18

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v21, "DNS"

    move-object/from16 v0, v21

    move-object/from16 v1, v16

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v21, "DNS2"

    move-object/from16 v0, v21

    move-object/from16 v1, v17

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    :cond_243
    const-string v21, "network.doubleMode"

    const-string v22, "persist.double.enable"

    invoke-static/range {v22 .. v22}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v0, v21

    move-object/from16 v1, v22

    invoke-static {v15, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const/16 v2, 0x120

    .line 238
    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    .line 239
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    .line 240
    move-object/from16 v0, p1

    invoke-static {v0, v2, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 241
    .end local v3  # "dhcpPws":Ljava/lang/String;
    .end local v4  # "dhcpUer":Ljava/lang/String;
    .end local v5  # "dhcpinfo":Landroid/net/DhcpInfo;
    .end local v12  # "pppoePwd":Ljava/lang/String;
    .end local v13  # "pppoeUser":Ljava/lang/String;
    .end local v16  # "strDns1":Ljava/lang/String;
    .end local v17  # "strDns2":Ljava/lang/String;
    .end local v18  # "strGateway":Ljava/lang/String;
    .end local v19  # "strIp":Ljava/lang/String;
    .end local v20  # "strNetmask":Ljava/lang/String;
    :goto_261
    return-void

    .line 70
    .end local v6  # "lineEnable":Ljava/lang/String;
    :cond_262
    const-string v21, "dhcp"

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_270

    .line 71
    const-string v11, "2"

    goto/16 :goto_49

    .line 72
    :cond_270
    const-string v21, "manual"

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_27e

    .line 73
    const-string v11, "3"

    goto/16 :goto_49

    .line 74
    :cond_27e
    const-string v21, "dhcp_auth"

    move-object/from16 v0, v21

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_49

    .line 75
    const-string v11, "4"

    goto/16 :goto_49

    .line 84
    .restart local v6  # "lineEnable":Ljava/lang/String;
    :cond_28c
    const-string v6, "0"

    .line 85
    const-string v21, "network.line.enable"

    move-object/from16 v0, v21

    invoke-static {v15, v0, v6}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const/16 v2, 0x120

    .line 87
    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    .line 88
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    .line 89
    move-object/from16 v0, p1

    invoke-static {v0, v2, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    goto :goto_261
.end method

.method public static getWiFiConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 30
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 543
    const-string v13, ""

    .line 544
    .local v13, "msgBuf":Ljava/lang/String;
    const/4 v14, 0x0

    .line 545
    .local v14, "msgLen":I
    const/4 v3, 0x0

    .line 546
    .local v3, "cmdId":I
    const/16 v16, 0x0

    .line 547
    .local v16, "ret":Z
    const/16 v17, 0x0

    .line 548
    .local v17, "strB":Ljava/lang/StringBuffer;
    new-instance v17, Ljava/lang/StringBuffer;

    .end local v17  # "strB":Ljava/lang/StringBuffer;
    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuffer;-><init>()V

    .line 549
    .restart local v17  # "strB":Ljava/lang/StringBuffer;
    const-string v24, "\n"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 551
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->getWifiState(Landroid/content/Context;)Z

    move-result v24

    if-eqz v24, :cond_174

    .line 552
    const-string v24, "NetworkTools"

    const-string v25, "*************WIFI*****************"

    const/16 v26, 0x0

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v26, v0

    invoke-static/range {v24 .. v26}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 554
    sget-object v24, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v25, "wlan0"

    const/16 v26, 0x1

    invoke-virtual/range {v24 .. v27}, Landroid/provider/fhagent/network/EthernetManagerImpl;->getWifiInfo(Ljava/lang/String;ILandroid/content/Context;)Landroid/net/DhcpInfo;

    move-result-object v23

    .line 556
    .local v23, "wifiinfo":Landroid/net/DhcpInfo;
    const-string v24, "connectivity"

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/net/ConnectivityManager;

    .line 557
    .local v12, "manager":Landroid/net/ConnectivityManager;
    const/16 v24, 0x1

    move/from16 v0, v24

    invoke-virtual {v12, v0}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v15

    .line 558
    .local v15, "netInfo":Landroid/net/NetworkInfo;
    if-nez v15, :cond_127

    sget-object v19, Landroid/net/NetworkInfo$State;->UNKNOWN:Landroid/net/NetworkInfo$State;

    .line 561
    .local v19, "wifi":Landroid/net/NetworkInfo$State;
    :goto_4d
    const-string v22, "0"

    .line 562
    .local v22, "wifiStatus":Ljava/lang/String;
    sget-object v24, Landroid/net/NetworkInfo$State;->CONNECTED:Landroid/net/NetworkInfo$State;

    move-object/from16 v0, v19

    move-object/from16 v1, v24

    if-eq v0, v1, :cond_5f

    sget-object v24, Landroid/net/NetworkInfo$State;->CONNECTING:Landroid/net/NetworkInfo$State;

    move-object/from16 v0, v19

    move-object/from16 v1, v24

    if-ne v0, v1, :cond_70

    .line 564
    :cond_5f
    const-string v24, "NetworkTools"

    const-string v25, "wifiStatus: CONNECTED"

    const/16 v26, 0x0

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v26, v0

    invoke-static/range {v24 .. v26}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 565
    const-string v22, "1"

    .line 568
    :cond_70
    const-string v8, ""

    .line 569
    .local v8, "ip":Ljava/lang/String;
    const-string v18, ""

    .line 570
    .local v18, "subnetMask":Ljava/lang/String;
    const-string v7, ""

    .line 571
    .local v7, "gateWay":Ljava/lang/String;
    const-string v5, ""

    .line 572
    .local v5, "dns":Ljava/lang/String;
    const-string v6, ""

    .line 573
    .local v6, "dns2":Ljava/lang/String;
    const/4 v4, 0x0

    .line 574
    .local v4, "dhcpInfo1":Landroid/net/DhcpInfo;
    new-instance v11, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v11, v0}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    .line 575
    .local v11, "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    new-instance v10, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;-><init>(Landroid/content/Context;)V

    .line 576
    .local v10, "mPPPoEConfig":Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;
    const/16 v24, 0xf

    move-object/from16 v0, p0

    move/from16 v1, v24

    invoke-virtual {v10, v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->isConnected(Landroid/content/Context;I)Z

    move-result v24

    if-eqz v24, :cond_12d

    invoke-virtual {v10}, Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;->isPppOverWifi()Z

    move-result v24

    if-eqz v24, :cond_12d

    .line 578
    invoke-virtual {v11}, Landroid/provider/fhagent/network/PPPoEManagerImpl;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object v9

    .line 579
    .local v9, "mInfo":Landroid/net/DhcpInfo;
    if-eqz v9, :cond_dd

    .line 580
    iget v0, v9, Landroid/net/DhcpInfo;->ipAddress:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v8

    .line 581
    iget v0, v9, Landroid/net/DhcpInfo;->netmask:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v18

    .line 582
    iget v0, v9, Landroid/net/DhcpInfo;->gateway:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    .line 583
    iget v0, v9, Landroid/net/DhcpInfo;->dns1:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v5

    .line 584
    iget v0, v9, Landroid/net/DhcpInfo;->dns2:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/tools/NetUtils;->intToInetAddress(I)Ljava/net/InetAddress;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    .line 601
    .end local v9  # "mInfo":Landroid/net/DhcpInfo;
    :cond_dd
    :goto_dd
    const-string v24, "network.wifi.enable"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    move-object/from16 v2, v22

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v24, "IP"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-static {v0, v1, v8}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v24, "MASK"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    move-object/from16 v2, v18

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    const-string v24, "GATEWAY"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-static {v0, v1, v7}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    const-string v24, "DNS"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-static {v0, v1, v5}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    const-string v24, "DNS2"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    invoke-static {v0, v1, v6}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    .end local v4  # "dhcpInfo1":Landroid/net/DhcpInfo;
    .end local v5  # "dns":Ljava/lang/String;
    .end local v6  # "dns2":Ljava/lang/String;
    .end local v7  # "gateWay":Ljava/lang/String;
    .end local v8  # "ip":Ljava/lang/String;
    .end local v10  # "mPPPoEConfig":Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;
    .end local v11  # "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    .end local v12  # "manager":Landroid/net/ConnectivityManager;
    .end local v15  # "netInfo":Landroid/net/NetworkInfo;
    .end local v18  # "subnetMask":Ljava/lang/String;
    .end local v19  # "wifi":Landroid/net/NetworkInfo$State;
    .end local v22  # "wifiStatus":Ljava/lang/String;
    .end local v23  # "wifiinfo":Landroid/net/DhcpInfo;
    :goto_117
    const/16 v3, 0x140

    .line 618
    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v13

    .line 619
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    .line 621
    move-object/from16 v0, p1

    invoke-static {v0, v3, v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 622
    return-void

    .line 558
    .restart local v12  # "manager":Landroid/net/ConnectivityManager;
    .restart local v15  # "netInfo":Landroid/net/NetworkInfo;
    .restart local v23  # "wifiinfo":Landroid/net/DhcpInfo;
    :cond_127
    invoke-virtual {v15}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v19

    goto/16 :goto_4d

    .line 587
    .restart local v4  # "dhcpInfo1":Landroid/net/DhcpInfo;
    .restart local v5  # "dns":Ljava/lang/String;
    .restart local v6  # "dns2":Ljava/lang/String;
    .restart local v7  # "gateWay":Ljava/lang/String;
    .restart local v8  # "ip":Ljava/lang/String;
    .restart local v10  # "mPPPoEConfig":Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;
    .restart local v11  # "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    .restart local v18  # "subnetMask":Ljava/lang/String;
    .restart local v19  # "wifi":Landroid/net/NetworkInfo$State;
    .restart local v22  # "wifiStatus":Ljava/lang/String;
    :cond_12d
    new-instance v21, Landroid/provider/fhagent/network/WifiManagerImpl;

    move-object/from16 v0, v21

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/provider/fhagent/network/WifiManagerImpl;-><init>(Landroid/content/Context;)V

    .line 588
    .local v21, "wifiManager":Landroid/provider/fhagent/network/WifiManagerImpl;
    invoke-virtual/range {v21 .. v21}, Landroid/provider/fhagent/network/WifiManagerImpl;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v20

    .line 589
    .local v20, "wifiInfo":Landroid/net/wifi/WifiInfo;
    invoke-virtual/range {v21 .. v21}, Landroid/provider/fhagent/network/WifiManagerImpl;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object v4

    .line 590
    if-eqz v4, :cond_dd

    .line 591
    iget v0, v4, Landroid/net/DhcpInfo;->ipAddress:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->intToIp(I)Ljava/lang/String;

    move-result-object v8

    .line 592
    const-string v24, "0.0.0.0"

    move-object/from16 v0, v24

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v24

    if-nez v24, :cond_dd

    .line 593
    iget v0, v4, Landroid/net/DhcpInfo;->netmask:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->intToIp(I)Ljava/lang/String;

    move-result-object v18

    .line 594
    iget v0, v4, Landroid/net/DhcpInfo;->gateway:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->intToIp(I)Ljava/lang/String;

    move-result-object v7

    .line 595
    iget v0, v4, Landroid/net/DhcpInfo;->dns1:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->intToIp(I)Ljava/lang/String;

    move-result-object v5

    .line 596
    iget v0, v4, Landroid/net/DhcpInfo;->dns2:I

    move/from16 v24, v0

    invoke-static/range {v24 .. v24}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->intToIp(I)Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_dd

    .line 614
    .end local v4  # "dhcpInfo1":Landroid/net/DhcpInfo;
    .end local v5  # "dns":Ljava/lang/String;
    .end local v6  # "dns2":Ljava/lang/String;
    .end local v7  # "gateWay":Ljava/lang/String;
    .end local v8  # "ip":Ljava/lang/String;
    .end local v10  # "mPPPoEConfig":Lcom/fiberhome/fhremotedebugserver/tools/PPPoEConfig;
    .end local v11  # "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    .end local v12  # "manager":Landroid/net/ConnectivityManager;
    .end local v15  # "netInfo":Landroid/net/NetworkInfo;
    .end local v18  # "subnetMask":Ljava/lang/String;
    .end local v19  # "wifi":Landroid/net/NetworkInfo$State;
    .end local v20  # "wifiInfo":Landroid/net/wifi/WifiInfo;
    .end local v21  # "wifiManager":Landroid/provider/fhagent/network/WifiManagerImpl;
    .end local v22  # "wifiStatus":Ljava/lang/String;
    .end local v23  # "wifiinfo":Landroid/net/DhcpInfo;
    :cond_174
    const-string v24, "network.wifi.enable"

    const-string v25, "0"

    move-object/from16 v0, v17

    move-object/from16 v1, v24

    move-object/from16 v2, v25

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_117
.end method

.method private static getWifiState(Landroid/content/Context;)Z
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 779
    new-instance v0, Landroid/provider/fhagent/network/WifiManagerImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/network/WifiManagerImpl;-><init>(Landroid/content/Context;)V

    .line 780
    .local v0, "mWifiManager":Landroid/provider/fhagent/network/WifiManagerImpl;
    invoke-virtual {v0}, Landroid/provider/fhagent/network/WifiManagerImpl;->getWifiState()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_e

    .line 781
    const/4 v1, 0x1

    .line 783
    :goto_d
    return v1

    :cond_e
    const/4 v1, 0x0

    goto :goto_d
.end method

.method private static intToIp(I)Ljava/lang/String;
    .registers 3
    .param p0, "paramInt"  # I

    .prologue
    .line 868
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v1, p0, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static isNetWorkConnected(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 698
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const/16 v1, 0x9

    invoke-virtual {v0, p0, v1}, Landroid/provider/fhagent/network/EthernetManagerImpl;->isNetWorkConnected(Landroid/content/Context;I)Z

    move-result v0

    return v0
.end method

.method public static setNetConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 36
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 244
    const-string v15, ""

    .line 245
    .local v15, "line":Ljava/lang/String;
    const/16 v21, 0x0

    .line 246
    .local v21, "paramName":Ljava/lang/String;
    const/16 v22, 0x0

    .line 247
    .local v22, "paramVal":Ljava/lang/String;
    const-string v29, ""

    .line 248
    .local v29, "trimLine":Ljava/lang/String;
    const-string v17, ""

    .line 249
    .local v17, "msgBuf":Ljava/lang/String;
    const-string v28, "/n"

    .line 250
    .local v28, "s":Ljava/lang/String;
    const/16 v18, 0x0

    .line 251
    .local v18, "msgLen":I
    const/4 v3, 0x0

    .line 252
    .local v3, "cmdId":I
    const/16 v23, 0x0

    .line 253
    .local v23, "pos":I
    const/16 v27, 0x0

    .line 255
    .local v27, "ret":Z
    const/16 v19, 0x1

    .line 256
    .local v19, "netSwitch":Z
    const-string v20, ""

    .line 257
    .local v20, "netType":Ljava/lang/String;
    const-string v25, ""

    .line 258
    .local v25, "pppoeUser":Ljava/lang/String;
    const-string v24, ""

    .line 259
    .local v24, "pppoePass":Ljava/lang/String;
    const-string v9, ""

    .line 260
    .local v9, "ipoeUser":Ljava/lang/String;
    const-string v8, ""

    .line 261
    .local v8, "ipoePass":Ljava/lang/String;
    const-string v13, ""

    .line 262
    .local v13, "lanIp":Ljava/lang/String;
    const-string v14, ""

    .line 263
    .local v14, "lanMask":Ljava/lang/String;
    const-string v12, ""

    .line 264
    .local v12, "lanGateway":Ljava/lang/String;
    const-string v10, ""

    .line 265
    .local v10, "lanDns1":Ljava/lang/String;
    const-string v11, ""

    .line 267
    .local v11, "lanDns2":Ljava/lang/String;
    const-string v30, "NetworkTools"

    const-string v31, "SetStbConfig() Function in."

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 268
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 269
    .local v4, "cr":Landroid/content/ContentResolver;
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v30

    move-object/from16 v0, v30

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 270
    .local v6, "input":Ljava/io/InputStream;
    new-instance v26, Ljava/io/BufferedReader;

    new-instance v30, Ljava/io/InputStreamReader;

    move-object/from16 v0, v30

    invoke-direct {v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v26

    move-object/from16 v1, v30

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 272
    .local v26, "reader":Ljava/io/BufferedReader;
    :cond_57
    :goto_57
    :try_start_57
    invoke-virtual/range {v26 .. v26}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_257

    .line 273
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v29

    .line 274
    const-string v30, "#"

    invoke-virtual/range {v29 .. v30}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v30

    if-nez v30, :cond_57

    .line 275
    const-string v30, "="

    invoke-virtual/range {v29 .. v30}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v23

    .line 276
    const/16 v30, -0x1

    move/from16 v0, v23

    move/from16 v1, v30

    if-eq v0, v1, :cond_57

    .line 279
    const/16 v30, 0x0

    move-object/from16 v0, v29

    move/from16 v1, v30

    move/from16 v2, v23

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v30

    invoke-virtual/range {v30 .. v30}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v21

    .line 280
    add-int/lit8 v30, v23, 0x1

    invoke-virtual/range {v29 .. v29}, Ljava/lang/String;->length()I

    move-result v31

    invoke-virtual/range {v29 .. v31}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v22

    .line 281
    const-string v30, "NetworkTools"

    new-instance v31, Ljava/lang/StringBuilder;

    invoke-direct/range {v31 .. v31}, Ljava/lang/StringBuilder;-><init>()V

    const-string v32, "SetStbConfig(), Name: "

    invoke-virtual/range {v31 .. v32}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    move-object/from16 v0, v31

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    const-string v32, ", Value: "

    invoke-virtual/range {v31 .. v32}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    move-object/from16 v0, v31

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v31

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 282
    if-eqz v21, :cond_c7

    if-nez v22, :cond_df

    .line 283
    :cond_c7
    const-string v30, "NetworkTools"

    const-string v31, "SetStbConfig(),parameter error!"

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_d6
    .catch Ljava/io/IOException; {:try_start_57 .. :try_end_d6} :catch_d7
    .catchall {:try_start_57 .. :try_end_d6} :catchall_208

    goto :goto_57

    .line 424
    :catch_d7
    move-exception v5

    .line 425
    .local v5, "e":Ljava/io/IOException;
    :try_start_d8
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_208

    .line 428
    :try_start_db
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_de
    .catch Ljava/io/IOException; {:try_start_db .. :try_end_de} :catch_3ab

    .line 433
    .end local v5  # "e":Ljava/io/IOException;
    :goto_de
    return-void

    .line 287
    :cond_df
    :try_start_df
    const-string v30, "network.pppoe.username"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_ed

    .line 288
    move-object/from16 v25, v22

    .line 292
    :cond_ed
    const-string v30, "network.pppoe.password"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_fb

    .line 293
    move-object/from16 v24, v22

    .line 297
    :cond_fb
    const-string v30, "network.dhcp.username"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_109

    .line 298
    move-object/from16 v9, v22

    .line 302
    :cond_109
    const-string v30, "network.dhcp.password"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_117

    .line 303
    move-object/from16 v8, v22

    .line 308
    :cond_117
    const-string v30, "other.doubleMode"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_136

    .line 309
    const-string v30, "1"

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_1ff

    .line 310
    const-string v30, "persist.double.enable"

    const-string v31, "1"

    invoke-static/range {v30 .. v31}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    :cond_136
    :goto_136
    const-string v30, "network.line.enable"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_157

    .line 318
    const-string v30, "1"

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_20d

    .line 319
    const/16 v19, 0x1

    .line 320
    sget-object v30, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const/16 v31, 0x1

    invoke-virtual/range {v30 .. v31}, Landroid/provider/fhagent/network/EthernetManagerImpl;->setEthernetEnabled(Z)V

    .line 329
    :cond_157
    :goto_157
    const-string v30, "network.type"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_171

    .line 330
    const-string v30, "1"

    move-object/from16 v0, v30

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_227

    .line 331
    const-string v20, "pppoe"

    .line 347
    :cond_171
    :goto_171
    const-string v30, "IP"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_18d

    if-eqz v22, :cond_18d

    const-string v30, ""

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_18d

    .line 349
    move-object/from16 v13, v22

    .line 354
    :cond_18d
    const-string v30, "MASK"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_1a9

    if-eqz v22, :cond_1a9

    const-string v30, ""

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_1a9

    .line 356
    move-object/from16 v14, v22

    .line 361
    :cond_1a9
    const-string v30, "GATEWAY"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_1c5

    if-eqz v22, :cond_1c5

    const-string v30, ""

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_1c5

    .line 363
    move-object/from16 v12, v22

    .line 368
    :cond_1c5
    const-string v30, "DNS"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_1e1

    if-eqz v22, :cond_1e1

    const-string v30, ""

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_1e1

    .line 370
    move-object/from16 v10, v22

    .line 375
    :cond_1e1
    const-string v30, "DNS2"

    move-object/from16 v0, v30

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_57

    if-eqz v22, :cond_57

    const-string v30, ""

    move-object/from16 v0, v22

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_57

    .line 377
    move-object/from16 v11, v22

    goto/16 :goto_57

    .line 312
    :cond_1ff
    const-string v30, "persist.double.enable"

    const-string v31, "0"

    invoke-static/range {v30 .. v31}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_206
    .catch Ljava/io/IOException; {:try_start_df .. :try_end_206} :catch_d7
    .catchall {:try_start_df .. :try_end_206} :catchall_208

    goto/16 :goto_136

    .line 427
    :catchall_208
    move-exception v30

    .line 428
    :try_start_209
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_20c
    .catch Ljava/io/IOException; {:try_start_209 .. :try_end_20c} :catch_3a5

    .line 427
    :goto_20c
    throw v30

    .line 322
    :cond_20d
    const/16 v3, 0x110

    .line 323
    :try_start_20f
    const-string v30, ""

    const/16 v31, 0x0

    move-object/from16 v0, p1

    move-object/from16 v1, v30

    move/from16 v2, v31

    invoke-static {v0, v3, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 324
    const/16 v19, 0x0

    .line 325
    sget-object v30, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const/16 v31, 0x0

    invoke-virtual/range {v30 .. v31}, Landroid/provider/fhagent/network/EthernetManagerImpl;->setEthernetEnabled(Z)V

    goto/16 :goto_157

    .line 333
    :cond_227
    const-string v30, "2"

    move-object/from16 v0, v30

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_237

    .line 334
    const-string v20, "dhcp"

    goto/16 :goto_171

    .line 336
    :cond_237
    const-string v30, "3"

    move-object/from16 v0, v30

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_247

    .line 337
    const-string v20, "manual"

    goto/16 :goto_171

    .line 339
    :cond_247
    const-string v30, "4"

    move-object/from16 v0, v30

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_171

    .line 340
    const-string v20, "ipoe"

    goto/16 :goto_171

    .line 385
    :cond_257
    if-eqz v19, :cond_2b6

    const-string v30, "pppoe"

    move-object/from16 v0, v30

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v30

    if-eqz v30, :cond_2b6

    .line 386
    if-eqz v25, :cond_28a

    if-eqz v24, :cond_28a

    const-string v30, ""

    move-object/from16 v0, v24

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_28a

    const-string v30, ""

    move-object/from16 v0, v25

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30

    if-nez v30, :cond_28a

    .line 387
    move-object/from16 v0, p0

    move-object/from16 v1, v25

    move-object/from16 v2, v24

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->startPPPoE(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    :cond_28a
    :goto_28a
    const/16 v3, 0x110

    .line 416
    const-string v17, ""

    .line 417
    const/16 v18, 0x0

    .line 418
    move-object/from16 v0, p1

    move-object/from16 v1, v17

    move/from16 v2, v18

    invoke-static {v0, v3, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    move-result v27

    .line 419
    if-eqz v27, :cond_394

    .line 420
    const-string v30, "NetworkTools"

    const-string v31, "SetStbConfig() send socket message success."

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2ab
    .catch Ljava/io/IOException; {:try_start_20f .. :try_end_2ab} :catch_d7
    .catchall {:try_start_20f .. :try_end_2ab} :catchall_208

    .line 428
    :goto_2ab
    :try_start_2ab
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_2ae
    .catch Ljava/io/IOException; {:try_start_2ab .. :try_end_2ae} :catch_2b0

    goto/16 :goto_de

    .line 429
    :catch_2b0
    move-exception v5

    .line 430
    .restart local v5  # "e":Ljava/io/IOException;
    :goto_2b1
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_de

    .line 389
    .end local v5  # "e":Ljava/io/IOException;
    :cond_2b6
    if-eqz v19, :cond_2c8

    :try_start_2b8
    const-string v30, "dhcp"

    move-object/from16 v0, v30

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v30

    if-eqz v30, :cond_2c8

    .line 390
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->startDHCP(Landroid/content/Context;)V

    goto :goto_28a

    .line 391
    :cond_2c8
    if-eqz v19, :cond_370

    const-string v30, "manual"

    move-object/from16 v0, v30

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v30

    if-eqz v30, :cond_370

    .line 392
    new-instance v16, Landroid/net/DhcpInfo;

    invoke-direct/range {v16 .. v16}, Landroid/net/DhcpInfo;-><init>()V

    .line 394
    .local v16, "mDhcpInfo":Landroid/net/DhcpInfo;
    invoke-static {v13}, Landroid/net/NetworkUtils;->numericToInetAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v30

    check-cast v30, Ljava/net/Inet4Address;

    invoke-static/range {v30 .. v30}, Landroid/net/NetworkUtils;->inetAddressToInt(Ljava/net/InetAddress;)I

    move-result v30

    move/from16 v0, v30

    move-object/from16 v1, v16

    iput v0, v1, Landroid/net/DhcpInfo;->ipAddress:I

    .line 396
    invoke-static {v14}, Landroid/net/NetworkUtils;->numericToInetAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v30

    check-cast v30, Ljava/net/Inet4Address;

    invoke-static/range {v30 .. v30}, Landroid/net/NetworkUtils;->inetAddressToInt(Ljava/net/InetAddress;)I

    move-result v30

    move/from16 v0, v30

    move-object/from16 v1, v16

    iput v0, v1, Landroid/net/DhcpInfo;->netmask:I

    .line 398
    invoke-static {v12}, Landroid/net/NetworkUtils;->numericToInetAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v30

    check-cast v30, Ljava/net/Inet4Address;

    invoke-static/range {v30 .. v30}, Landroid/net/NetworkUtils;->inetAddressToInt(Ljava/net/InetAddress;)I

    move-result v30

    move/from16 v0, v30

    move-object/from16 v1, v16

    iput v0, v1, Landroid/net/DhcpInfo;->gateway:I

    .line 400
    invoke-static {v10}, Landroid/net/NetworkUtils;->numericToInetAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v30

    check-cast v30, Ljava/net/Inet4Address;

    invoke-static/range {v30 .. v30}, Landroid/net/NetworkUtils;->inetAddressToInt(Ljava/net/InetAddress;)I

    move-result v30

    move/from16 v0, v30

    move-object/from16 v1, v16

    iput v0, v1, Landroid/net/DhcpInfo;->dns1:I

    .line 402
    invoke-static {v11}, Landroid/net/NetworkUtils;->numericToInetAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v30

    check-cast v30, Ljava/net/Inet4Address;

    invoke-static/range {v30 .. v30}, Landroid/net/NetworkUtils;->inetAddressToInt(Ljava/net/InetAddress;)I

    move-result v30

    move/from16 v0, v30

    move-object/from16 v1, v16

    iput v0, v1, Landroid/net/DhcpInfo;->dns2:I

    .line 405
    const/16 v30, 0x5

    move/from16 v0, v30

    new-array v7, v0, [Ljava/lang/String;

    const/16 v30, 0x0

    aput-object v13, v7, v30

    const/16 v30, 0x1

    aput-object v14, v7, v30

    const/16 v30, 0x2

    aput-object v12, v7, v30

    const/16 v30, 0x3

    aput-object v10, v7, v30

    const/16 v30, 0x4

    aput-object v11, v7, v30

    .line 407
    .local v7, "ipInfo":[Ljava/lang/String;
    const-string v30, "NetworkTools"

    new-instance v31, Ljava/lang/StringBuilder;

    invoke-direct/range {v31 .. v31}, Ljava/lang/StringBuilder;-><init>()V

    const-string v32, "ipInfo: "

    invoke-virtual/range {v31 .. v32}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v31

    move-object/from16 v0, v31

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v31

    invoke-virtual/range {v31 .. v31}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v31

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 408
    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-static {v0, v1, v7}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->startLAN(Landroid/content/Context;Landroid/net/DhcpInfo;[Ljava/lang/String;)V

    goto/16 :goto_28a

    .line 409
    .end local v7  # "ipInfo":[Ljava/lang/String;
    .end local v16  # "mDhcpInfo":Landroid/net/DhcpInfo;
    :cond_370
    if-eqz v19, :cond_28a

    const-string v30, "ipoe"

    move-object/from16 v0, v30

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v30

    if-eqz v30, :cond_28a

    .line 410
    const-string v30, "NetworkTools"

    const-string v31, "netSwitch &&"

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 411
    move-object/from16 v0, p0

    invoke-static {v0, v9, v8}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->startIPoE(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_28a

    .line 422
    :cond_394
    const-string v30, "NetworkTools"

    const-string v31, "SetStbConfig() send socket message failed."

    const/16 v32, 0x0

    move/from16 v0, v32

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v32, v0

    invoke-static/range {v30 .. v32}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3a3
    .catch Ljava/io/IOException; {:try_start_2b8 .. :try_end_3a3} :catch_d7
    .catchall {:try_start_2b8 .. :try_end_3a3} :catchall_208

    goto/16 :goto_2ab

    .line 429
    :catch_3a5
    move-exception v5

    .line 430
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_20c

    .line 429
    :catch_3ab
    move-exception v5

    goto/16 :goto_2b1
.end method

.method private static startDHCP(Landroid/content/Context;)V
    .registers 8
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 634
    new-instance v1, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    .line 636
    .local v1, "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    const-string v2, "eth0"

    invoke-virtual {v1, v2}, Landroid/provider/fhagent/network/PPPoEManagerImpl;->disconnect(Ljava/lang/String;)V

    .line 637
    sget-object v2, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v3, "eth0"

    invoke-virtual {v2, v3}, Landroid/provider/fhagent/network/EthernetManagerImpl;->isLinkUp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    .line 638
    const-string v2, "NetworkTools"

    const-string v3, "connect clicked ..........."

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 639
    sget-object v2, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    invoke-virtual {v2}, Landroid/provider/fhagent/network/EthernetManagerImpl;->startDHCP()V

    .line 641
    :cond_24
    const/4 v2, 0x5

    new-array v0, v2, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v0, v5

    const/4 v2, 0x1

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, ""

    aput-object v3, v0, v2

    .line 642
    .local v0, "ipInfo":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "2"

    invoke-static {v2, v3, v6, v6, v0}, Lcom/fiberhome/tools/NetUtils;->saveNetworkInfo(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 643
    return-void
.end method

.method private static startIPoE(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "ipoeUser"  # Ljava/lang/String;
    .param p2, "ipoePass"  # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 671
    new-instance v1, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    .line 672
    .local v1, "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    const-string v2, "NetworkTools"

    const-string v3, "startIPoE"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 673
    sget-object v2, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v3, "eth0"

    invoke-virtual {v2, v3}, Landroid/provider/fhagent/network/EthernetManagerImpl;->isLinkUp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 674
    const-string v2, "NetworkTools"

    const-string v3, "startIPoE"

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 675
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;

    invoke-direct {v3, v1, p1, p2}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools$1;-><init>(Landroid/provider/fhagent/network/PPPoEManagerImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 683
    :cond_2f
    const/4 v2, 0x5

    new-array v0, v2, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v0, v5

    const/4 v2, 0x1

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, ""

    aput-object v3, v0, v2

    .line 685
    .local v0, "ipInfo":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "4"

    invoke-static {v2, v3, p1, p2, v0}, Lcom/fiberhome/tools/NetUtils;->saveNetworkInfo(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 687
    return-void
.end method

.method private static startLAN(Landroid/content/Context;Landroid/net/DhcpInfo;[Ljava/lang/String;)V
    .registers 8
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "mDhcpInfo"  # Landroid/net/DhcpInfo;
    .param p2, "ipInfo"  # [Ljava/lang/String;

    .prologue
    const/4 v4, 0x0

    .line 657
    new-instance v0, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    .line 658
    .local v0, "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    const-string v1, "eth0"

    invoke-virtual {v0, v1}, Landroid/provider/fhagent/network/PPPoEManagerImpl;->disconnect(Ljava/lang/String;)V

    .line 661
    sget-object v1, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v2, "eth0"

    invoke-virtual {v1, v2}, Landroid/provider/fhagent/network/EthernetManagerImpl;->isLinkUp(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 663
    const-string v1, "NetworkTools"

    const-string v2, "startLAN  mEthManager.setEthernetMode"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 664
    sget-object v1, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v2, "manual"

    invoke-virtual {v1, v2, p1}, Landroid/provider/fhagent/network/EthernetManagerImpl;->setEthernetMode(Ljava/lang/String;Landroid/net/DhcpInfo;)V

    .line 667
    :cond_26
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "3"

    invoke-static {v1, v2, v4, v4, p2}, Lcom/fiberhome/tools/NetUtils;->saveNetworkInfo(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 668
    return-void
.end method

.method private static startPPPoE(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "pppoeUser"  # Ljava/lang/String;
    .param p2, "pppoePSD"  # Ljava/lang/String;

    .prologue
    .line 646
    new-instance v1, Landroid/provider/fhagent/network/PPPoEManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/network/PPPoEManagerImpl;-><init>(Landroid/content/Context;)V

    .line 647
    .local v1, "mPppoeManager":Landroid/provider/fhagent/network/PPPoEManagerImpl;
    sget-object v2, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->mEthManager:Landroid/provider/fhagent/network/EthernetManagerImpl;

    const-string v3, "eth0"

    invoke-virtual {v2, v3}, Landroid/provider/fhagent/network/EthernetManagerImpl;->isLinkUp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 648
    const-string v2, "eth0"

    invoke-virtual {v1, p1, p2, v2}, Landroid/provider/fhagent/network/PPPoEManagerImpl;->connect(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    :cond_14
    const/4 v2, 0x5

    new-array v0, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x2

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x3

    const-string v3, ""

    aput-object v3, v0, v2

    const/4 v2, 0x4

    const-string v3, ""

    aput-object v3, v0, v2

    .line 652
    .local v0, "ipInfo":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "1"

    invoke-static {v2, v3, p1, p2, v0}, Lcom/fiberhome/tools/NetUtils;->saveNetworkInfo(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 654
    return-void
.end method
