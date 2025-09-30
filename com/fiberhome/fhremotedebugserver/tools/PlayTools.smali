.class public Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;
.super Ljava/lang/Object;
.source "PlayTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 54
    const-string v0, "STBRemoteServer"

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

    .line 55
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 56
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 57
    const-string v0, "STBRemoteServer"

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

    .line 58
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 59
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 60
    return-void
.end method

.method public static getPlayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 17
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 24
    const-string v5, ""

    .line 25
    .local v5, "msgBuf":Ljava/lang/String;
    const/4 v6, 0x0

    .line 26
    .local v6, "msgLen":I
    const/4 v1, 0x0

    .line 27
    .local v1, "cmdId":I
    const/4 v8, 0x0

    .line 28
    .local v8, "ret":Z
    const/4 v9, 0x0

    .line 29
    .local v9, "strB":Ljava/lang/StringBuffer;
    new-instance v9, Ljava/lang/StringBuffer;

    .end local v9  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v9}, Ljava/lang/StringBuffer;-><init>()V

    .line 30
    .restart local v9  # "strB":Ljava/lang/StringBuffer;
    const-string v11, "\n"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 32
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedOutput(Landroid/content/Context;)I

    move-result v7

    .line 33
    .local v7, "ouput":I
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedHDR(Landroid/content/Context;)I

    move-result v4

    .line 34
    .local v4, "hdr":I
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedTransport(Landroid/content/Context;)I

    move-result v10

    .line 35
    .local v10, "transport":I
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedArq(Landroid/content/Context;)I

    move-result v0

    .line 36
    .local v0, "arq":I
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedFec(Landroid/content/Context;)I

    move-result v3

    .line 37
    .local v3, "fec":I
    invoke-static {p0}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getSelectedFCC(Landroid/content/Context;)I

    move-result v2

    .line 39
    .local v2, "fcc":I
    const-string v11, "play.ouput"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string v11, "play.hdr"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    const-string v11, "play.transport"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    const-string v11, "play.arq"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    const-string v11, "play.fec"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    const-string v11, "play.fcc"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ""

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v11, v12}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->buildPlayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    const/16 v1, 0x116

    .line 47
    invoke-virtual {v9}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    .line 48
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    .line 49
    const-string v11, "tt"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "msgBuf "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    invoke-static {p1, v1, v5, v6}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 51
    return-void
.end method

