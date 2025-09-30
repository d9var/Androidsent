.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;
.super Ljava/lang/Object;
.source "STBRemoteServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V
    .registers 2

    .prologue
    .line 113
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    .prologue
    .line 116
    const/4 v9, 0x0

    .line 117
    .local v9, "serverSocket":Ljava/net/ServerSocket;
    const/4 v8, 0x0

    .line 118
    .local v8, "reSocketStream":Ljava/io/InputStream;
    const-string v13, "STBRemoteServer"

    const-string v14, "Socket thread running, LISTEN_PORT:8011"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    :try_start_9
    new-instance v10, Ljava/net/ServerSocket;

    const/16 v13, 0x1f4b

    invoke-direct {v10, v13}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_10} :catch_125

    .end local v9  # "serverSocket":Ljava/net/ServerSocket;
    .local v10, "serverSocket":Ljava/net/ServerSocket;
    move-object v9, v10

    .line 124
    .end local v10  # "serverSocket":Ljava/net/ServerSocket;
    .restart local v9  # "serverSocket":Ljava/net/ServerSocket;
    :goto_11
    const-string v13, "STBRemoteServer"

    const-string v14, "ServerSocket Listening!!!"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 126
    :cond_1b
    :goto_1b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v13

    if-nez v13, :cond_750

    .line 128
    const-wide/16 v13, 0xc8

    :try_start_27
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 129
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-virtual {v9}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$002(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)Ljava/net/Socket;

    .line 130
    const-string v13, "STBRemoteServer"

    const-string v14, "Server socket accepted..."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-virtual {v13}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 133
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)[B

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/io/InputStream;->read([B)I

    .line 134
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)[B

    move-result-object v13

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->getSocketMsg([B)Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;

    move-result-object v11

    .line 135
    .local v11, "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    const-string v13, "STBRemoteServer"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "user: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mUser:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const-string v13, "STBRemoteServer"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "cmdId: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mCmdId:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    const-string v13, "STBRemoteServer"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "msgBuf: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget-object v15, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgBuf:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    const-string v13, "STBRemoteServer"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "msgLen: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    iget v15, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgLen:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v14, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mUser:Ljava/lang/String;

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$202(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;

    .line 141
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget v14, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mCmdId:I

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$302(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)I

    .line 142
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v14, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgBuf:Ljava/lang/String;

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$402(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;

    .line 143
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget v14, v11, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgLen:I

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$502(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)I

    .line 144
    const-string v13, "STBRemoteServer"

    const-string v14, "Processing socket requests..."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 145
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)I
    :try_end_fc
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_fc} :catch_148
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_fc} :catch_187
    .catchall {:try_start_27 .. :try_end_fc} :catchall_1d3

    move-result v13

    sparse-switch v13, :sswitch_data_798

    .line 412
    :goto_100
    const-string v13, "STBRemoteServer"

    const-string v14, "finally..........."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 413
    if-eqz v8, :cond_1b

    sget v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    if-nez v13, :cond_1b

    .line 414
    const-string v13, "STBRemoteServer"

    const-string v14, "reSocketStream close......"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 416
    :try_start_11a
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_11a .. :try_end_11d} :catch_11f

    goto/16 :goto_1b

    .line 417
    :catch_11f
    move-exception v1

    .line 418
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1b

    .line 121
    .end local v1  # "e":Ljava/io/IOException;
    .end local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :catch_125
    move-exception v2

    .line 122
    .local v2, "e1":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_11

    .line 149
    .end local v2  # "e1":Ljava/io/IOException;
    .restart local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :sswitch_12b
    :try_start_12b
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_STB_CFG_CMD, call set Config!"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->setSTBConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_147
    .catch Ljava/lang/InterruptedException; {:try_start_12b .. :try_end_147} :catch_148
    .catch Ljava/io/IOException; {:try_start_12b .. :try_end_147} :catch_187
    .catchall {:try_start_12b .. :try_end_147} :catchall_1d3

    goto :goto_100

    .line 407
    .end local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :catch_148
    move-exception v1

    .line 408
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_149
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_14c
    .catchall {:try_start_149 .. :try_end_14c} :catchall_1d3

    .line 412
    const-string v13, "STBRemoteServer"

    const-string v14, "finally..........."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 413
    if-eqz v8, :cond_1b

    sget v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    if-nez v13, :cond_1b

    .line 414
    const-string v13, "STBRemoteServer"

    const-string v14, "reSocketStream close......"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 416
    :try_start_166
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_169
    .catch Ljava/io/IOException; {:try_start_166 .. :try_end_169} :catch_16b

    goto/16 :goto_1b

    .line 417
    :catch_16b
    move-exception v1

    .line 418
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1b

    .line 154
    .end local v1  # "e":Ljava/io/IOException;
    .restart local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :sswitch_171
    :try_start_171
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_STB_CFG_CMD, call get Config!"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->getSTBConfig(Landroid/content/Context;Ljava/net/Socket;)V
    :try_end_185
    .catch Ljava/lang/InterruptedException; {:try_start_171 .. :try_end_185} :catch_148
    .catch Ljava/io/IOException; {:try_start_171 .. :try_end_185} :catch_187
    .catchall {:try_start_171 .. :try_end_185} :catchall_1d3

    goto/16 :goto_100

    .line 409
    .end local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :catch_187
    move-exception v1

    .line 410
    .restart local v1  # "e":Ljava/io/IOException;
    :try_start_188
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_18b
    .catchall {:try_start_188 .. :try_end_18b} :catchall_1d3

    .line 412
    const-string v13, "STBRemoteServer"

    const-string v14, "finally..........."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 413
    if-eqz v8, :cond_1b

    sget v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    if-nez v13, :cond_1b

    .line 414
    const-string v13, "STBRemoteServer"

    const-string v14, "reSocketStream close......"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 416
    :try_start_1a5
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_1a8
    .catch Ljava/io/IOException; {:try_start_1a5 .. :try_end_1a8} :catch_1aa

    goto/16 :goto_1b

    .line 417
    :catch_1aa
    move-exception v1

    .line 418
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1b

    .line 159
    .end local v1  # "e":Ljava/io/IOException;
    .restart local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :sswitch_1b0
    :try_start_1b0
    const-string v13, "STBRemoteServer"

    const-string v14, "PING, call ping command!"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 162
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$600(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_1d1
    .catch Ljava/lang/InterruptedException; {:try_start_1b0 .. :try_end_1d1} :catch_148
    .catch Ljava/io/IOException; {:try_start_1b0 .. :try_end_1d1} :catch_187
    .catchall {:try_start_1b0 .. :try_end_1d1} :catchall_1d3

    goto/16 :goto_100

    .line 412
    .end local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :catchall_1d3
    move-exception v13

    const-string v14, "STBRemoteServer"

    const-string v15, "finally..........."

    const/16 v16, 0x0

    move/from16 v0, v16

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v16, v0

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 413
    if-eqz v8, :cond_1fb

    sget v14, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    if-nez v14, :cond_1fb

    .line 414
    const-string v14, "STBRemoteServer"

    const-string v15, "reSocketStream close......"

    const/16 v16, 0x0

    move/from16 v0, v16

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v16, v0

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 416
    :try_start_1f8
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_1fb
    .catch Ljava/io/IOException; {:try_start_1f8 .. :try_end_1fb} :catch_74a

    .line 419
    :cond_1fb
    :goto_1fb
    throw v13

    .line 165
    .restart local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :sswitch_1fc
    :try_start_1fc
    const-string v13, "STBRemoteServer"

    const-string v14, "###TRACEROUTE, call traceroute command!"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 168
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$700(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 172
    :sswitch_21f
    const-string v13, "STBRemoteServer"

    const-string v14, "VIDEO_STARTPLAY_CMD, call startPlayVideo()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->startPlayVideo(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 177
    :sswitch_23d
    const-string v13, "STBRemoteServer"

    const-string v14, "VIDEO_STOPPLAY_CMD, call stopVideoPlay()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->stopVideoPlay(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 183
    :sswitch_25b
    const-string v13, "STBRemoteServer"

    const-string v14, "STB_LogDebug_START, call startLogDebugPrint()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    const/4 v13, 0x1

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 185
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-direct {v4, v13}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;-><init>(Ljava/net/Socket;)V

    .line 186
    .local v4, "mstartLogDebug":Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->startLogPrint()V

    goto/16 :goto_100

    .line 190
    .end local v4  # "mstartLogDebug":Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;
    :sswitch_277
    const-string v13, "STBRemoteServer"

    const-string v14, "STB_LogDebug_STOP, call stopLogDebugPrint().$$$$$$$$$$"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-direct {v5, v13}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;-><init>(Ljava/net/Socket;)V

    .line 192
    .local v5, "mstopLogDebug":Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;
    invoke-virtual {v5}, Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;->stopLogPrint()V

    goto/16 :goto_100

    .line 196
    .end local v5  # "mstopLogDebug":Lcom/fiberhome/fhremotedebugserver/tools/LogDumperTools;
    :sswitch_290
    const-string v13, "STBRemoteServer"

    const-string v14, "REBOOT_STB_CMD, call Reboot()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->reboot(Landroid/content/Context;Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 201
    :sswitch_2a6
    const-string v13, "STBRemoteServer"

    const-string v14, "RESET_STB_CMD, call factoryReset()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->factoryReset(Landroid/content/Context;Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 206
    :sswitch_2bc
    const-string v13, "STBRemoteServer"

    const-string v14, "ADB_CMD, call adbFlush()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->adbFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 210
    :sswitch_2da
    const-string v13, "STBRemoteServer"

    const-string v14, "SERIAL_CMD, call serialFlush()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->serialFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 214
    :sswitch_2f8
    const-string v13, "STBRemoteServer"

    const-string v14, "TELNET_CMD, call telnetFlush()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->telnetFlush(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 218
    :sswitch_316
    const-string v13, "STBRemoteServer"

    const-string v14, "STAT_STB_PCAP_CMD, call startPcapCap()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->startPcapCap(Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 222
    :sswitch_32a
    const-string v13, "STBRemoteServer"

    const-string v14, "STOP_STB_PCAP_CMD, call stopPcapCap()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->stopPcapCap()V

    goto/16 :goto_100

    .line 226
    :sswitch_336
    const-string v13, "STBRemoteServer"

    const-string v14, "LOCAL_UPGRADE_CMD, call debugUpgrade()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    const/4 v13, 0x1

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 229
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    new-instance v14, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v14, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareUPthread:Ljava/lang/Thread;

    .line 230
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v13, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareUPthread:Ljava/lang/Thread;

    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 234
    :sswitch_35e
    const-string v13, "persist.sys.onekeyct"

    const-string v14, "1"

    invoke-static {v13, v14}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    const-string v14, "power"

    invoke-virtual {v13, v14}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/PowerManager;

    .line 236
    .local v6, "pManager":Landroid/os/PowerManager;
    const-string v13, ""

    invoke-virtual {v6, v13}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    goto/16 :goto_100

    .line 240
    .end local v6  # "pManager":Landroid/os/PowerManager;
    :sswitch_376
    const-string v13, "persist.sys.onekeyct"

    const-string v14, "0"

    invoke-static {v13, v14}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$900(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 245
    :sswitch_38e
    const-string v13, "STBRemoteServer"

    const-string v14, "STB_REBOOTLOG_DELETE, call deleteLogFile()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    goto/16 :goto_100

    .line 250
    :sswitch_39e
    const-string v13, "STBRemoteServer"

    const-string v14, "STB_COLLECT_IMG, call collectImgcn()......"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    const/4 v13, 0x2

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 252
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    const-string v14, "persist.sys.screencapture.path"

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v14, v15}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1102(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;

    .line 253
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    new-instance v14, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1200(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v14, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->collectimgth:Ljava/lang/Thread;

    .line 254
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v13, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->collectimgth:Ljava/lang/Thread;

    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 257
    :sswitch_3db
    const-string v13, "STBRemoteServer"

    const-string v14, "STOP_COLLECT_IMG, collectImg END #######"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    const/4 v13, 0x0

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    goto/16 :goto_100

    .line 261
    :sswitch_3e7
    const-string v13, "STBRemoteServer"

    const-string v14, "STB_EXECU_LINUX_COMMAND  ####"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    sget-object v14, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v15

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v16, v0

    invoke-static/range {v16 .. v16}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v13 .. v16}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 267
    :sswitch_40b
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_LINE_NET, call setNetConfig()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->setNetConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 272
    :sswitch_430
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_LINE_NET, call getNetConfig()."

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->getNetConfig(Landroid/content/Context;Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 277
    :sswitch_44d
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_WIFI_NET, call setWiFiConfig()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_100

    .line 282
    :sswitch_459
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_WIFI_NET, call getWiFiConfig()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 283
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;->getWiFiConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 286
    :sswitch_481
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_CHANNEL, call getchannel()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 287
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 288
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    new-instance v14, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1500(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v14, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->channelThread:Ljava/lang/Thread;

    .line 289
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v13, v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->channelThread:Ljava/lang/Thread;

    invoke-virtual {v13}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 292
    :sswitch_4ac
    const/4 v13, 0x0

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 293
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    const-string v14, "/tmp/channelList"

    invoke-static {v13, v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1600(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 296
    :sswitch_4ba
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_RUN_INFO, call getruninfo()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 297
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1700(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    goto/16 :goto_100

    .line 300
    :sswitch_4cd
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_RUN_INFO_RESP"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_100

    .line 303
    :sswitch_4d9
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_IO_INFO, call getIOinfo()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 304
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 305
    new-instance v3, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v13

    invoke-direct {v3, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 306
    .local v3, "ioInfoThread":Ljava/lang/Thread;
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 309
    .end local v3  # "ioInfoThread":Ljava/lang/Thread;
    :sswitch_4f8
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_IO_INFO_RESP"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    const/4 v13, 0x0

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    goto/16 :goto_100

    .line 313
    :sswitch_507
    const-string v13, "STBRemoteServer"

    const-string v14, " $$$ GET_PS_INFO, call getpsinfo()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 314
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 315
    new-instance v7, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v13

    invoke-direct {v7, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 316
    .local v7, "psInfoThread":Ljava/lang/Thread;
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 319
    .end local v7  # "psInfoThread":Ljava/lang/Thread;
    :sswitch_526
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_PS_INFO_RESP"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 320
    const/4 v13, 0x0

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    goto/16 :goto_100

    .line 323
    :sswitch_535
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_TOP_INFO, call gettopinfo()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 324
    const/4 v13, 0x3

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 325
    new-instance v12, Ljava/lang/Thread;

    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 326
    .local v12, "topInfoThread":Ljava/lang/Thread;
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    goto/16 :goto_100

    .line 329
    .end local v12  # "topInfoThread":Ljava/lang/Thread;
    :sswitch_554
    const-string v13, "STBRemoteServer"

    const-string v14, " ### GET_TOP_INFO_RESP"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 330
    const/4 v13, 0x0

    sput v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    goto/16 :goto_100

    .line 333
    :sswitch_563
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_HDMI, call setAudioOutput()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 334
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->setAudioOutput(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 337
    :sswitch_584
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_RESOLUTION, call setfmt()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 338
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->setFmt(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 341
    :sswitch_5a5
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_PLAYMODE, call setAspectRatio()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 342
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->setAspectRatio(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 346
    :sswitch_5c6
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_STB_QOS, call startQos()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 347
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->getSTBQos(Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 351
    :sswitch_5dd
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_DEBUG_FILE_CMD, call getDebugFile()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 352
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/tools/ConfigureTools;->getDebugFile(Ljava/net/Socket;)V

    goto/16 :goto_100

    .line 355
    :sswitch_5f4
    const-string v13, "STBRemoteServer"

    const-string v14, "UPGRADE_SOFTWARE, call UpgradeSoftware()."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_100

    .line 360
    :sswitch_600
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_STB_DISPLAY, "

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 361
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getDisplayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 364
    :sswitch_621
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_STB_DISPLAY."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 365
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->setDisplayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 369
    :sswitch_642
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_PLAY_OPTION, "

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 370
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->getPlayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 373
    :sswitch_663
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_PLAY_OPTION."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 374
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/PlayTools;->setPlayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 378
    :sswitch_684
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_ADVANCED_OPTION, "

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 379
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->getAdvancedConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 382
    :sswitch_6a5
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_ADVANCED_OPTION."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 383
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/AdvancedOptionTools;->setAdvancedConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 387
    :sswitch_6c6
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_TR069, "

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 388
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->getTR069Config(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 391
    :sswitch_6e7
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_TR069."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 392
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/TR069Tools;->setTR069Config(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 397
    :sswitch_708
    const-string v13, "STBRemoteServer"

    const-string v14, "GET_TR069, "

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 398
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;->getOtherConnectConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    goto/16 :goto_100

    .line 401
    :sswitch_729
    const-string v13, "STBRemoteServer"

    const-string v14, "SET_TR069."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 402
    sget-object v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    move-object/from16 v0, p0

    iget-object v14, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v14}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v14

    move-object/from16 v0, p0

    iget-object v15, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v15}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lcom/fiberhome/fhremotedebugserver/tools/OtherConnectTools;->setOtherConnectConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_748
    .catch Ljava/lang/InterruptedException; {:try_start_1fc .. :try_end_748} :catch_148
    .catch Ljava/io/IOException; {:try_start_1fc .. :try_end_748} :catch_187
    .catchall {:try_start_1fc .. :try_end_748} :catchall_1d3

    goto/16 :goto_100

    .line 417
    .end local v11  # "sockMsg":Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    :catch_74a
    move-exception v1

    .line 418
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1fb

    .line 424
    .end local v1  # "e":Ljava/io/IOException;
    :cond_750
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    if-eqz v13, :cond_773

    sget v13, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    if-nez v13, :cond_773

    .line 425
    const-string v13, "STBRemoteServer"

    const-string v14, "clientSocket close...."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 427
    :try_start_768
    move-object/from16 v0, p0

    iget-object v13, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v13

    invoke-virtual {v13}, Ljava/net/Socket;->close()V
    :try_end_773
    .catch Ljava/io/IOException; {:try_start_768 .. :try_end_773} :catch_78d

    .line 433
    :cond_773
    :goto_773
    if-eqz v9, :cond_782

    .line 434
    const-string v13, "STBRemoteServer"

    const-string v14, "serverSocket close....."

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 436
    :try_start_77f
    invoke-virtual {v9}, Ljava/net/ServerSocket;->close()V
    :try_end_782
    .catch Ljava/io/IOException; {:try_start_77f .. :try_end_782} :catch_792

    .line 442
    :cond_782
    :goto_782
    const-string v13, "STBRemoteServer"

    const-string v14, "Server socket stopped!!!"

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 443
    return-void

    .line 428
    :catch_78d
    move-exception v1

    .line 429
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_773

    .line 437
    .end local v1  # "e":Ljava/io/IOException;
    :catch_792
    move-exception v1

    .line 439
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_782

    nop

    :sswitch_data_798
    .sparse-switch
        0x1 -> :sswitch_12b
        0x2 -> :sswitch_171
        0x3 -> :sswitch_290
        0x4 -> :sswitch_2a6
        0x5 -> :sswitch_5c6
        0x6 -> :sswitch_25b
        0x7 -> :sswitch_277
        0x8 -> :sswitch_316
        0x9 -> :sswitch_32a
        0xa -> :sswitch_336
        0xb -> :sswitch_2bc
        0xc -> :sswitch_5dd
        0xd -> :sswitch_5f4
        0xf -> :sswitch_2da
        0x10 -> :sswitch_40b
        0x11 -> :sswitch_21f
        0x12 -> :sswitch_23d
        0x13 -> :sswitch_621
        0x14 -> :sswitch_600
        0x15 -> :sswitch_663
        0x16 -> :sswitch_642
        0x17 -> :sswitch_6a5
        0x18 -> :sswitch_684
        0x1a -> :sswitch_35e
        0x1b -> :sswitch_376
        0x1c -> :sswitch_38e
        0x1d -> :sswitch_39e
        0x1e -> :sswitch_3db
        0x20 -> :sswitch_430
        0x21 -> :sswitch_6e7
        0x22 -> :sswitch_6c6
        0x23 -> :sswitch_729
        0x24 -> :sswitch_708
        0x30 -> :sswitch_44d
        0x31 -> :sswitch_3e7
        0x32 -> :sswitch_584
        0x33 -> :sswitch_563
        0x34 -> :sswitch_5a5
        0x35 -> :sswitch_2f8
        0x36 -> :sswitch_481
        0x37 -> :sswitch_4ba
        0x38 -> :sswitch_4d9
        0x39 -> :sswitch_507
        0x3a -> :sswitch_535
        0x40 -> :sswitch_459
        0x50 -> :sswitch_1b0
        0x60 -> :sswitch_1fc
        0x136 -> :sswitch_4ac
        0x137 -> :sswitch_4cd
        0x138 -> :sswitch_4f8
        0x139 -> :sswitch_526
        0x13a -> :sswitch_554
    .end sparse-switch
.end method
