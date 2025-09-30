.class public Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;
.super Ljava/lang/Object;
.source "ConfigureTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 233
    const-string v0, "ConfigureUtils"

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

    .line 234
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 235
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 236
    const-string v0, "ConfigureUtils"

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

    .line 237
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 238
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 239
    return-void
.end method

.method public static factoryReset(Landroid/content/Context;Ljava/net/Socket;)V
    .registers 5
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 62
    const/16 v0, 0x104

    .line 63
    .local v0, "cmdId":I
    const/4 v1, 0x1

    invoke-static {p0, v1}, Landroid/provider/fhagent/FactoryReset;->masterClear(Landroid/content/Context;Z)V

    .line 65
    const-string v1, ""

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 66
    return-void
.end method

.method public static getDebugFile(Ljava/net/Socket;)V
    .registers 1
    .param p0, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 342
    return-void
.end method

.method public static getSTBConfig(Landroid/content/Context;Ljava/net/Socket;)V
    .registers 29
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "client"  # Ljava/net/Socket;

    .prologue
    .line 174
    const-string v23, "tt"

    const-string v24, "getSTBConfig"

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    new-instance v19, Ljava/lang/StringBuffer;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuffer;-><init>()V

    .line 176
    .local v19, "strB":Ljava/lang/StringBuffer;
    const-string v23, "\n"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 177
    new-instance v12, Landroid/provider/fhagent/InformationManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v12, v0}, Landroid/provider/fhagent/InformationManagerImpl;-><init>(Landroid/content/Context;)V

    .line 178
    .local v12, "mInformationManagerImpl":Landroid/provider/fhagent/InformationManagerImpl;
    const-string v23, "Fiberhome"

    move-object/from16 v0, v23

    invoke-virtual {v12, v0}, Landroid/provider/fhagent/InformationManagerImpl;->getManufacturer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 179
    .local v10, "deviceVender":Ljava/lang/String;
    const-string v23, "ro.product.hardware.version"

    const-string v24, ""

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 180
    .local v22, "versionHardware":Ljava/lang/String;
    invoke-static/range {v22 .. v22}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v23

    if-eqz v23, :cond_36

    .line 181
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getHardwareVersion()Ljava/lang/String;

    move-result-object v22

    .line 184
    :cond_36
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getSoftwareVersion()Ljava/lang/String;

    move-result-object v21

    .line 185
    .local v21, "versionCurrsoftware":Ljava/lang/String;
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getEthMac()Ljava/lang/String;

    move-result-object v15

    .line 186
    .local v15, "networkLanMac":Ljava/lang/String;
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getStbid()Ljava/lang/String;

    move-result-object v9

    .line 187
    .local v9, "deviceStbid":Ljava/lang/String;
    const-string v23, "ro.product.chiptype"

    const-string v24, ""

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 188
    .local v8, "cpu":Ljava/lang/String;
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getRamSize()Ljava/lang/String;

    move-result-object v16

    .line 189
    .local v16, "ram":Ljava/lang/String;
    invoke-virtual {v12}, Landroid/provider/fhagent/InformationManagerImpl;->getFlashSize()Ljava/lang/String;

    move-result-object v11

    .line 191
    .local v11, "flash":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "server.epgtype"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 193
    .local v18, "serverEpgtype":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "business.username"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 195
    .local v6, "businessUsername":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "business.password"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 197
    .local v5, "businessPassword":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "business.authinfo"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 199
    .local v3, "businessAuthinfo":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "business.bakAuthAddr"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 201
    .local v4, "businessBakAuthAddr":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "system.updateurl"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 203
    .local v20, "systemUpdateurl":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v23

    sget-object v24, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v25, "server.epgaddr"

    const-string v26, ""

    invoke-static/range {v23 .. v26}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 206
    .local v17, "serverEpgaddr":Ljava/lang/String;
    const-string v23, "device.vender"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v10}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    const-string v23, "version.hardware"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v22

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v23, "version.currsoftware"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v21

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    const-string v23, "network.lan.mac"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v15}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    const-string v23, "device.stbid"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v9}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    const-string v23, "cpu"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v8}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    const-string v23, "ram"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v16

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const-string v23, "flash"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v11}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    const-string v23, "server.epgtype"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v18

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v23, "business.username"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v6}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    const-string v23, "business.password"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v5}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v23, "business.authinfo"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v3}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string v23, "business.bakAuthAddr"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-static {v0, v1, v4}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string v23, "system.updateurl"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v20

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    const-string v23, "server.epgaddr"

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move-object/from16 v2, v17

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->buildCfgParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v13

    .line 223
    .local v13, "msgBuf":Ljava/lang/String;
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    .line 224
    .local v14, "msgLen":I
    const/16 v7, 0x102

    .line 225
    .local v7, "cmdId":I
    const-string v23, "ConfigureUtils"

    const-string v24, "GetStbConfig() function in."

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 226
    const-string v23, "ConfigureUtils"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "GetStbConfig() cmdId = "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 227
    const-string v23, "ConfigureUtils"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "GetStbConfig() message = "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 228
    const-string v23, "ConfigureUtils"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "GetStbConfig() msgLen = "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 229
    move-object/from16 v0, p1

    invoke-static {v0, v7, v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 230
    return-void
.end method

.method public static setSTBConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 16
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    const/4 v12, 0x0

    .line 69
    const-string v9, "tt"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "setSTBConfig(), m_msgBuf: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    const/4 v3, 0x0

    .line 71
    .local v3, "line":Ljava/lang/String;
    const/4 v0, 0x0

    .line 72
    .local v0, "cmdId":I
    const-string v9, "ConfigureUtils"

    const-string v10, "<setSTBConfig> Function in."

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    invoke-direct {v2, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 74
    .local v2, "inStream":Ljava/io/InputStream;
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-direct {v9, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 76
    .local v7, "reader":Ljava/io/BufferedReader;
    :cond_37
    :goto_37
    :try_start_37
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_13b

    .line 77
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 78
    .local v8, "trimLine":Ljava/lang/String;
    const-string v9, "#"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_37

    .line 79
    const-string v9, "="

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 80
    .local v6, "pos":I
    const/4 v9, -0x1

    if-eq v6, v9, :cond_37

    .line 83
    const/4 v9, 0x0

    invoke-virtual {v8, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 84
    .local v4, "paramName":Ljava/lang/String;
    add-int/lit8 v9, v6, 0x1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 85
    .local v5, "paramVal":Ljava/lang/String;
    const-string v9, "ConfigureUtils"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "SetStbConfig(), Name: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", Value: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    if-eqz v4, :cond_8e

    if-nez v5, :cond_a8

    .line 88
    :cond_8e
    const-string v9, "ConfigureUtils"

    const-string v10, "setDisplayConfig(),parameter error!"

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_98} :catch_99
    .catchall {:try_start_37 .. :try_end_98} :catchall_12f

    goto :goto_37

    .line 132
    .end local v4  # "paramName":Ljava/lang/String;
    .end local v5  # "paramVal":Ljava/lang/String;
    .end local v6  # "pos":I
    .end local v8  # "trimLine":Ljava/lang/String;
    :catch_99
    move-exception v1

    .line 133
    .local v1, "e":Ljava/io/IOException;
    :try_start_9a
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9d
    .catchall {:try_start_9a .. :try_end_9d} :catchall_12f

    .line 135
    if-eqz v7, :cond_a2

    .line 137
    :try_start_9f
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_a2
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_a2} :catch_15f

    .line 142
    :cond_a2
    :goto_a2
    if-eqz v2, :cond_a7

    .line 144
    :try_start_a4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_a4 .. :try_end_a7} :catch_165

    .line 150
    .end local v1  # "e":Ljava/io/IOException;
    :cond_a7
    :goto_a7
    return-void

    .line 91
    .restart local v4  # "paramName":Ljava/lang/String;
    .restart local v5  # "paramVal":Ljava/lang/String;
    .restart local v6  # "pos":I
    .restart local v8  # "trimLine":Ljava/lang/String;
    :cond_a8
    :try_start_a8
    const-string v9, "server.epgtype"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_bb

    .line 92
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "server.epgtype"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :cond_bb
    const-string v9, "business.username"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ce

    .line 97
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "business.username"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    :cond_ce
    const-string v9, "business.password"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e1

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "business.password"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    :cond_e1
    const-string v9, "business.authinfo"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f4

    .line 109
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "business.authinfo"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_f4
    const-string v9, "business.bakAuthAddr"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_107

    .line 115
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "business.bakAuthAddr"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    :cond_107
    const-string v9, "system.updateurl"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11a

    .line 120
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "system.updateurl"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :cond_11a
    const-string v9, "server.epgaddr"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_37

    .line 124
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v11, "server.epgaddr"

    invoke-static {v9, v10, v11, v5}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12d
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_12d} :catch_99
    .catchall {:try_start_a8 .. :try_end_12d} :catchall_12f

    goto/16 :goto_37

    .line 135
    .end local v4  # "paramName":Ljava/lang/String;
    .end local v5  # "paramVal":Ljava/lang/String;
    .end local v6  # "pos":I
    .end local v8  # "trimLine":Ljava/lang/String;
    :catchall_12f
    move-exception v9

    if-eqz v7, :cond_135

    .line 137
    :try_start_132
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_135
    .catch Ljava/io/IOException; {:try_start_132 .. :try_end_135} :catch_155

    .line 142
    :cond_135
    :goto_135
    if-eqz v2, :cond_13a

    .line 144
    :try_start_137
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_13a
    .catch Ljava/io/IOException; {:try_start_137 .. :try_end_13a} :catch_15a

    .line 135
    :cond_13a
    :goto_13a
    throw v9

    .line 130
    :cond_13b
    const/16 v0, 0x101

    .line 131
    :try_start_13d
    const-string v9, ""

    const/4 v10, 0x0

    invoke-static {p1, v0, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_143
    .catch Ljava/io/IOException; {:try_start_13d .. :try_end_143} :catch_99
    .catchall {:try_start_13d .. :try_end_143} :catchall_12f

    .line 135
    if-eqz v7, :cond_148

    .line 137
    :try_start_145
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_148
    .catch Ljava/io/IOException; {:try_start_145 .. :try_end_148} :catch_167

    .line 142
    :cond_148
    :goto_148
    if-eqz v2, :cond_a7

    .line 144
    :try_start_14a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_14d
    .catch Ljava/io/IOException; {:try_start_14a .. :try_end_14d} :catch_14f

    goto/16 :goto_a7

    .line 145
    :catch_14f
    move-exception v1

    .line 146
    .restart local v1  # "e":Ljava/io/IOException;
    :goto_150
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_a7

    .line 138
    .end local v1  # "e":Ljava/io/IOException;
    :catch_155
    move-exception v1

    .line 139
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_135

    .line 145
    .end local v1  # "e":Ljava/io/IOException;
    :catch_15a
    move-exception v1

    .line 146
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_13a

    .line 138
    :catch_15f
    move-exception v1

    .line 139
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_a2

    .line 145
    :catch_165
    move-exception v1

    goto :goto_150

    .line 138
    .end local v1  # "e":Ljava/io/IOException;
    :catch_167
    move-exception v1

    .line 139
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_148
.end method
