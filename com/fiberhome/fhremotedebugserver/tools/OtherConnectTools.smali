.class public Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;
.super Ljava/lang/Object;
.source "OtherConnectTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildOtherConnectParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 159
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

    .line 160
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 161
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 162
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

    .line 163
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 164
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 165
    return-void
.end method

.method public static getOtherConnectConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 16
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    const/4 v9, 0x1

    const/4 v10, 0x0

    .line 30
    const-string v4, ""

    .line 31
    .local v4, "msgBuf":Ljava/lang/String;
    const/4 v5, 0x0

    .line 32
    .local v5, "msgLen":I
    const/4 v3, 0x0

    .line 33
    .local v3, "cmdId":I
    const/4 v6, 0x0

    .line 34
    .local v6, "ret":Z
    const/4 v7, 0x0

    .line 35
    .local v7, "strB":Ljava/lang/StringBuffer;
    new-instance v7, Ljava/lang/StringBuffer;

    .end local v7  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    .line 36
    .restart local v7  # "strB":Ljava/lang/StringBuffer;
    const-string v11, "\n"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 38
    new-instance v8, Landroid/provider/fhagent/network/WifiManagerImpl;

    invoke-direct {v8, p0}, Landroid/provider/fhagent/network/WifiManagerImpl;-><init>(Landroid/content/Context;)V

    .line 39
    .local v8, "wifiManager":Landroid/provider/fhagent/network/WifiManagerImpl;
    invoke-virtual {v8}, Landroid/provider/fhagent/network/WifiManagerImpl;->getWifiApState()I

    move-result v11

    const/16 v12, 0xd

    if-ne v11, v12, :cond_6c

    move v0, v9

    .line 40
    .local v0, "accesspointSwitch":I
    :goto_20
    invoke-static {p0}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->getInstance(Landroid/content/Context;)Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;

    move-result-object v1

    .line 41
    .local v1, "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    const/4 v2, 0x0

    .line 42
    .local v2, "bluetoothSwitch":I
    if-eqz v1, :cond_2e

    .line 43
    invoke-virtual {v1}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->isBluetoothEnable()Z

    move-result v11

    if-eqz v11, :cond_6e

    move v2, v9

    .line 46
    :cond_2e
    :goto_2e
    const-string v9, "link.accesspoint"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;->buildOtherConnectParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    const-string v9, "link.bluetooth"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;->buildOtherConnectParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    const/16 v3, 0x124

    .line 50
    invoke-virtual {v7}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    .line 51
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    .line 52
    invoke-static {p1, v3, v4, v5}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 53
    return-void

    .end local v0  # "accesspointSwitch":I
    .end local v1  # "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    .end local v2  # "bluetoothSwitch":I
    :cond_6c
    move v0, v10

    .line 39
    goto :goto_20

    .restart local v0  # "accesspointSwitch":I
    .restart local v1  # "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    .restart local v2  # "bluetoothSwitch":I
    :cond_6e
    move v2, v10

    .line 43
    goto :goto_2e
.end method

