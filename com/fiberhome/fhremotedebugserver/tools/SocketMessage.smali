.class public Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;
.super Ljava/lang/Object;
.source "SocketMessage.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static send(Ljava/net/Socket;ILjava/lang/String;I)Z
    .registers 12
    .param p0, "client"  # Ljava/net/Socket;
    .param p1, "cmdId"  # I
    .param p2, "msgBuf"  # Ljava/lang/String;
    .param p3, "msgLen"  # I

    .prologue
    const/4 v4, 0x0

    .line 24
    const-string v3, "ITV"

    .line 25
    .local v3, "user":Ljava/lang/String;
    const/4 v1, 0x0

    .line 28
    .local v1, "out":Ljava/io/OutputStream;
    const-string v5, "SocketMessage"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "#### user: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 29
    const-string v5, "SocketMessage"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "#### cmdId: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    const-string v5, "SocketMessage"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "#### message: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 31
    const-string v5, "SocketMessage"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "#### msgLen: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 34
    :try_start_6c
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;

    invoke-direct {v5, v3, p1, p2, p3}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    invoke-virtual {v5}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->getSockBuf()[B

    move-result-object v2

    .line 35
    .local v2, "sndBuf":[B
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 36
    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 38
    const-wide/16 v5, 0x7d0

    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    .line 39
    const-string v5, "SocketMessage"

    const-string v6, "send message success."

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_8b} :catch_92
    .catchall {:try_start_6c .. :try_end_8b} :catchall_a1

    .line 44
    if-eqz v1, :cond_90

    .line 46
    :try_start_8d
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_90} :catch_ad

    .line 53
    :cond_90
    :goto_90
    const/4 v4, 0x1

    .end local v2  # "sndBuf":[B
    :cond_91
    :goto_91
    return v4

    .line 40
    :catch_92
    move-exception v0

    .line 41
    .local v0, "e":Ljava/lang/Exception;
    :try_start_93
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_a1

    .line 44
    if-eqz v1, :cond_91

    .line 46
    :try_start_98
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_9b} :catch_9c

    goto :goto_91

    .line 47
    :catch_9c
    move-exception v0

    .line 48
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_91

    .line 44
    .end local v0  # "e":Ljava/io/IOException;
    :catchall_a1
    move-exception v4

    if-eqz v1, :cond_a7

    .line 46
    :try_start_a4
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_a4 .. :try_end_a7} :catch_a8

    .line 44
    :cond_a7
    :goto_a7
    throw v4

    .line 47
    :catch_a8
    move-exception v0

    .line 48
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_a7

    .line 47
    .end local v0  # "e":Ljava/io/IOException;
    .restart local v2  # "sndBuf":[B
    :catch_ad
    move-exception v0

    .line 48
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_90
.end method
