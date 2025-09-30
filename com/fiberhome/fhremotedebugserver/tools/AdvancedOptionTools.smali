.class public Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;
.super Ljava/lang/Object;
.source "AdvancedOptionTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 179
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

    .line 180
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 181
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 182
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

    .line 183
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 184
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 185
    return-void
.end method

.method public static getAdvancedConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 22
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 35
    const-string v10, ""

    .line 36
    .local v10, "msgBuf":Ljava/lang/String;
    const/4 v11, 0x0

    .line 37
    .local v11, "msgLen":I
    const/4 v4, 0x0

    .line 38
    .local v4, "cmdId":I
    const/4 v14, 0x0

    .line 39
    .local v14, "ret":Z
    const/4 v15, 0x0

    .line 40
    .local v15, "strB":Ljava/lang/StringBuffer;
    new-instance v15, Ljava/lang/StringBuffer;

    .end local v15  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v15}, Ljava/lang/StringBuffer;-><init>()V

    .line 41
    .restart local v15  # "strB":Ljava/lang/StringBuffer;
    const-string v16, "\n"

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 43
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->getSelectedLanguage(Landroid/content/Context;)I

    move-result v7

    .line 44
    .local v7, "languageSelected":I
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->getSelectedInputMethod(Landroid/content/Context;)I

    move-result v5

    .line 46
    .local v5, "inputMethodSelected":I
    new-instance v8, Landroid/provider/fhagent/InformationManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v8, v0}, Landroid/provider/fhagent/InformationManagerImpl;-><init>(Landroid/content/Context;)V

    .line 47
    .local v8, "mInformationManagerImpl":Landroid/provider/fhagent/InformationManagerImpl;
    invoke-virtual {v8}, Landroid/provider/fhagent/InformationManagerImpl;->getRemoteVersion()Ljava/lang/String;

    move-result-object v13

    .line 48
    .local v13, "remoteontrol":Ljava/lang/String;
    invoke-virtual {v8}, Landroid/provider/fhagent/InformationManagerImpl;->getAndroidVersion()Ljava/lang/String;

    move-result-object v2

    .line 49
    .local v2, "androider":Ljava/lang/String;
    invoke-virtual {v8}, Landroid/provider/fhagent/InformationManagerImpl;->getKernelVersion()Ljava/lang/String;

    move-result-object v6

    .line 50
    .local v6, "kernelver":Ljava/lang/String;
    invoke-virtual {v8}, Landroid/provider/fhagent/InformationManagerImpl;->getBuildVersion()Ljava/lang/String;

    move-result-object v3

    .line 52
    .local v3, "buildver":Ljava/lang/String;
    new-instance v9, Landroid/provider/fhagent/TimeManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v9, v0}, Landroid/provider/fhagent/TimeManagerImpl;-><init>(Landroid/content/Context;)V

    .line 53
    .local v9, "mTimeManagerImpl":Landroid/provider/fhagent/TimeManagerImpl;
    invoke-virtual {v9}, Landroid/provider/fhagent/TimeManagerImpl;->getNtpAddress()Ljava/lang/String;

    move-result-object v12

    .line 55
    .local v12, "ntpServer":Ljava/lang/String;
    const-string v16, "persist.sys.start.adb"

    const-string v17, "0"

    invoke-static/range {v16 .. v17}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 57
    .local v1, "adb":I
    const-string v16, "advanced.lanuage"

    new-instance v17, Ljava/lang/StringBuilder;

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v17

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v15 .. v17}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v16, "advance.inputmethod"

    new-instance v17, Ljava/lang/StringBuilder;

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v17

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v15 .. v17}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v16, "advanced.remoteontrol"

    move-object/from16 v0, v16

    invoke-static {v15, v0, v13}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v16, "advanced.androidver"

    move-object/from16 v0, v16

    invoke-static {v15, v0, v2}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v16, "advanced.kernelver"

    move-object/from16 v0, v16

    invoke-static {v15, v0, v6}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v16, "advanced.buildver"

    move-object/from16 v0, v16

    invoke-static {v15, v0, v3}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v16, "advanced.ntpserver"

    move-object/from16 v0, v16

    invoke-static {v15, v0, v12}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v16, "advanced.adb"

    new-instance v17, Ljava/lang/StringBuilder;

    invoke-direct/range {v17 .. v17}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v17

    const-string v18, ""

    invoke-virtual/range {v17 .. v18}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    invoke-static/range {v15 .. v17}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->buildAdvancedParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const/16 v4, 0x118

    .line 67
    invoke-virtual {v15}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v10

    .line 68
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    .line 69
    move-object/from16 v0, p1

    invoke-static {v0, v4, v10, v11}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 70
    return-void
