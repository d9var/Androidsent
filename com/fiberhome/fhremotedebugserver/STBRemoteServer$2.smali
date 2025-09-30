.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;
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
    .line 565
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 22

    .prologue
    .line 569
    const/high16 v5, 0x100000

    .line 570
    .local v5, "bufferSize":I
    new-array v4, v5, [B

    .line 571
    .local v4, "buffer":[B
    const/4 v9, 0x0

    .line 572
    .local v9, "imagefiledest":Ljava/io/File;
    const/4 v11, 0x0

    .line 573
    .local v11, "in":Ljava/io/DataInputStream;
    const/4 v2, 0x0

    .line 574
    .local v2, "brFile":Ljava/io/BufferedOutputStream;
    const-wide/16 v6, 0x0

    .line 575
    .local v6, "countRead":J
    const/4 v14, 0x0

    .line 577
    .local v14, "serverSocketUS":Ljava/net/ServerSocket;
    :try_start_a
    new-instance v15, Ljava/net/ServerSocket;

    const/16 v17, 0x1f50

    move/from16 v0, v17

    invoke-direct {v15, v0}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_13} :catch_28e
    .catchall {:try_start_a .. :try_end_13} :catchall_285

    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .local v15, "serverSocketUS":Ljava/net/ServerSocket;
    move-object v3, v2

    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .local v3, "brFile":Ljava/io/BufferedOutputStream;
    move-object v10, v9

    .line 579
    .end local v9  # "imagefiledest":Ljava/io/File;
    .local v10, "imagefiledest":Ljava/io/File;
    :goto_15
    :try_start_15
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Thread;->isInterrupted()Z
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1c} :catch_291
    .catchall {:try_start_15 .. :try_end_1c} :catchall_288

    move-result v17

    if-nez v17, :cond_264

    .line 581
    :try_start_1f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-virtual {v15}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1902(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)Ljava/net/Socket;

    .line 582
    const-string v17, "STBRemoteServer"

    const-string v18, "serverSocketUS accepted."

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 583
    new-instance v9, Ljava/io/File;

    const-string v17, "/cache/update.zip"

    move-object/from16 v0, v17

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_3c} :catch_29e
    .catchall {:try_start_1f .. :try_end_3c} :catchall_1ea

    .line 584
    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    :try_start_3c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    new-instance v18, Ljava/io/FileOutputStream;

    const/16 v19, 0x0

    move-object/from16 v0, v18

    move/from16 v1, v19

    invoke-direct {v0, v9, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-static/range {v17 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2002(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/io/FileOutputStream;)Ljava/io/FileOutputStream;

    .line 585
    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v17, Ljava/io/FileOutputStream;

    move-object/from16 v0, v17

    invoke-direct {v0, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object/from16 v0, v17

    invoke-direct {v2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_5e} :catch_2a3
    .catchall {:try_start_3c .. :try_end_5e} :catchall_297

    .line 586
    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    :try_start_5e
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1900(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v18

    move-object/from16 v0, v18

    move-object/from16 v1, v17

    iput-object v0, v1, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareStream:Ljava/io/InputStream;

    .line 587
    const/4 v13, 0x0

    .line 588
    .local v13, "read":I
    :goto_79
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareStream:Ljava/io/InputStream;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v13

    if-lez v13, :cond_f8

    .line 589
    const/16 v17, 0x0

    move/from16 v0, v17

    invoke-virtual {v2, v4, v0, v13}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 590
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_97} :catch_98
    .catchall {:try_start_5e .. :try_end_97} :catchall_29b

    goto :goto_79

    .line 594
    .end local v13  # "read":I
    :catch_98
    move-exception v8

    .line 595
    .local v8, "e":Ljava/io/IOException;
    :goto_99
    :try_start_99
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_29b

    .line 598
    :try_start_9c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    if-eqz v17, :cond_b5

    .line 599
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    .line 601
    :cond_b5
    if-eqz v2, :cond_ba

    .line 602
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    .line 604
    :cond_ba
    if-eqz v11, :cond_bf

    .line 605
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V

    .line 608
    :cond_bf
    new-instance v12, Landroid/os/Message;

    invoke-direct {v12}, Landroid/os/Message;-><init>()V

    .line 609
    .local v12, "msg":Landroid/os/Message;
    const-string v17, "STBRemoteServer"

    const-string v18, "Message Send"

    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 610
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->getInstance()Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    move-result-object v17

    const-string v18, "/cache/update.zip"

    invoke-virtual/range {v17 .. v18}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkHardwareVer(Ljava/lang/String;)Z

    move-result v16

    .line 611
    .local v16, "updatecheck":Z
    if-eqz v16, :cond_254

    .line 612
    const/16 v17, 0x1

    move/from16 v0, v17

    iput v0, v12, Landroid/os/Message;->what:I

    .line 616
    :goto_e5
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Landroid/os/Handler;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v0, v12}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_f4
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_f4} :catch_24e
    .catchall {:try_start_9c .. :try_end_f4} :catchall_1a8

    .end local v8  # "e":Ljava/io/IOException;
    .end local v12  # "msg":Landroid/os/Message;
    .end local v16  # "updatecheck":Z
    :goto_f4
    move-object v3, v2

    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v10, v9

    .line 619
    .end local v9  # "imagefiledest":Ljava/io/File;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    goto/16 :goto_15

    .line 592
    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    .restart local v13  # "read":I
    :cond_f8
    :try_start_f8
    const-string v17, "STBRemoteServer"

    new-instance v18, Ljava/lang/StringBuilder;

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    const-string v19, "countRead "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v17 .. v18}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1900(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_11f
    .catch Ljava/io/IOException; {:try_start_f8 .. :try_end_11f} :catch_98
    .catchall {:try_start_f8 .. :try_end_11f} :catchall_29b

    .line 598
    :try_start_11f
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    if-eqz v17, :cond_138

    .line 599
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V

    .line 601
    :cond_138
    if-eqz v2, :cond_13d

    .line 602
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    .line 604
    :cond_13d
    if-eqz v11, :cond_142

    .line 605
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V

    .line 608
    :cond_142
    new-instance v12, Landroid/os/Message;

    invoke-direct {v12}, Landroid/os/Message;-><init>()V

    .line 609
    .restart local v12  # "msg":Landroid/os/Message;
    const-string v17, "STBRemoteServer"

    const-string v18, "Message Send"

    const/16 v19, 0x0

    move/from16 v0, v19

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v19, v0

    invoke-static/range {v17 .. v19}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 610
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->getInstance()Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    move-result-object v17

    const-string v18, "/cache/update.zip"

    invoke-virtual/range {v17 .. v18}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkHardwareVer(Ljava/lang/String;)Z

    move-result v16

    .line 611
    .restart local v16  # "updatecheck":Z
    if-eqz v16, :cond_25c

    .line 612
    const/16 v17, 0x1

    move/from16 v0, v17

    iput v0, v12, Landroid/os/Message;->what:I

    .line 616
    :goto_168
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Landroid/os/Handler;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v0, v12}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_177
    .catch Ljava/io/IOException; {:try_start_11f .. :try_end_177} :catch_179
    .catchall {:try_start_11f .. :try_end_177} :catchall_1a8

    goto/16 :goto_f4

    .line 617
    .end local v12  # "msg":Landroid/os/Message;
    .end local v16  # "updatecheck":Z
    :catch_179
    move-exception v8

    .line 618
    .restart local v8  # "e":Ljava/io/IOException;
    :try_start_17a
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_17d
    .catch Ljava/io/IOException; {:try_start_17a .. :try_end_17d} :catch_17f
    .catchall {:try_start_17a .. :try_end_17d} :catchall_1a8

    goto/16 :goto_f4

    .line 622
    .end local v8  # "e":Ljava/io/IOException;
    .end local v13  # "read":I
    :catch_17f
    move-exception v8

    move-object v14, v15

    .line 623
    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v8  # "e":Ljava/io/IOException;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    :goto_181
    :try_start_181
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_184
    .catchall {:try_start_181 .. :try_end_184} :catchall_285

    .line 626
    :try_start_184
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    if-eqz v17, :cond_19d

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V
    :try_end_19d
    .catch Ljava/io/IOException; {:try_start_184 .. :try_end_19d} :catch_1e0

    .line 632
    :cond_19d
    :goto_19d
    if-eqz v14, :cond_1a2

    .line 634
    :try_start_19f
    invoke-virtual {v14}, Ljava/net/ServerSocket;->close()V
    :try_end_1a2
    .catch Ljava/io/IOException; {:try_start_19f .. :try_end_1a2} :catch_1e5

    .line 640
    .end local v8  # "e":Ljava/io/IOException;
    :cond_1a2
    :goto_1a2
    return-void

    .line 617
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catch_1a3
    move-exception v8

    .line 618
    .restart local v8  # "e":Ljava/io/IOException;
    :try_start_1a4
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    .line 597
    .end local v8  # "e":Ljava/io/IOException;
    :goto_1a7
    throw v17
    :try_end_1a8
    .catch Ljava/io/IOException; {:try_start_1a4 .. :try_end_1a8} :catch_17f
    .catchall {:try_start_1a4 .. :try_end_1a8} :catchall_1a8

    .line 625
    :catchall_1a8
    move-exception v17

    move-object v14, v15

    .line 626
    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    :goto_1aa
    :try_start_1aa
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v18

    if-eqz v18, :cond_1c3

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/io/FileOutputStream;->close()V
    :try_end_1c3
    .catch Ljava/io/IOException; {:try_start_1aa .. :try_end_1c3} :catch_1d6

    .line 632
    :cond_1c3
    :goto_1c3
    if-eqz v14, :cond_1c8

    .line 634
    :try_start_1c5
    invoke-virtual {v14}, Ljava/net/ServerSocket;->close()V
    :try_end_1c8
    .catch Ljava/io/IOException; {:try_start_1c5 .. :try_end_1c8} :catch_1db

    .line 625
    :cond_1c8
    :goto_1c8
    throw v17

    .line 629
    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catch_1c9
    move-exception v8

    .line 630
    .restart local v8  # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    .line 632
    .end local v8  # "e":Ljava/io/IOException;
    :cond_1cd
    :goto_1cd
    if-eqz v15, :cond_1d2

    .line 634
    :try_start_1cf
    invoke-virtual {v15}, Ljava/net/ServerSocket;->close()V
    :try_end_1d2
    .catch Ljava/io/IOException; {:try_start_1cf .. :try_end_1d2} :catch_27f

    :cond_1d2
    :goto_1d2
    move-object v14, v15

    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v9, v10

    .line 639
    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    goto :goto_1a2

    .line 629
    :catch_1d6
    move-exception v8

    .line 630
    .restart local v8  # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1c3

    .line 635
    .end local v8  # "e":Ljava/io/IOException;
    :catch_1db
    move-exception v8

    .line 636
    .restart local v8  # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1c8

    .line 629
    :catch_1e0
    move-exception v8

    .line 630
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_19d

    .line 635
    :catch_1e5
    move-exception v8

    .line 636
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1a2

    .line 597
    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v8  # "e":Ljava/io/IOException;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catchall_1ea
    move-exception v17

    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v9, v10

    .line 598
    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    :goto_1ed
    :try_start_1ed
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v18

    if-eqz v18, :cond_206

    .line 599
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/io/FileOutputStream;->close()V

    .line 601
    :cond_206
    if-eqz v2, :cond_20b

    .line 602
    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    .line 604
    :cond_20b
    if-eqz v11, :cond_210

    .line 605
    invoke-virtual {v11}, Ljava/io/DataInputStream;->close()V

    .line 608
    :cond_210
    new-instance v12, Landroid/os/Message;

    invoke-direct {v12}, Landroid/os/Message;-><init>()V

    .line 609
    .restart local v12  # "msg":Landroid/os/Message;
    const-string v18, "STBRemoteServer"

    const-string v19, "Message Send"

    const/16 v20, 0x0

    move/from16 v0, v20

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v20, v0

    invoke-static/range {v18 .. v20}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 610
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->getInstance()Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    move-result-object v18

    const-string v19, "/cache/update.zip"

    invoke-virtual/range {v18 .. v19}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkHardwareVer(Ljava/lang/String;)Z

    move-result v16

    .line 611
    .restart local v16  # "updatecheck":Z
    if-eqz v16, :cond_247

    .line 612
    const/16 v18, 0x1

    move/from16 v0, v18

    iput v0, v12, Landroid/os/Message;->what:I

    .line 616
    :goto_236
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v18, v0

    invoke-static/range {v18 .. v18}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Landroid/os/Handler;

    move-result-object v18

    move-object/from16 v0, v18

    invoke-virtual {v0, v12}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_1a7

    .line 614
    :cond_247
    const/16 v18, 0x2

    move/from16 v0, v18

    iput v0, v12, Landroid/os/Message;->what:I
    :try_end_24d
    .catch Ljava/io/IOException; {:try_start_1ed .. :try_end_24d} :catch_1a3
    .catchall {:try_start_1ed .. :try_end_24d} :catchall_1a8

    goto :goto_236

    .line 617
    .end local v12  # "msg":Landroid/os/Message;
    .end local v16  # "updatecheck":Z
    .restart local v8  # "e":Ljava/io/IOException;
    :catch_24e
    move-exception v8

    .line 618
    :try_start_24f
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V
    :try_end_252
    .catch Ljava/io/IOException; {:try_start_24f .. :try_end_252} :catch_17f
    .catchall {:try_start_24f .. :try_end_252} :catchall_1a8

    goto/16 :goto_f4

    .line 614
    .restart local v12  # "msg":Landroid/os/Message;
    .restart local v16  # "updatecheck":Z
    :cond_254
    const/16 v17, 0x2

    :try_start_256
    move/from16 v0, v17

    iput v0, v12, Landroid/os/Message;->what:I
    :try_end_25a
    .catch Ljava/io/IOException; {:try_start_256 .. :try_end_25a} :catch_24e
    .catchall {:try_start_256 .. :try_end_25a} :catchall_1a8

    goto/16 :goto_e5

    .end local v8  # "e":Ljava/io/IOException;
    .restart local v13  # "read":I
    :cond_25c
    const/16 v17, 0x2

    :try_start_25e
    move/from16 v0, v17

    iput v0, v12, Landroid/os/Message;->what:I
    :try_end_262
    .catch Ljava/io/IOException; {:try_start_25e .. :try_end_262} :catch_179
    .catchall {:try_start_25e .. :try_end_262} :catchall_1a8

    goto/16 :goto_168

    .line 626
    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .end local v12  # "msg":Landroid/os/Message;
    .end local v13  # "read":I
    .end local v16  # "updatecheck":Z
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    :cond_264
    :try_start_264
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    if-eqz v17, :cond_1cd

    .line 627
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v17}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/io/FileOutputStream;->close()V
    :try_end_27d
    .catch Ljava/io/IOException; {:try_start_264 .. :try_end_27d} :catch_1c9

    goto/16 :goto_1cd

    .line 635
    :catch_27f
    move-exception v8

    .line 636
    .restart local v8  # "e":Ljava/io/IOException;
    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_1d2

    .line 625
    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v8  # "e":Ljava/io/IOException;
    .end local v10  # "imagefiledest":Ljava/io/File;
    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    :catchall_285
    move-exception v17

    goto/16 :goto_1aa

    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catchall_288
    move-exception v17

    move-object v14, v15

    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v9, v10

    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    goto/16 :goto_1aa

    .line 622
    :catch_28e
    move-exception v8

    goto/16 :goto_181

    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catch_291
    move-exception v8

    move-object v14, v15

    .end local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v9, v10

    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    goto/16 :goto_181

    .line 597
    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v14  # "serverSocketUS":Ljava/net/ServerSocket;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v15  # "serverSocketUS":Ljava/net/ServerSocket;
    :catchall_297
    move-exception v17

    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    goto/16 :goto_1ed

    :catchall_29b
    move-exception v17

    goto/16 :goto_1ed

    .line 594
    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .end local v9  # "imagefiledest":Ljava/io/File;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v10  # "imagefiledest":Ljava/io/File;
    :catch_29e
    move-exception v8

    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    move-object v9, v10

    .end local v10  # "imagefiledest":Ljava/io/File;
    .restart local v9  # "imagefiledest":Ljava/io/File;
    goto/16 :goto_99

    .end local v2  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v3  # "brFile":Ljava/io/BufferedOutputStream;
    :catch_2a3
    move-exception v8

    move-object v2, v3

    .end local v3  # "brFile":Ljava/io/BufferedOutputStream;
    .restart local v2  # "brFile":Ljava/io/BufferedOutputStream;
    goto/16 :goto_99
.end method
