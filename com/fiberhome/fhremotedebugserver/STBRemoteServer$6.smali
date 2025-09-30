.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;
.super Ljava/lang/Object;
.source "STBRemoteServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->startPing(Ljava/net/Socket;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

.field final synthetic val$clientSocket:Ljava/net/Socket;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;Ljava/net/Socket;)V
    .registers 4

    .prologue
    .line 1004
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;->val$msg:Ljava/lang/String;

    iput-object p3, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;->val$clientSocket:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .prologue
    const/4 v12, 0x0

    .line 1007
    const/16 v0, 0x150

    .line 1008
    .local v0, "cmdID":I
    const-string v4, ""

    .line 1009
    .local v4, "msgBuffer":Ljava/lang/String;
    const/4 v6, 0x0

    .line 1010
    .local v6, "pingPro":Ljava/lang/Process;
    const/4 v7, 0x0

    .line 1012
    .local v7, "reader":Ljava/io/BufferedReader;
    :try_start_7
    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;->val$msg:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1013
    .local v2, "ip":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ping -c 8 "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1014
    .local v5, "pingMsg":Ljava/lang/String;
    const-string v9, "STBRemoteServer"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " pingMsg: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1015
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v6

    .line 1016
    new-instance v8, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-virtual {v6}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v10, 0x400

    invoke-direct {v8, v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_53} :catch_d8
    .catchall {:try_start_7 .. :try_end_53} :catchall_bb

    .line 1017
    .end local v7  # "reader":Ljava/io/BufferedReader;
    .local v8, "reader":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 1018
    .local v3, "line":Ljava/lang/String;
    :goto_54
    :try_start_54
    invoke-virtual {v8}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9e

    .line 1019
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1020
    const-string v9, "STBRemoteServer"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "line: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_8c} :catch_8d
    .catchall {:try_start_54 .. :try_end_8c} :catchall_d5

    goto :goto_54

    .line 1024
    :catch_8d
    move-exception v9

    move-object v7, v8

    .line 1027
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v5  # "pingMsg":Ljava/lang/String;
    .end local v8  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "reader":Ljava/io/BufferedReader;
    :goto_8f
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1028
    if-eqz v6, :cond_97

    .line 1029
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    .line 1030
    const/4 v6, 0x0

    .line 1032
    :cond_97
    if-eqz v7, :cond_9d

    .line 1034
    :try_start_99
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_9c} :catch_cb

    .line 1035
    .end local v7  # "reader":Ljava/io/BufferedReader;
    :goto_9c
    const/4 v7, 0x0

    .line 1042
    .restart local v7  # "reader":Ljava/io/BufferedReader;
    :cond_9d
    :goto_9d
    return-void

    .line 1023
    .end local v7  # "reader":Ljava/io/BufferedReader;
    .restart local v2  # "ip":Ljava/lang/String;
    .restart local v3  # "line":Ljava/lang/String;
    .restart local v5  # "pingMsg":Ljava/lang/String;
    .restart local v8  # "reader":Ljava/io/BufferedReader;
    :cond_9e
    :try_start_9e
    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;->val$clientSocket:Ljava/net/Socket;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    invoke-static {v9, v0, v4, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_a7} :catch_8d
    .catchall {:try_start_9e .. :try_end_a7} :catchall_d5

    .line 1027
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1028
    if-eqz v6, :cond_af

    .line 1029
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    .line 1030
    const/4 v6, 0x0

    .line 1032
    :cond_af
    if-eqz v8, :cond_b9

    .line 1034
    :try_start_b1
    invoke-virtual {v8}, Ljava/io/BufferedReader;->close()V
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_b4} :catch_b5

    goto :goto_9c

    .line 1036
    :catch_b5
    move-exception v1

    .line 1038
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .end local v1  # "e":Ljava/io/IOException;
    :cond_b9
    move-object v7, v8

    .end local v8  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "reader":Ljava/io/BufferedReader;
    goto :goto_9d

    .line 1027
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v5  # "pingMsg":Ljava/lang/String;
    :catchall_bb
    move-exception v9

    :goto_bc
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1028
    if-eqz v6, :cond_c4

    .line 1029
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    .line 1030
    const/4 v6, 0x0

    .line 1032
    :cond_c4
    if-eqz v7, :cond_ca

    .line 1034
    :try_start_c6
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_c9
    .catch Ljava/io/IOException; {:try_start_c6 .. :try_end_c9} :catch_d0

    .line 1035
    const/4 v7, 0x0

    .line 1027
    :cond_ca
    :goto_ca
    throw v9

    .line 1036
    :catch_cb
    move-exception v1

    .line 1038
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9d

    .line 1036
    .end local v1  # "e":Ljava/io/IOException;
    :catch_d0
    move-exception v1

    .line 1038
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_ca

    .line 1027
    .end local v1  # "e":Ljava/io/IOException;
    .end local v7  # "reader":Ljava/io/BufferedReader;
    .restart local v2  # "ip":Ljava/lang/String;
    .restart local v3  # "line":Ljava/lang/String;
    .restart local v5  # "pingMsg":Ljava/lang/String;
    .restart local v8  # "reader":Ljava/io/BufferedReader;
    :catchall_d5
    move-exception v9

    move-object v7, v8

    .end local v8  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "reader":Ljava/io/BufferedReader;
    goto :goto_bc

    .line 1024
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v5  # "pingMsg":Ljava/lang/String;
    :catch_d8
    move-exception v9

    goto :goto_8f
.end method
