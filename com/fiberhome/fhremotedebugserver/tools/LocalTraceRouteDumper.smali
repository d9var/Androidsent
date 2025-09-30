.class public Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;
.super Ljava/lang/Thread;
.source "LocalTraceRouteDumper.java"


# static fields
.field private static cmds:Ljava/lang/String;


# instance fields
.field private mReader:Ljava/io/BufferedReader;

.field private mRunning:Z

.field private mcontext:Landroid/content/Context;

.field private mtraceRoute:Ljava/lang/String;

.field private traceRouteProc:Ljava/lang/Process;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 15
    const-string v0, "traceroute -q 4 "

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->cmds:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "traceRoutefile"  # Ljava/lang/String;

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 13
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    .line 14
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mRunning:Z

    .line 24
    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mtraceRoute:Ljava/lang/String;

    .line 25
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mcontext:Landroid/content/Context;

    .line 26
    return-void
.end method

.method private static appendARPInfo(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p0, "fileName"  # Ljava/lang/String;
    .param p1, "content"  # Ljava/lang/String;

    .prologue
    .line 68
    const/4 v1, 0x0

    .line 70
    .local v1, "writer":Ljava/io/FileWriter;
    :try_start_1
    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_7} :catch_11
    .catchall {:try_start_1 .. :try_end_7} :catchall_20

    .line 71
    .end local v1  # "writer":Ljava/io/FileWriter;
    .local v2, "writer":Ljava/io/FileWriter;
    :try_start_7
    invoke-virtual {v2, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_a} :catch_34
    .catchall {:try_start_7 .. :try_end_a} :catchall_31

    .line 76
    if-eqz v2, :cond_f

    .line 77
    :try_start_c
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_f} :catch_2c

    :cond_f
    :goto_f
    move-object v1, v2

    .line 83
    .end local v2  # "writer":Ljava/io/FileWriter;
    .restart local v1  # "writer":Ljava/io/FileWriter;
    :cond_10
    :goto_10
    return-void

    .line 72
    :catch_11
    move-exception v0

    .line 73
    .local v0, "e":Ljava/io/IOException;
    :goto_12
    :try_start_12
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_20

    .line 76
    if-eqz v1, :cond_10

    .line 77
    :try_start_17
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_1b

    goto :goto_10

    .line 79
    :catch_1b
    move-exception v0

    .line 80
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_10

    .line 75
    .end local v0  # "e":Ljava/io/IOException;
    :catchall_20
    move-exception v3

    .line 76
    :goto_21
    if-eqz v1, :cond_26

    .line 77
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_26} :catch_27

    .line 75
    :cond_26
    :goto_26
    throw v3

    .line 79
    :catch_27
    move-exception v0

    .line 80
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_26

    .line 79
    .end local v0  # "e":Ljava/io/IOException;
    .end local v1  # "writer":Ljava/io/FileWriter;
    .restart local v2  # "writer":Ljava/io/FileWriter;
    :catch_2c
    move-exception v0

    .line 80
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_f

    .line 75
    .end local v0  # "e":Ljava/io/IOException;
    :catchall_31
    move-exception v3

    move-object v1, v2

    .end local v2  # "writer":Ljava/io/FileWriter;
    .restart local v1  # "writer":Ljava/io/FileWriter;
    goto :goto_21

    .line 72
    .end local v1  # "writer":Ljava/io/FileWriter;
    .restart local v2  # "writer":Ljava/io/FileWriter;
    :catch_34
    move-exception v0

    move-object v1, v2

    .end local v2  # "writer":Ljava/io/FileWriter;
    .restart local v1  # "writer":Ljava/io/FileWriter;
    goto :goto_12
.end method

