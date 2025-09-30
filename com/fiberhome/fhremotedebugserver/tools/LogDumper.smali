.class public Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;
.super Ljava/lang/Thread;
.source "LogDumper.java"


# instance fields
.field private cmds:Ljava/lang/String;

.field private logcatProc:Ljava/lang/Process;

.field private mReader:Ljava/io/BufferedReader;

.field private mRunning:Z

.field private mclientSocket:Ljava/net/Socket;

.field private out:Ljava/io/PrintWriter;


# direct methods
.method public constructor <init>(Ljava/net/Socket;)V
    .registers 4
    .param p1, "clientSocket"  # Ljava/net/Socket;

    .prologue
    const/4 v1, 0x0

    .line 23
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 13
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mRunning:Z

    .line 15
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->cmds:Ljava/lang/String;

    .line 17
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->out:Ljava/io/PrintWriter;

    .line 24
    const-string v0, "logcat"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->cmds:Ljava/lang/String;

    .line 25
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mclientSocket:Ljava/net/Socket;

    .line 26
    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 38
    :try_start_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    const-string v4, "logcat -c"

    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    .line 39
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->cmds:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3

    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    .line 40
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    iget-object v5, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v5, 0x400

    invoke-direct {v3, v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    .line 41
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mclientSocket:Ljava/net/Socket;

    if-eqz v3, :cond_9d

    .line 42
    new-instance v2, Ljava/io/PrintWriter;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mclientSocket:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    .line 43
    .local v2, "out":Ljava/io/PrintWriter;
    const/4 v1, 0x0

    .line 44
    .local v1, "line":Ljava/lang/String;
    :cond_3c
    :goto_3c
    iget-boolean v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mRunning:Z

    if-eqz v3, :cond_9d

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9d

    .line 45
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_3c

    .line 48
    if-eqz v2, :cond_3c

    .line 49
    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_53} :catch_54
    .catchall {:try_start_2 .. :try_end_53} :catchall_7a

    goto :goto_3c

    .line 53
    .end local v1  # "line":Ljava/lang/String;
    .end local v2  # "out":Ljava/io/PrintWriter;
    :catch_54
    move-exception v0

    .line 54
    .local v0, "e":Ljava/io/IOException;
    :try_start_55
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_7a

    .line 56
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    if-eqz v3, :cond_65

    .line 57
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 58
    iput-object v7, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    .line 59
    sput v6, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 61
    :cond_65
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v3, :cond_74

    .line 63
    :try_start_69
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 64
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    .line 65
    const/4 v3, 0x0

    sput v3, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_69 .. :try_end_74} :catch_c0

    .line 71
    .end local v0  # "e":Ljava/io/IOException;
    :cond_74
    :goto_74
    return-void

    .line 66
    :catch_75
    move-exception v0

    .line 67
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 56
    .end local v0  # "e":Ljava/io/IOException;
    :cond_79
    :goto_79
    throw v3

    :catchall_7a
    move-exception v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    if-eqz v4, :cond_88

    .line 57
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->destroy()V

    .line 58
    iput-object v7, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    .line 59
    sput v6, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 61
    :cond_88
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v4, :cond_79

    .line 63
    :try_start_8c
    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 64
    const/4 v4, 0x0

    iput-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    .line 65
    const/4 v4, 0x0

    sput v4, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_97} :catch_75

    goto :goto_79

    .line 66
    :catch_98
    move-exception v0

    .line 67
    .restart local v0  # "e":Ljava/io/IOException;
    :goto_99
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_74

    .line 56
    .end local v0  # "e":Ljava/io/IOException;
    :cond_9d
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    if-eqz v3, :cond_aa

    .line 57
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 58
    iput-object v7, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->logcatProc:Ljava/lang/Process;

    .line 59
    sput v6, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 61
    :cond_aa
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v3, :cond_74

    .line 63
    :try_start_ae
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b0} :catch_98

    :try_start_b0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_b3} :catch_bc

    .line 64
    const/4 v3, 0x0

    :try_start_b4
    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_b6
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_b6} :catch_be

    .line 65
    const/4 v3, 0x0

    :try_start_b7
    sput v3, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_b9} :catch_ba

    goto :goto_74

    .line 66
    :catch_ba
    move-exception v0

    goto :goto_99

    :catch_bc
    move-exception v0

    goto :goto_99

    :catch_be
    move-exception v0

    goto :goto_99

    .restart local v0  # "e":Ljava/io/IOException;
    :catch_c0
    move-exception v0

    goto :goto_99
.end method

.method public stopLogs()V
    .registers 2

    .prologue
    .line 32
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LogDumper;->mRunning:Z

    .line 33
    return-void
.end method
