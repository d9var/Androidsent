.class public Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;
.super Ljava/lang/Object;
.source "RemoteTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adbFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 13
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    .line 149
    const-string v1, ""

    .line 150
    .local v1, "cmdAdb":Ljava/lang/String;
    const-string v3, ""

    .line 151
    .local v3, "msgBuf":Ljava/lang/String;
    const/4 v4, 0x0

    .line 152
    .local v4, "msgLen":I
    const/4 v5, 0x0

    .line 153
    .local v5, "strB":Ljava/lang/StringBuffer;
    new-instance v5, Ljava/lang/StringBuffer;

    .end local v5  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 154
    .restart local v5  # "strB":Ljava/lang/StringBuffer;
    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 155
    const-string v6, "RemoteTools"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "adbFlush m_msgBuf  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v9, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    const/16 v2, 0x10b

    .line 157
    .local v2, "cmdId":I
    new-instance v0, Landroid/provider/fhagent/AdbManagerImpl;

    invoke-direct {v0, p0}, Landroid/provider/fhagent/AdbManagerImpl;-><init>(Landroid/content/Context;)V

    .line 158
    .local v0, "adbManager":Landroid/provider/fhagent/AdbManagerImpl;
    const-string v6, "1"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_55

    .line 159
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Landroid/provider/fhagent/AdbManagerImpl;->enableAdb(Z)V

    .line 160
    const-string v6, "adb.enable"

    const-string v7, "1"

    invoke-static {v5, v6, v7}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->buildParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :goto_49
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 167
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 168
    invoke-static {p1, v2, v3, v4}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 169
    return-void

    .line 162
    :cond_55
    invoke-virtual {v0, v9}, Landroid/provider/fhagent/AdbManagerImpl;->enableAdb(Z)V

    .line 163
    const-string v6, "adb.enable"

    const-string v7, "0"

    invoke-static {v5, v6, v7}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->buildParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49
.end method

.method private static buildParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 267
    const-string v0, "RemoteTools"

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

    .line 268
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 269
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 270
    const-string v0, "RemoteTools"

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

    .line 271
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 272
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 273
    return-void
.end method

.method private static execuTcpdump(Ljava/lang/String;)V
    .registers 5
    .param p0, "msg"  # Ljava/lang/String;

    .prologue
    .line 40
    const-string v1, "RemoteTools"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "execuTcpdump(), msg : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    const/4 v0, 0x0

    .line 42
    .local v0, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v0, Lcom/fiberhome/tools/SocketUtils;

    .end local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v1, "upgradeserver"

    invoke-direct {v0, v1}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 44
    .restart local v0  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "system "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v0}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 46
    return-void
.end method