.method public static setOtherConnectConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 24
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 57
    const/4 v8, 0x0

    .line 58
    .local v8, "line":Ljava/lang/String;
    const/4 v12, 0x0

    .line 59
    .local v12, "paramName":Ljava/lang/String;
    const/4 v13, 0x0

    .line 60
    .local v13, "paramVal":Ljava/lang/String;
    const/16 v17, 0x0

    .line 61
    .local v17, "trimLine":Ljava/lang/String;
    const/4 v10, 0x0

    .line 62
    .local v10, "msgLen":I
    const/4 v3, 0x0

    .line 63
    .local v3, "cmdId":I
    const/4 v14, 0x0

    .line 64
    .local v14, "pos":I
    const/16 v16, 0x0

    .line 65
    .local v16, "ret":Z
    const-string v18, "STBRemoteServer"

    const-string v19, "SetStbConfig() Function in."

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v20}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    new-instance v6, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v18

    move-object/from16 v0, v18

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 67
    .local v6, "input":Ljava/io/InputStream;
    new-instance v15, Ljava/io/BufferedReader;

    new-instance v18, Ljava/io/InputStreamReader;

    move-object/from16 v0, v18

    invoke-direct {v0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v18

    invoke-direct {v15, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 69
    .local v15, "reader":Ljava/io/BufferedReader;
    :cond_32
    :goto_32
    :try_start_32
    invoke-virtual {v15}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_123

    .line 70
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v17

    .line 71
    const-string v18, "#"

    invoke-virtual/range {v17 .. v18}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18

    if-nez v18, :cond_32

    .line 72
    const-string v18, "="

    invoke-virtual/range {v17 .. v18}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v14

    .line 73
    const/16 v18, -0x1

    move/from16 v0, v18

    if-eq v14, v0, :cond_32

    .line 76
    const/16 v18, 0x0

    move-object/from16 v0, v17

    move/from16 v1, v18

    invoke-virtual {v0, v1, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 77
    add-int/lit8 v18, v14, 0x1

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->length()I

    move-result v19

    invoke-virtual/range {v17 .. v19}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    .line 78
    const-string v18, "STBRemoteServer"

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "setDisplayConfig, Name: "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    const-string v20, ", Value: "

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v20}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    if-eqz v12, :cond_9a

    if-nez v13, :cond_b2

    .line 81
    :cond_9a
    const-string v18, "STBRemoteServer"

    const-string v19, "setDisplayConfig(),parameter error!"

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v20}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a9
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_a9} :catch_aa
    .catchall {:try_start_32 .. :try_end_a9} :catchall_11e

    goto :goto_32

    .line 122
    :catch_aa
    move-exception v4

    .line 123
    .local v4, "e":Ljava/io/IOException;
    :try_start_ab
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_11e

    .line 126
    :try_start_ae
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_138

    .line 131
    .end local v4  # "e":Ljava/io/IOException;
    :goto_b1
    return-void

    .line 84
    :cond_b2
    :try_start_b2
    const-string v18, "link.accesspoint"

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_cc

    .line 85
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 86
    .local v7, "isOpen":I
    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v7, v0, :cond_f4

    const/4 v5, 0x1

    .line 87
    .local v5, "enable":Z
    :goto_c7
    move-object/from16 v0, p0

    invoke-static {v0, v5}, Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;->setSoftapEnabled(Landroid/content/Context;Z)V

    .line 89
    .end local v5  # "enable":Z
    .end local v7  # "isOpen":I
    :cond_cc
    const-string v18, "link.bluetooth"

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_32

    .line 90
    invoke-static/range {p0 .. p0}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->getInstance(Landroid/content/Context;)Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;

    move-result-object v2

    .line 91
    .local v2, "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    if-nez v2, :cond_f6

    .line 92
    const-string v18, "STBRemoteServer"

    const-string v19, "Bluetooth Useless"

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v20}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_eb
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_eb} :catch_aa
    .catchall {:try_start_b2 .. :try_end_eb} :catchall_11e

    .line 126
    :try_start_eb
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_ee
    .catch Ljava/io/IOException; {:try_start_eb .. :try_end_ee} :catch_ef

    goto :goto_b1

    .line 127
    :catch_ef
    move-exception v4

    .line 128
    .end local v2  # "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    .restart local v4  # "e":Ljava/io/IOException;
    :goto_f0
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b1

    .line 86
    .end local v4  # "e":Ljava/io/IOException;
    .restart local v7  # "isOpen":I
    :cond_f4
    const/4 v5, 0x0

    goto :goto_c7

    .line 95
    .end local v7  # "isOpen":I
    .restart local v2  # "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    :cond_f6
    :try_start_f6
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 96
    .local v11, "needOpen":I
    invoke-virtual {v2}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->isBluetoothEnable()Z

    move-result v18

    if-eqz v18, :cond_117

    const/4 v7, 0x1

    .line 98
    .restart local v7  # "isOpen":I
    :goto_101
    if-eqz v2, :cond_32

    .line 99
    if-eq v11, v7, :cond_32

    .line 100
    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v7, v0, :cond_119

    .line 101
    invoke-virtual {v2}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->stopScanning()Z

    .line 102
    invoke-virtual {v2}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->closeBluetooth()Z
    :try_end_111
    .catch Ljava/io/IOException; {:try_start_f6 .. :try_end_111} :catch_aa
    .catchall {:try_start_f6 .. :try_end_111} :catchall_11e

    .line 126
    :try_start_111
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_114
    .catch Ljava/io/IOException; {:try_start_111 .. :try_end_114} :catch_115

    goto :goto_b1

    .line 127
    :catch_115
    move-exception v4

    goto :goto_f0

    .line 96
    .end local v7  # "isOpen":I
    :cond_117
    const/4 v7, 0x0

    goto :goto_101

    .line 105
    .restart local v7  # "isOpen":I
    :cond_119
    :try_start_119
    invoke-virtual {v2}, Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;->openBluetooth()Z
    :try_end_11c
    .catch Ljava/io/IOException; {:try_start_119 .. :try_end_11c} :catch_aa
    .catchall {:try_start_119 .. :try_end_11c} :catchall_11e

    goto/16 :goto_32

    .line 125
    .end local v2  # "bluetoothManager":Landroid/provider/fhagent/bluetooth/LocalBluetoothManagerImpl;
    .end local v7  # "isOpen":I
    .end local v11  # "needOpen":I
    :catchall_11e
    move-exception v18

    .line 126
    :try_start_11f
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_122
    .catch Ljava/io/IOException; {:try_start_11f .. :try_end_122} :catch_133

    .line 125
    :goto_122
    throw v18

    .line 118
    :cond_123
    const/16 v3, 0x123

    .line 119
    :try_start_125
    const-string v9, ""

    .line 120
    .local v9, "msgBuf":Ljava/lang/String;
    const/4 v10, 0x0

    .line 121
    move-object/from16 v0, p1

    invoke-static {v0, v3, v9, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_12d
    .catch Ljava/io/IOException; {:try_start_125 .. :try_end_12d} :catch_aa
    .catchall {:try_start_125 .. :try_end_12d} :catchall_11e

    .line 126
    :try_start_12d
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_130
    .catch Ljava/io/IOException; {:try_start_12d .. :try_end_130} :catch_131

    goto :goto_b1

    .line 127
    :catch_131
    move-exception v4

    goto :goto_f0

    .end local v9  # "msgBuf":Ljava/lang/String;
    :catch_133
    move-exception v4

    .line 128
    .restart local v4  # "e":Ljava/io/IOException;
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_122

    .line 127
    :catch_138
    move-exception v4

    goto :goto_f0
.end method

.method private static setSoftapEnabled(Landroid/content/Context;Z)V
    .registers 9
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "enable"  # Z

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 134
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 135
    .local v0, "cr":Landroid/content/ContentResolver;
    new-instance v1, Landroid/provider/fhagent/network/WifiManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/network/WifiManagerImpl;-><init>(Landroid/content/Context;)V

    .line 136
    .local v1, "wifiManager":Landroid/provider/fhagent/network/WifiManagerImpl;
    invoke-virtual {v1}, Landroid/provider/fhagent/network/WifiManagerImpl;->getWifiState()I

    move-result v3

    .line 137
    .local v3, "wifiState":I
    if-eqz p1, :cond_1f

    const/4 v4, 0x2

    if-eq v3, v4, :cond_17

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1f

    .line 139
    :cond_17
    invoke-virtual {v1, v6}, Landroid/provider/fhagent/network/WifiManagerImpl;->setWifiEnabled(Z)Z

    .line 140
    const-string v4, "wifi_saved_state"

    invoke-static {v0, v4, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 143
    :cond_1f
    const/4 v4, 0x0

    invoke-virtual {v1, v4, p1}, Landroid/provider/fhagent/network/WifiManagerImpl;->setWifiApEnabled(Landroid/net/wifi/WifiConfiguration;Z)Z

    .line 144
    if-nez p1, :cond_36

    .line 145
    const/4 v2, 0x0

    .line 147
    .local v2, "wifiSavedState":I
    :try_start_26
    const-string v4, "wifi_saved_state"

    invoke-static {v0, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_2b
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_26 .. :try_end_2b} :catch_37

    move-result v2

    .line 150
    :goto_2c
    if-ne v2, v5, :cond_36

    .line 151
    invoke-virtual {v1, v5}, Landroid/provider/fhagent/network/WifiManagerImpl;->setWifiEnabled(Z)Z

    .line 152
    const-string v4, "wifi_saved_state"

    invoke-static {v0, v4, v6}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 156
    .end local v2  # "wifiSavedState":I
    :cond_36
    return-void

    .line 148
    .restart local v2  # "wifiSavedState":I
    :catch_37
    move-exception v4

    goto :goto_2c
.end method