.method private static getSelectedArq(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 84
    new-instance v1, Landroid/provider/fhagent/VideoQualityManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/VideoQualityManagerImpl;-><init>(Landroid/content/Context;)V

    .line 85
    .local v1, "mVideoQualityManagerImpl":Landroid/provider/fhagent/VideoQualityManagerImpl;
    invoke-virtual {v1}, Landroid/provider/fhagent/VideoQualityManagerImpl;->isArqOpen()Z

    move-result v0

    .line 86
    .local v0, "isArqOpen":Z
    if-eqz v0, :cond_d

    .line 87
    const/4 v2, 0x1

    .line 89
    :goto_c
    return v2

    :cond_d
    const/4 v2, 0x0

    goto :goto_c
.end method

.method private static getSelectedFCC(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 64
    new-instance v1, Landroid/provider/fhagent/VideoQualityManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/VideoQualityManagerImpl;-><init>(Landroid/content/Context;)V

    .line 65
    .local v1, "mVideoQualityManagerImpl":Landroid/provider/fhagent/VideoQualityManagerImpl;
    invoke-virtual {v1}, Landroid/provider/fhagent/VideoQualityManagerImpl;->isFCCOpen()Z

    move-result v0

    .line 66
    .local v0, "isFCCOpen":Z
    if-eqz v0, :cond_d

    .line 67
    const/4 v2, 0x1

    .line 69
    :goto_c
    return v2

    :cond_d
    const/4 v2, 0x0

    goto :goto_c
.end method

.method private static getSelectedFec(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 74
    new-instance v1, Landroid/provider/fhagent/VideoQualityManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/VideoQualityManagerImpl;-><init>(Landroid/content/Context;)V

    .line 75
    .local v1, "mVideoQualityManagerImpl":Landroid/provider/fhagent/VideoQualityManagerImpl;
    invoke-virtual {v1}, Landroid/provider/fhagent/VideoQualityManagerImpl;->isFECOpen()Z

    move-result v0

    .line 76
    .local v0, "isFECOpen":Z
    if-eqz v0, :cond_d

    .line 77
    const/4 v2, 0x1

    .line 79
    :goto_c
    return v2

    :cond_d
    const/4 v2, 0x0

    goto :goto_c
.end method

.method private static getSelectedHDR(Landroid/content/Context;)I
    .registers 3
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 106
    new-instance v0, Landroid/provider/fhagent/DisplayManagerImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 107
    .local v0, "displayManager":Landroid/provider/fhagent/DisplayManagerImpl;
    invoke-virtual {v0}, Landroid/provider/fhagent/DisplayManagerImpl;->getHdr()I

    move-result v1

    .line 108
    .local v1, "hdrmode":I
    return v1
.end method

.method private static getSelectedOutput(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 100
    new-instance v0, Landroid/provider/fhagent/AudioServiceImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/AudioServiceImpl;-><init>(Landroid/content/Context;)V

    .line 101
    .local v0, "mAOService":Landroid/provider/fhagent/AudioServiceImpl;
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/provider/fhagent/AudioServiceImpl;->getAudioOutput(I)I

    move-result v1

    .line 102
    .local v1, "srentry":I
    return v1
.end method

.method private static getSelectedTransport(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 94
    new-instance v0, Landroid/provider/fhagent/VideoQualityManagerImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/VideoQualityManagerImpl;-><init>(Landroid/content/Context;)V

    .line 95
    .local v0, "mVideoQualityManagerImpl":Landroid/provider/fhagent/VideoQualityManagerImpl;
    invoke-virtual {v0}, Landroid/provider/fhagent/VideoQualityManagerImpl;->getTransportType()I

    move-result v1

    .line 96
    .local v1, "transportType":I
    add-int/lit8 v2, v1, -0x1

    return v2
.end method

.method public static setPlayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 25
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 112
    const/4 v7, 0x0

    .line 113
    .local v7, "line":Ljava/lang/String;
    const/4 v11, 0x0

    .line 114
    .local v11, "paramName":Ljava/lang/String;
    const/4 v12, 0x0

    .line 115
    .local v12, "paramVal":Ljava/lang/String;
    const/16 v17, 0x0

    .line 116
    .local v17, "trimLine":Ljava/lang/String;
    const/4 v10, 0x0

    .line 117
    .local v10, "msgLen":I
    const/4 v3, 0x0

    .line 118
    .local v3, "cmdId":I
    const/4 v13, 0x0

    .line 119
    .local v13, "pos":I
    const/16 v16, 0x0

    .line 120
    .local v16, "ret":Z
    const-string v19, "STBRemoteServer"

    const-string v20, "SetStbConfig() Function in."

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    invoke-static/range {v19 .. v21}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 121
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v19

    move-object/from16 v0, v19

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 122
    .local v6, "input":Ljava/io/InputStream;
    new-instance v15, Ljava/io/BufferedReader;

    new-instance v19, Ljava/io/InputStreamReader;

    move-object/from16 v0, v19

    invoke-direct {v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v19

    invoke-direct {v15, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 123
    .local v15, "reader":Ljava/io/BufferedReader;
    new-instance v4, Landroid/provider/fhagent/DisplayManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 124
    .local v4, "displayManager":Landroid/provider/fhagent/DisplayManagerImpl;
    new-instance v8, Landroid/provider/fhagent/AudioServiceImpl;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/provider/fhagent/AudioServiceImpl;-><init>(Landroid/content/Context;)V

    .line 125
    .local v8, "mAOService":Landroid/provider/fhagent/AudioServiceImpl;
    new-instance v18, Landroid/provider/fhagent/VideoQualityManagerImpl;

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Landroid/provider/fhagent/VideoQualityManagerImpl;-><init>(Landroid/content/Context;)V

    .line 127
    .local v18, "vedioManager":Landroid/provider/fhagent/VideoQualityManagerImpl;
    :cond_49
    :goto_49
    :try_start_49
    invoke-virtual {v15}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1f3

    .line 128
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    .line 129
    const-string v19, "#"

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-nez v19, :cond_49

    .line 130
    const-string v19, "="

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    .line 131
    const/16 v19, -0x1

    move/from16 v0, v19

    if-eq v13, v0, :cond_49

    .line 134
    const/16 v19, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v19

    invoke-virtual {v0, v1, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 135
    add-int/lit8 v19, v13, 0x1

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v20

    move-object/from16 v0, v17

    move/from16 v1, v19

    move/from16 v2, v20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 136
    const-string v19, "STBRemoteServer"

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "setPlayConfig, Name: "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    const-string v21, ", Value: "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    invoke-static/range {v19 .. v21}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 138
    if-eqz v11, :cond_bf

    if-nez v12, :cond_d8

    .line 139
    :cond_bf
    const-string v19, "STBRemoteServer"

    const-string v20, "setPlayConfig(),parameter error!"

    const/16 v21, 0x0

    move/from16 v0, v21

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v21, v0

    invoke-static/range {v19 .. v21}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_ce
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_ce} :catch_d0
    .catchall {:try_start_49 .. :try_end_ce} :catchall_1db

    goto/16 :goto_49

    .line 186
    :catch_d0
    move-exception v5

    .line 187
    .local v5, "e":Ljava/io/IOException;
    :try_start_d1
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_1db

    .line 190
    :try_start_d4
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_d7
    .catch Ljava/io/IOException; {:try_start_d4 .. :try_end_d7} :catch_20d

    .line 195
    .end local v5  # "e":Ljava/io/IOException;
    :goto_d7
    return-void

    .line 143
    :cond_d8
    :try_start_d8
    const-string v19, "play.ouput"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_100

    .line 144
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v19

    const v20, 0x7f040001

    invoke-virtual/range {v19 .. v20}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v14

    .line 145
    .local v14, "ratiosValue":[Ljava/lang/String;
    const/16 v19, 0x1

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v20

    aget-object v20, v14, v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v20

    move/from16 v0, v19

    move/from16 v1, v20

    invoke-virtual {v8, v0, v1}, Landroid/provider/fhagent/AudioServiceImpl;->setAudioOutput(II)I

    .line 147
    .end local v14  # "ratiosValue":[Ljava/lang/String;
    :cond_100
    const-string v19, "play.hdr"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_113

    .line 148
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    move/from16 v0, v19

    invoke-virtual {v4, v0}, Landroid/provider/fhagent/DisplayManagerImpl;->setHdr(I)V

    .line 151
    :cond_113
    const-string v19, "play.transport"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_140

    .line 152
    const-string v19, "tt"

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "vedio_manager.setTransportType paramName "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v19

    add-int/lit8 v19, v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->setTransportType(I)V

    .line 155
    :cond_140
    const-string v19, "play.arq"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_173

    .line 156
    const-string v19, "tt"

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "vedio_manager.enableArq "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    const-string v19, "1"

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_1e0

    .line 158
    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableArq(Z)V

    .line 163
    :cond_173
    :goto_173
    const-string v19, "play.fec"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_1a6

    .line 164
    const-string v19, "tt"

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "vedio_manager.enableFEC "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    const-string v19, "1"

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_1e6

    .line 166
    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableFEC(Z)V

    .line 171
    :cond_1a6
    :goto_1a6
    const-string v19, "play.fcc"

    move-object/from16 v0, v19

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_49

    .line 172
    const-string v19, "tt"

    new-instance v20, Ljava/lang/StringBuilder;

    invoke-direct/range {v20 .. v20}, Ljava/lang/StringBuilder;-><init>()V

    const-string v21, "vedio_manager.enableFCC "

    invoke-virtual/range {v20 .. v21}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v20

    invoke-static/range {v19 .. v20}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    const-string v19, "1"

    move-object/from16 v0, v19

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_1ec

    .line 174
    const/16 v19, 0x1

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableFCC(Z)V
    :try_end_1d9
    .catch Ljava/io/IOException; {:try_start_d8 .. :try_end_1d9} :catch_d0
    .catchall {:try_start_d8 .. :try_end_1d9} :catchall_1db

    goto/16 :goto_49

    .line 189
    :catchall_1db
    move-exception v19

    .line 190
    :try_start_1dc
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_1df
    .catch Ljava/io/IOException; {:try_start_1dc .. :try_end_1df} :catch_208

    .line 189
    :goto_1df
    throw v19

    .line 160
    :cond_1e0
    const/16 v19, 0x0

    :try_start_1e2
    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableArq(Z)V

    goto :goto_173

    .line 168
    :cond_1e6
    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableFEC(Z)V

    goto :goto_1a6

    .line 176
    :cond_1ec
    const/16 v19, 0x0

    invoke-virtual/range {v18 .. v19}, Landroid/provider/fhagent/VideoQualityManagerImpl;->enableFCC(Z)V

    goto/16 :goto_49

    .line 182
    :cond_1f3
    const/16 v3, 0x115

    .line 183
    const-string v9, ""

    .line 184
    .local v9, "msgBuf":Ljava/lang/String;
    const/4 v10, 0x0

    .line 185
    move-object/from16 v0, p1

    invoke-static {v0, v3, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_1fd
    .catch Ljava/io/IOException; {:try_start_1e2 .. :try_end_1fd} :catch_d0
    .catchall {:try_start_1e2 .. :try_end_1fd} :catchall_1db

    .line 190
    :try_start_1fd
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_200
    .catch Ljava/io/IOException; {:try_start_1fd .. :try_end_200} :catch_202

    goto/16 :goto_d7

    .line 191
    :catch_202
    move-exception v5

    .line 192
    .end local v9  # "msgBuf":Ljava/lang/String;
    .restart local v5  # "e":Ljava/io/IOException;
    :goto_203
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_d7

    .line 191
    .end local v5  # "e":Ljava/io/IOException;
    :catch_208
    move-exception v5

    .line 192
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1df

    .line 191
    :catch_20d
    move-exception v5

    goto :goto_203
.end method