.method public static getSTBQos(Ljava/net/Socket;)V
    .registers 14
    .param p0, "clientSocket"  # Ljava/net/Socket;

    .prologue
    const/4 v12, 0x0

    .line 70
    const-string v7, ""

    .line 71
    .local v7, "sb":Ljava/lang/String;
    const/4 v4, 0x0

    .line 72
    .local v4, "fis":Ljava/io/FileInputStream;
    const/16 v1, 0x105

    .line 73
    .local v1, "cmdId":I
    new-instance v3, Ljava/io/File;

    const-string v8, "/var/Moniter/sample.log"

    invoke-direct {v3, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 74
    .local v3, "file":Ljava/io/File;
    const/16 v8, 0x400

    new-array v0, v8, [B

    .line 75
    .local v0, "buffer":[B
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_5b

    .line 77
    :try_start_17
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1c} :catch_5c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_8c

    .line 78
    .end local v4  # "fis":Ljava/io/FileInputStream;
    .local v5, "fis":Ljava/io/FileInputStream;
    const/4 v6, 0x0

    .line 79
    .local v6, "hasRead":I
    :goto_1d
    :try_start_1d
    invoke-virtual {v5, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3b

    .line 80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    new-instance v9, Ljava/lang/String;

    const/4 v10, 0x0

    invoke-direct {v9, v0, v10, v6}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1d

    .line 82
    :cond_3b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\n$\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_4d} :catch_fe
    .catchall {:try_start_1d .. :try_end_4d} :catchall_fb

    move-result-object v7

    .line 87
    if-eqz v5, :cond_53

    .line 89
    :try_start_50
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_53} :catch_da

    .line 94
    :cond_53
    :goto_53
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {p0, v1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    move-object v4, v5

    .line 97
    .end local v5  # "fis":Ljava/io/FileInputStream;
    .end local v6  # "hasRead":I
    .restart local v4  # "fis":Ljava/io/FileInputStream;
    :cond_5b
    :goto_5b
    return-void

    .line 83
    :catch_5c
    move-exception v2

    .line 84
    .local v2, "e":Ljava/lang/Exception;
    :goto_5d
    :try_start_5d
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 85
    const-string v8, "RemoteTools"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "<startQos> Error :"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7f
    .catchall {:try_start_5d .. :try_end_7f} :catchall_8c

    .line 87
    if-eqz v4, :cond_84

    .line 89
    :try_start_81
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_81 .. :try_end_84} :catch_ba

    .line 94
    :cond_84
    :goto_84
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {p0, v1, v7, v8}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    goto :goto_5b

    .line 87
    .end local v2  # "e":Ljava/lang/Exception;
    :catchall_8c
    move-exception v8

    :goto_8d
    if-eqz v4, :cond_92

    .line 89
    :try_start_8f
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_92} :catch_9a

    .line 94
    :cond_92
    :goto_92
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    invoke-static {p0, v1, v7, v9}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 87
    throw v8

    .line 90
    :catch_9a
    move-exception v2

    .line 91
    .restart local v2  # "e":Ljava/lang/Exception;
    const-string v9, "RemoteTools"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "<startQos> Error :"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_92

    .line 90
    :catch_ba
    move-exception v2

    .line 91
    const-string v8, "RemoteTools"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "<startQos> Error :"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_84

    .line 90
    .end local v2  # "e":Ljava/lang/Exception;
    .end local v4  # "fis":Ljava/io/FileInputStream;
    .restart local v5  # "fis":Ljava/io/FileInputStream;
    .restart local v6  # "hasRead":I
    :catch_da
    move-exception v2

    .line 91
    .restart local v2  # "e":Ljava/lang/Exception;
    const-string v8, "RemoteTools"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "<startQos> Error :"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_53

    .line 87
    .end local v2  # "e":Ljava/lang/Exception;
    :catchall_fb
    move-exception v8

    move-object v4, v5

    .end local v5  # "fis":Ljava/io/FileInputStream;
    .restart local v4  # "fis":Ljava/io/FileInputStream;
    goto :goto_8d

    .line 83
    .end local v4  # "fis":Ljava/io/FileInputStream;
    .restart local v5  # "fis":Ljava/io/FileInputStream;
    :catch_fe
    move-exception v2

    move-object v4, v5

    .end local v5  # "fis":Ljava/io/FileInputStream;
    .restart local v4  # "fis":Ljava/io/FileInputStream;
    goto/16 :goto_5d
.end method

.method public static localStartPcapCap()V
    .registers 2

    .prologue
    .line 130
    const-string v0, "RemoteTools"

    const-string v1, "start pcap capture"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    const-string v0, "ctl.start"

    const-string v1, "runnative:/system/bin/tcpdump -i eth0  -w /data/local/stb_networkpcap.pcap -s0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    return-void
.end method

.method public static localStopPcapCap()V
    .registers 2

    .prologue
    .line 141
    const-string v0, "RemoteTools"

    const-string v1, "stop pcap capture"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    const-string v0, "ctl.start"

    const-string v1, "runnative:busybox killall -9 tcpdump"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    return-void
.end method