.end method

.method private static getSelectedInputMethod(Landroid/content/Context;)I
    .registers 7
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 73
    const-string v4, "input_method"

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodManager;

    .line 74
    .local v3, "mImManager":Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodManager;->getInputMethodList()Ljava/util/List;

    move-result-object v2

    .line 75
    .local v2, "mImList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string v5, "default_input_method"

    invoke-static {v4, v5}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    .local v0, "currentInputmethod":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_17
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_31

    .line 78
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodInfo;

    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 82
    .end local v1  # "i":I
    :goto_2d
    return v1

    .line 77
    .restart local v1  # "i":I
    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 82
    :cond_31
    const/4 v1, -0x1

    goto :goto_2d
.end method

.method private static getSelectedLanguage(Landroid/content/Context;)I
    .registers 6
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const/high16 v4, 0x7f040000

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 87
    .local v2, "mLanuages":[Ljava/lang/String;
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 88
    .local v1, "locale":Ljava/util/Locale;
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 89
    .local v0, "languages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    return v3
.end method

.method public static setAdvancedConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 29
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 93
    const/4 v8, 0x0

    .line 94
    .local v8, "line":Ljava/lang/String;
    const/16 v16, 0x0

    .line 95
    .local v16, "paramName":Ljava/lang/String;
    const/16 v17, 0x0

    .line 96
    .local v17, "paramVal":Ljava/lang/String;
    const/16 v21, 0x0

    .line 97
    .local v21, "trimLine":Ljava/lang/String;
    const/4 v15, 0x0

    .line 98
    .local v15, "msgLen":I
    const/4 v4, 0x0

    .line 99
    .local v4, "cmdId":I
    const/16 v18, 0x0

    .line 100
    .local v18, "pos":I
    const/16 v20, 0x0

    .line 101
    .local v20, "ret":Z
    const-string v23, "STBRemoteServer"

    const-string v24, "SetStbConfig() Function in."

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 102
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v23

    move-object/from16 v0, v23

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 103
    .local v6, "input":Ljava/io/InputStream;
    new-instance v19, Ljava/io/BufferedReader;

    new-instance v23, Ljava/io/InputStreamReader;

    move-object/from16 v0, v23

    invoke-direct {v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v19

    move-object/from16 v1, v23

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 105
    .local v19, "reader":Ljava/io/BufferedReader;
    :cond_37
    :goto_37
    :try_start_37
    invoke-virtual/range {v19 .. v19}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_203

    .line 106
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v21

    .line 107
    const-string v23, "#"

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_37

    .line 108
    const-string v23, "="

    move-object/from16 v0, v21

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v18

    .line 109
    const/16 v23, -0x1

    move/from16 v0, v18

    move/from16 v1, v23

    if-eq v0, v1, :cond_37

    .line 112
    const/16 v23, 0x0

    move-object/from16 v0, v21

    move/from16 v1, v23

    move/from16 v2, v18

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v16

    .line 113
    add-int/lit8 v23, v18, 0x1

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v24

    move-object/from16 v0, v21

    move/from16 v1, v23

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v17

    .line 114
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "setDisplayConfig, Name: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    const-string v25, ", Value: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    if-eqz v16, :cond_b5

    if-nez v17, :cond_ce

    .line 117
    :cond_b5
    const-string v23, "STBRemoteServer"

    const-string v24, "setDisplayConfig(),parameter error!"

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_c4
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_c4} :catch_c6
    .catchall {:try_start_37 .. :try_end_c4} :catchall_1c2

    goto/16 :goto_37

    .line 167
    :catch_c6
    move-exception v5

    .line 168
    .local v5, "e":Ljava/io/IOException;
    :try_start_c7
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_ca
    .catchall {:try_start_c7 .. :try_end_ca} :catchall_1c2

    .line 171
    :try_start_ca
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_cd
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_cd} :catch_21d

    .line 176
    .end local v5  # "e":Ljava/io/IOException;
    :goto_cd
    return-void

    .line 121
    :cond_ce
    :try_start_ce
    const-string v23, "advanced.lanuage"

    move-object/from16 v0, v23

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_104

    .line 122
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v23

    const/high16 v24, 0x7f040000

    invoke-virtual/range {v23 .. v24}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v12

    .line 123
    .local v12, "mLanuages":[Ljava/lang/String;
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v23

    aget-object v23, v12, v23

    const-string v24, "_"

    invoke-virtual/range {v23 .. v24}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 124
    .local v7, "language":[Ljava/lang/String;
    new-instance v9, Ljava/util/Locale;

    const/16 v23, 0x0

    aget-object v23, v7, v23

    const/16 v24, 0x1

    aget-object v24, v7, v24

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    invoke-direct {v9, v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    .local v9, "locale":Ljava/util/Locale;
    invoke-static {v9}, Lcom/android/internal/app/LocalePicker;->updateLocale(Ljava/util/Locale;)V

    .line 127
    .end local v7  # "language":[Ljava/lang/String;
    .end local v9  # "locale":Ljava/util/Locale;
    .end local v12  # "mLanuages":[Ljava/lang/String;
    :cond_104
    const-string v23, "advance.inputmethod"

    move-object/from16 v0, v23

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_13f

    .line 128
    const-string v23, "input_method"

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/inputmethod/InputMethodManager;

    .line 130
    .local v11, "mImManager":Landroid/view/inputmethod/InputMethodManager;
    invoke-virtual {v11}, Landroid/view/inputmethod/InputMethodManager;->getInputMethodList()Ljava/util/List;

    move-result-object v10

    .line 131
    .local v10, "mImList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v24

    const-string v25, "default_input_method"

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v23

    move/from16 v0, v23

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, Landroid/view/inputmethod/InputMethodInfo;

    invoke-virtual/range {v23 .. v23}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v24

    move-object/from16 v1, v25

    move-object/from16 v2, v23

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 134
    .end local v10  # "mImList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v11  # "mImManager":Landroid/view/inputmethod/InputMethodManager;
    :cond_13f
    const-string v23, "advanced.ntpserver"

    move-object/from16 v0, v23

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_159

    .line 135
    move-object/from16 v22, v17

    .line 136
    .local v22, "value":Ljava/lang/String;
    new-instance v13, Landroid/provider/fhagent/TimeManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v13, v0}, Landroid/provider/fhagent/TimeManagerImpl;-><init>(Landroid/content/Context;)V

    .line 137
    .local v13, "mTimeManagerImpl":Landroid/provider/fhagent/TimeManagerImpl;
    move-object/from16 v0, v22

    invoke-virtual {v13, v0}, Landroid/provider/fhagent/TimeManagerImpl;->setNtpAddress(Ljava/lang/String;)Z

    .line 139
    .end local v13  # "mTimeManagerImpl":Landroid/provider/fhagent/TimeManagerImpl;
    .end local v22  # "value":Ljava/lang/String;
    :cond_159
    const-string v23, "advanced.adb"

    move-object/from16 v0, v23

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_37

    .line 140
    move-object/from16 v22, v17

    .line 141
    .restart local v22  # "value":Ljava/lang/String;
    const-string v23, "persist.sys.start.adb"

    const-string v24, "0"

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 142
    .local v3, "adbSwitch":Ljava/lang/String;
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "adbSwitch  "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 143
    move-object/from16 v0, v22

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_37

    .line 144
    const-string v23, "1"

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_1c7

    .line 145
    const-string v23, "STBRemoteServer"

    const-string v24, "1.equals(adbSwitch)"

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    const-string v23, "persist.sys.start.adb"

    const-string v24, "0"

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    const-string v23, "ctl.start"

    const-string v24, "runnative:setprop sys.start.adb 0"

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1c0
    .catch Ljava/io/IOException; {:try_start_ce .. :try_end_1c0} :catch_c6
    .catchall {:try_start_ce .. :try_end_1c0} :catchall_1c2

    goto/16 :goto_37

    .line 170
    .end local v3  # "adbSwitch":Ljava/lang/String;
    .end local v22  # "value":Ljava/lang/String;
    :catchall_1c2
    move-exception v23

    .line 171
    :try_start_1c3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_1c6
    .catch Ljava/io/IOException; {:try_start_1c3 .. :try_end_1c6} :catch_218

    .line 170
    :goto_1c6
    throw v23

    .line 150
    .restart local v3  # "adbSwitch":Ljava/lang/String;
    .restart local v22  # "value":Ljava/lang/String;
    :cond_1c7
    :try_start_1c7
    const-string v23, "STBRemoteServer"

    const-string v24, "0.equals(adbSwitch)"

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    const-string v23, "persist.sys.start.adb"

    const-string v24, "1"

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    const-string v23, "ctl.start"

    const-string v24, "runnative:setprop sys.start.adb 1"

    invoke-static/range {v23 .. v24}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v23

    const-string v24, "sync"

    invoke-virtual/range {v23 .. v24}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    :try_end_1ed
    .catch Ljava/io/IOException; {:try_start_1c7 .. :try_end_1ed} :catch_1ef
    .catchall {:try_start_1c7 .. :try_end_1ed} :catchall_1c2

    goto/16 :goto_37

    .line 154
    :catch_1ef
    move-exception v5

    .line 155
    .restart local v5  # "e":Ljava/io/IOException;
    :try_start_1f0
    const-string v23, "STBRemoteServer"

    invoke-virtual {v5}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v24

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_37

    .line 163
    .end local v3  # "adbSwitch":Ljava/lang/String;
    .end local v5  # "e":Ljava/io/IOException;
    .end local v22  # "value":Ljava/lang/String;
    :cond_203
    const/16 v4, 0x117

    .line 164
    const-string v14, ""

    .line 165
    .local v14, "msgBuf":Ljava/lang/String;
    const/4 v15, 0x0

    .line 166
    move-object/from16 v0, p1

    invoke-static {v0, v4, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_20d
    .catch Ljava/io/IOException; {:try_start_1f0 .. :try_end_20d} :catch_c6
    .catchall {:try_start_1f0 .. :try_end_20d} :catchall_1c2

    .line 171
    :try_start_20d
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_210
    .catch Ljava/io/IOException; {:try_start_20d .. :try_end_210} :catch_212

    goto/16 :goto_cd

    .line 172
    :catch_212
    move-exception v5

    .line 173
    .end local v14  # "msgBuf":Ljava/lang/String;
    .restart local v5  # "e":Ljava/io/IOException;
    :goto_213
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_cd

    .line 172
    .end local v5  # "e":Ljava/io/IOException;
    :catch_218
    move-exception v5

    .line 173
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1c6

    .line 172
    :catch_21d
    move-exception v5

    goto :goto_213
.end method