.method private static clearFolder(Ljava/io/File;)V
    .registers 5
    .param p0, "file"  # Ljava/io/File;

    .prologue
    .line 98
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 99
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 100
    .local v0, "childFiles":[Ljava/io/File;
    if-eqz v0, :cond_f

    array-length v3, v0

    if-nez v3, :cond_10

    .line 117
    .end local v0  # "childFiles":[Ljava/io/File;
    :cond_f
    :goto_f
    return-void

    .line 104
    .restart local v0  # "childFiles":[Ljava/io/File;
    :cond_10
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_11
    array-length v3, v0

    if-ge v2, v3, :cond_f

    .line 105
    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 104
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 110
    .end local v0  # "childFiles":[Ljava/io/File;
    .end local v2  # "i":I
    :cond_1c
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 112
    :try_start_1f
    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_f

    .line 113
    :catch_23
    move-exception v1

    .line 114
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_f
.end method

.method private static existFile(Ljava/lang/String;)V
    .registers 3
    .param p0, "filepath"  # Ljava/lang/String;

    .prologue
    .line 86
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 87
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 88
    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->clearFolder(Ljava/io/File;)V

    .line 95
    :goto_e
    return-void

    .line 91
    :cond_f
    :try_start_f
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_13

    goto :goto_e

    .line 92
    :catch_13
    move-exception v1

    goto :goto_e
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 37
    :try_start_1
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    sget-object v3, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->cmds:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    .line 38
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    invoke-virtual {v4}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v4, 0x400

    invoke-direct {v2, v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    .line 39
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mtraceRoute:Ljava/lang/String;

    if-eqz v2, :cond_82

    .line 40
    const/4 v1, 0x0

    .line 41
    .local v1, "line":Ljava/lang/String;
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mtraceRoute:Ljava/lang/String;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->existFile(Ljava/lang/String;)V

    .line 42
    :cond_2b
    :goto_2b
    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mRunning:Z

    if-eqz v2, :cond_82

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_82

    .line 43
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_2b

    .line 46
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mtraceRoute:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->appendARPInfo(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_42} :catch_43
    .catchall {:try_start_1 .. :try_end_42} :catchall_64

    goto :goto_2b

    .line 49
    .end local v1  # "line":Ljava/lang/String;
    :catch_43
    move-exception v0

    .line 50
    .local v0, "e":Ljava/io/IOException;
    :try_start_44
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_64

    .line 52
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    if-eqz v2, :cond_52

    .line 53
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 54
    iput-object v5, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    .line 56
    :cond_52
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v2, :cond_5e

    .line 58
    :try_start_56
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 59
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_5e} :catch_9e

    .line 65
    .end local v0  # "e":Ljava/io/IOException;
    :cond_5e
    :goto_5e
    return-void

    .line 60
    :catch_5f
    move-exception v0

    .line 61
    .restart local v0  # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 52
    .end local v0  # "e":Ljava/io/IOException;
    :cond_63
    :goto_63
    throw v2

    :catchall_64
    move-exception v2

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    if-eqz v3, :cond_70

    .line 53
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 54
    iput-object v5, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    .line 56
    :cond_70
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v3, :cond_63

    .line 58
    :try_start_74
    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 59
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_7c} :catch_5f

    goto :goto_63

    .line 60
    :catch_7d
    move-exception v0

    .line 61
    .restart local v0  # "e":Ljava/io/IOException;
    :goto_7e
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_5e

    .line 52
    .end local v0  # "e":Ljava/io/IOException;
    :cond_82
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    if-eqz v2, :cond_8d

    .line 53
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 54
    iput-object v5, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->traceRouteProc:Ljava/lang/Process;

    .line 56
    :cond_8d
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;

    if-eqz v2, :cond_5e

    .line 58
    :try_start_91
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_93
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_93} :catch_7d

    :try_start_93
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_96
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_96} :catch_9c

    .line 59
    const/4 v2, 0x0

    :try_start_97
    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mReader:Ljava/io/BufferedReader;
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_99} :catch_9a

    goto :goto_5e

    .line 60
    :catch_9a
    move-exception v0

    goto :goto_7e

    :catch_9c
    move-exception v0

    goto :goto_7e

    .restart local v0  # "e":Ljava/io/IOException;
    :catch_9e
    move-exception v0

    goto :goto_7e
.end method

.method public stopTraceRoute()V
    .registers 2

    .prologue
    .line 31
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->mRunning:Z

    .line 32
    return-void
.end method