.method public static reboot(Landroid/content/Context;Ljava/net/Socket;)V
    .registers 8
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;

    .prologue
    const/4 v5, 0x0

    .line 259
    const/16 v0, 0x103

    .line 260
    .local v0, "cmdId":I
    const-string v2, "RemoteTools"

    const-string v3, "Reboot Stb..."

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 261
    const-string v2, ""

    invoke-static {p1, v0, v2, v5}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 262
    const-string v2, "power"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 263
    .local v1, "pManager":Landroid/os/PowerManager;
    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 264
    return-void
.end method

.method public static serialFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 9
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 175
    const-string v1, ""

    .line 176
    .local v1, "msgBuf":Ljava/lang/String;
    const/4 v2, 0x0

    .line 177
    .local v2, "msgLen":I
    const/4 v3, 0x0

    .line 178
    .local v3, "strB":Ljava/lang/StringBuffer;
    new-instance v3, Ljava/lang/StringBuffer;

    .end local v3  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 179
    .restart local v3  # "strB":Ljava/lang/StringBuffer;
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 181
    const/16 v0, 0x10f

    .line 182
    .local v0, "cmdId":I
    const-string v4, "1"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 183
    const-string v4, "persist.sys.console.enable"

    const-string v5, "1"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    const-string v4, "console.enable"

    const-string v5, "1"

    invoke-static {v3, v4, v5}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->buildParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    :goto_2a
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 190
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 191
    invoke-static {p1, v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 192
    return-void

    .line 186
    :cond_36
    const-string v4, "persist.sys.console.enable"

    const-string v5, "0"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    const-string v4, "console.enable"

    const-string v5, "0"

    invoke-static {v3, v4, v5}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->buildParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a
.end method

.method public static startPcapCap(Ljava/net/Socket;)V
    .registers 4
    .param p0, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 107
    const-string v1, "RemoteTools"

    const-string v2, "start pcap capture"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/system/bin/opt/etc/tcpdump.sh "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 1 pcap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 111
    .local v0, "msg":Ljava/lang/String;
    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->execuTcpdump(Ljava/lang/String;)V

    .line 112
    return-void
.end method

.method public static startPlayVideo(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 229
    const-string v0, "RemoteTools"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startPlayVideo.  Url"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 230
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 231
    const-string v1, "url"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 232
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 233
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 234
    return-void
.end method

.method public static stopPcapCap()V
    .registers 2

    .prologue
    .line 120
    const-string v0, "RemoteTools"

    const-string v1, "stop pcap capture"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const-string v0, "ctl.start"

    const-string v1, "runnative:busybox killall -9 pcapshark"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    return-void
.end method

.method public static stopVideoPlay(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 6
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 245
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.fhitvstbremoteserver.RECEIVER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 246
    .local v0, "intentplayervideo":Landroid/content/Intent;
    const-string v1, "StartOrNot"

    const-string v2, "no"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 247
    const-string v1, "url"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 248
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 249
    return-void
.end method

.method public static telnetFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 9
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "m_msgBuf"  # Ljava/lang/String;

    .prologue
    .line 201
    const-string v1, ""

    .line 202
    .local v1, "msgBuf":Ljava/lang/String;
    const/4 v2, 0x0

    .line 203
    .local v2, "msgLen":I
    const/4 v3, 0x0

    .line 204
    .local v3, "strB":Ljava/lang/StringBuffer;
    new-instance v3, Ljava/lang/StringBuffer;

    .end local v3  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 205
    .restart local v3  # "strB":Ljava/lang/StringBuffer;
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 207
    const/16 v0, 0x135

    .line 208
    .local v0, "cmdId":I
    const-string v4, "1"

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    .line 209
    const-string v4, "persist.sys.telnet.enable"

    const-string v5, "1"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    const-string v4, "1\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 215
    :goto_28
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    .line 216
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    .line 217
    invoke-static {p1, v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 218
    return-void

    .line 212
    :cond_34
    const-string v4, "persist.sys.telnet.enable"

    const-string v5, "0"

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const-string v4, "0\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_28
.end method
