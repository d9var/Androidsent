.class public Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;
.super Ljava/lang/Object;
.source "TR069Tools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 167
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

    .line 168
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 169
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 170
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

    .line 171
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 172
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 173
    return-void
.end method

.method public static getTR069Config(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 22
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 30
    const-string v9, ""

    .line 31
    .local v9, "msgBuf":Ljava/lang/String;
    const/4 v10, 0x0

    .line 32
    .local v10, "msgLen":I
    const/4 v3, 0x0

    .line 33
    .local v3, "cmdId":I
    const/4 v13, 0x0

    .line 34
    .local v13, "ret":Z
    const/4 v14, 0x0

    .line 35
    .local v14, "strB":Ljava/lang/StringBuffer;
    new-instance v14, Ljava/lang/StringBuffer;

    .end local v14  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    .line 36
    .restart local v14  # "strB":Ljava/lang/StringBuffer;
    const-string v15, "\n"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 38
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "server.managementdomain"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 40
    .local v7, "managementdomain":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "server.managementdomainbackup"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 42
    .local v8, "managementdomainbackup":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->STBCONFIG_URI:Landroid/net/Uri;

    const-string v17, "tr069.periodicenable"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 44
    .local v11, "periodicenable":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->STBCONFIG_URI:Landroid/net/Uri;

    const-string v17, "tr069.periodicinterval"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 46
    .local v12, "periodicinterval":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "tr069.ace_username"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 48
    .local v2, "aceUsername":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "tr069.ace_password"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 50
    .local v1, "acePassword":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "tr069.cpe_username"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 52
    .local v5, "cpeUsername":Ljava/lang/String;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v15

    sget-object v16, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v17, "tr069.cpe_password"

    const/16 v18, 0x0

    invoke-static/range {v15 .. v18}, Landroid/provider/fhagent/StbConfigUtil;->getValue(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 55
    .local v4, "cpePassword":Ljava/lang/String;
    const/4 v6, 0x0

    .line 56
    .local v6, "k":I
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_8f

    .line 57
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 59
    :cond_8f
    const/4 v15, 0x1

    if-ne v6, v15, :cond_cc

    .line 60
    const-string v11, "1"

    .line 65
    :goto_94
    const-string v15, "server.managementdomain"

    invoke-static {v14, v15, v7}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v15, "server.managementdomainbackup"

    invoke-static {v14, v15, v8}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v15, "tr069.periodicenable"

    invoke-static {v14, v15, v11}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v15, "tr069.periodicinterval"

    invoke-static {v14, v15, v12}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v15, "tr069.ace_username"

    invoke-static {v14, v15, v2}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v15, "tr069.ace_password"

    invoke-static {v14, v15, v1}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v15, "tr069.cpe_username"

    invoke-static {v14, v15, v5}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v15, "tr069.cpe_password"

    invoke-static {v14, v15, v4}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->buildTR069ParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const/16 v3, 0x122

    .line 75
    invoke-virtual {v14}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    .line 76
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    .line 77
    move-object/from16 v0, p1

    invoke-static {v0, v3, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 78
    return-void

    .line 62
    :cond_cc
    const-string v11, "0"

    goto :goto_94
.end method

.method public static setTR069Config(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 23
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 82
    const/4 v8, 0x0

    .line 83
    .local v8, "line":Ljava/lang/String;
    const/4 v11, 0x0

    .line 84
    .local v11, "paramName":Ljava/lang/String;
    const/4 v12, 0x0

    .line 85
    .local v12, "paramVal":Ljava/lang/String;
    const/16 v16, 0x0

    .line 86
    .local v16, "trimLine":Ljava/lang/String;
    const/4 v10, 0x0

    .line 87
    .local v10, "msgLen":I
    const/4 v3, 0x0

    .line 88
    .local v3, "cmdId":I
    const/4 v13, 0x0

    .line 89
    .local v13, "pos":I
    const/4 v15, 0x0

    .line 90
    .local v15, "ret":Z
    const-string v17, "STBRemoteServer"

    const-string v18, "setTR069Config() Function in."

    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 91
    new-instance v5, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v17

    move-object/from16 v0, v17

    invoke-direct {v5, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 92
    .local v5, "input":Ljava/io/InputStream;
    new-instance v14, Ljava/io/BufferedReader;

    new-instance v17, Ljava/io/InputStreamReader;

    move-object/from16 v0, v17

    invoke-direct {v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v17

    invoke-direct {v14, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 94
    .local v14, "reader":Ljava/io/BufferedReader;
    :cond_31
    :goto_31
    :try_start_31
    invoke-virtual {v14}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_190

    .line 95
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 96
    const-string v17, "#"

    invoke-virtual/range {v16 .. v17}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_31

    .line 97
    const-string v17, "="

    invoke-virtual/range {v16 .. v17}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v13

    .line 98
    const/16 v17, -0x1

    move/from16 v0, v17

    if-eq v13, v0, :cond_31

    .line 101
    const/16 v17, 0x0

    move-object/from16 v0, v16

    move/from16 v1, v17

    invoke-virtual {v0, v1, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 102
    add-int/lit8 v17, v13, 0x1

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v18

    invoke-virtual/range {v16 .. v18}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    .line 103
    const-string v17, "STBRemoteServer"

    new-instance v18, Ljava/lang/StringBuilder;

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    const-string v19, "setTR069Config, Name: "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, ", Value: "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 105
    if-eqz v11, :cond_99

    if-nez v12, :cond_b1

    .line 106
    :cond_99
    const-string v17, "STBRemoteServer"

    const-string v18, "setTR069Config(),parameter error!"

    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_a8} :catch_a9
    .catchall {:try_start_31 .. :try_end_a8} :catchall_18b

    goto :goto_31

    .line 154
    :catch_a9
    move-exception v4

    .line 155
    .local v4, "e":Ljava/io/IOException;
    :try_start_aa
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_18b

    .line 158
    :try_start_ad
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_b0} :catch_1cc

    .line 163
    .end local v4  # "e":Ljava/io/IOException;
    :goto_b0
    return-void

    .line 110
    :cond_b1
    :try_start_b1
    const-string v17, "server.managementdomain"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_cc

    .line 111
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "server.managementdomain"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    :cond_cc
    const-string v17, "server.managementdomainbackup"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_e7

    .line 115
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "server.managementdomainbackup"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :cond_e7
    const-string v17, "tr069.periodicenable"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_102

    .line 119
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->STBCONFIG_URI:Landroid/net/Uri;

    const-string v19, "tr069.periodicenable"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :cond_102
    const-string v17, "tr069.periodicinterval"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_11d

    .line 123
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->STBCONFIG_URI:Landroid/net/Uri;

    const-string v19, "tr069.periodicinterval"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    :cond_11d
    const-string v17, "tr069.ace_username"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_138

    .line 127
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "tr069.ace_username"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    :cond_138
    const-string v17, "tr069.ace_password"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_153

    .line 131
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "tr069.ace_password"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    :cond_153
    const-string v17, "tr069.cpe_username"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_16e

    .line 135
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "tr069.cpe_username"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :cond_16e
    const-string v17, "tr069.cpe_password"

    move-object/from16 v0, v17

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_31

    .line 139
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v17

    sget-object v18, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v19, "tr069.cpe_password"

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    move-object/from16 v2, v19

    invoke-static {v0, v1, v2, v12}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I
    :try_end_189
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_189} :catch_a9
    .catchall {:try_start_b1 .. :try_end_189} :catchall_18b

    goto/16 :goto_31

    .line 157
    :catchall_18b
    move-exception v17

    .line 158
    :try_start_18c
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_18f
    .catch Ljava/io/IOException; {:try_start_18c .. :try_end_18f} :catch_1c7

    .line 157
    :goto_18f
    throw v17

    .line 144
    :cond_190
    :try_start_190
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6}, Landroid/content/Intent;-><init>()V

    .line 145
    .local v6, "intent":Landroid/content/Intent;
    const-string v17, "android.intent.action.BUSINESS_USER_CHANGED"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 146
    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 147
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    .line 148
    .local v7, "intent2":Landroid/content/Intent;
    const-string v17, "android.intent.action.BUSINESS_PASSWORD_CHANGED"

    move-object/from16 v0, v17

    invoke-virtual {v6, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    move-object/from16 v0, p0

    invoke-virtual {v0, v7}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 150
    const/16 v3, 0x121

    .line 151
    const-string v9, ""

    .line 152
    .local v9, "msgBuf":Ljava/lang/String;
    const/4 v10, 0x0

    .line 153
    move-object/from16 v0, p1

    invoke-static {v0, v3, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_1bc
    .catch Ljava/io/IOException; {:try_start_190 .. :try_end_1bc} :catch_a9
    .catchall {:try_start_190 .. :try_end_1bc} :catchall_18b

    .line 158
    :try_start_1bc
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_1bf
    .catch Ljava/io/IOException; {:try_start_1bc .. :try_end_1bf} :catch_1c1

    goto/16 :goto_b0

    .line 159
    :catch_1c1
    move-exception v4

    .line 160
    .end local v6  # "intent":Landroid/content/Intent;
    .end local v7  # "intent2":Landroid/content/Intent;
    .end local v9  # "msgBuf":Ljava/lang/String;
    .restart local v4  # "e":Ljava/io/IOException;
    :goto_1c2
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_b0

    .line 159
    .end local v4  # "e":Ljava/io/IOException;
    :catch_1c7
    move-exception v4

    .line 160
    .restart local v4  # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_18f

    .line 159
    :catch_1cc
    move-exception v4

    goto :goto_1c2
.end method
