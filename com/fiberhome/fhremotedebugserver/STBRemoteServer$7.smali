.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;
.super Ljava/lang/Object;
.source "STBRemoteServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->startTraceroute(Ljava/net/Socket;Ljava/lang/String;)V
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
    .line 1049
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;->val$msg:Ljava/lang/String;

    iput-object p3, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;->val$clientSocket:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .prologue
    const/4 v12, 0x0

    .line 1052
    const-string v9, "STBRemoteServer"

    const-string v10, " ###startTraceroute(): "

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1053
    const/16 v0, 0x160

    .line 1054
    .local v0, "cmdID":I
    const-string v4, ""

    .line 1055
    .local v4, "msgBuffer":Ljava/lang/String;
    const/4 v8, 0x0

    .line 1056
    .local v8, "tracePro":Ljava/lang/Process;
    const/4 v5, 0x0

    .line 1058
    .local v5, "reader":Ljava/io/BufferedReader;
    :try_start_10
    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;->val$msg:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1059
    .local v2, "ip":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "/system/bin/opt/bin/traceroute "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1060
    .local v7, "traceMsg":Ljava/lang/String;
    const-string v9, "STBRemoteServer"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, " traceMsg: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1061
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v8

    .line 1062
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v9, Ljava/io/InputStreamReader;

    invoke-virtual {v8}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v10, 0x400

    invoke-direct {v6, v9, v10}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_5c} :catch_e1
    .catchall {:try_start_10 .. :try_end_5c} :catchall_c4

    .line 1063
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .local v6, "reader":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 1064
    .local v3, "line":Ljava/lang/String;
    :goto_5d
    :try_start_5d
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a7

    .line 1065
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

    .line 1066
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
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_95} :catch_96
    .catchall {:try_start_5d .. :try_end_95} :catchall_de

    goto :goto_5d

    .line 1070
    :catch_96
    move-exception v9

    move-object v5, v6

    .line 1073
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v6  # "reader":Ljava/io/BufferedReader;
    .end local v7  # "traceMsg":Ljava/lang/String;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    :goto_98
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1074
    if-eqz v8, :cond_a0

    .line 1075
    invoke-virtual {v8}, Ljava/lang/Process;->destroy()V

    .line 1076
    const/4 v8, 0x0

    .line 1078
    :cond_a0
    if-eqz v5, :cond_a6

    .line 1080
    :try_start_a2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_a5
    .catch Ljava/io/IOException; {:try_start_a2 .. :try_end_a5} :catch_d4

    .line 1081
    .end local v5  # "reader":Ljava/io/BufferedReader;
    :goto_a5
    const/4 v5, 0x0

    .line 1088
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    :cond_a6
    :goto_a6
    return-void

    .line 1069
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .restart local v2  # "ip":Ljava/lang/String;
    .restart local v3  # "line":Ljava/lang/String;
    .restart local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "traceMsg":Ljava/lang/String;
    :cond_a7
    :try_start_a7
    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;->val$clientSocket:Ljava/net/Socket;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    invoke-static {v9, v0, v4, v10}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_b0} :catch_96
    .catchall {:try_start_a7 .. :try_end_b0} :catchall_de

    .line 1073
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1074
    if-eqz v8, :cond_b8

    .line 1075
    invoke-virtual {v8}, Ljava/lang/Process;->destroy()V

    .line 1076
    const/4 v8, 0x0

    .line 1078
    :cond_b8
    if-eqz v6, :cond_c2

    .line 1080
    :try_start_ba
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_bd} :catch_be

    goto :goto_a5

    .line 1082
    :catch_be
    move-exception v1

    .line 1084
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .end local v1  # "e":Ljava/io/IOException;
    :cond_c2
    move-object v5, v6

    .end local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    goto :goto_a6

    .line 1073
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v7  # "traceMsg":Ljava/lang/String;
    :catchall_c4
    move-exception v9

    :goto_c5
    sput v12, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1074
    if-eqz v8, :cond_cd

    .line 1075
    invoke-virtual {v8}, Ljava/lang/Process;->destroy()V

    .line 1076
    const/4 v8, 0x0

    .line 1078
    :cond_cd
    if-eqz v5, :cond_d3

    .line 1080
    :try_start_cf
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_d2
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_d2} :catch_d9

    .line 1081
    const/4 v5, 0x0

    .line 1073
    :cond_d3
    :goto_d3
    throw v9

    .line 1082
    :catch_d4
    move-exception v1

    .line 1084
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_a6

    .line 1082
    .end local v1  # "e":Ljava/io/IOException;
    :catch_d9
    move-exception v1

    .line 1084
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_d3

    .line 1073
    .end local v1  # "e":Ljava/io/IOException;
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .restart local v2  # "ip":Ljava/lang/String;
    .restart local v3  # "line":Ljava/lang/String;
    .restart local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "traceMsg":Ljava/lang/String;
    :catchall_de
    move-exception v9

    move-object v5, v6

    .end local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    goto :goto_c5

    .line 1070
    .end local v2  # "ip":Ljava/lang/String;
    .end local v3  # "line":Ljava/lang/String;
    .end local v7  # "traceMsg":Ljava/lang/String;
    :catch_e1
    move-exception v9

    goto :goto_98
.end method
