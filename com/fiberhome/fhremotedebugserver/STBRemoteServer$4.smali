.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;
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
    .line 715
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 28

    .prologue
    .line 717
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "collectImgcn in............imgPathcn: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v25, v0

    invoke-static/range {v25 .. v25}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 718
    const/4 v15, 0x0

    .line 719
    .local v15, "fis":Ljava/io/FileInputStream;
    const/4 v8, 0x0

    .line 721
    .local v8, "dos":Ljava/io/DataOutputStream;
    :try_start_24
    new-instance v9, Ljava/io/DataOutputStream;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v23

    move-object/from16 v0, v23

    invoke-direct {v9, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_39} :catch_291
    .catchall {:try_start_24 .. :try_end_39} :catchall_263

    .line 722
    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .local v9, "dos":Ljava/io/DataOutputStream;
    :try_start_39
    new-instance v7, Ljava/io/File;

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$1100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;

    move-result-object v23

    move-object/from16 v0, v23

    invoke-direct {v7, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 723
    .local v7, "dir":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v23

    if-nez v23, :cond_7a

    .line 724
    sget-object v23, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v24, "dir is not exists !"

    invoke-virtual/range {v23 .. v24}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 725
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v23}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/net/Socket;->close()V
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_64} :catch_22b
    .catchall {:try_start_39 .. :try_end_64} :catchall_289

    .line 808
    const-string v23, "STBRemoteServer"

    const-string v24, "finally ... cillectimgcn..."

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 809
    if-eqz v15, :cond_78

    .line 811
    :try_start_75
    invoke-virtual {v15}, Ljava/io/FileInputStream;->close()V
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_78} :catch_27e

    :cond_78
    :goto_78
    move-object v8, v9

    .line 817
    .end local v7  # "dir":Ljava/io/File;
    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    :cond_79
    :goto_79
    return-void

    .line 728
    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .restart local v7  # "dir":Ljava/io/File;
    .restart local v9  # "dos":Ljava/io/DataOutputStream;
    :cond_7a
    :try_start_7a
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v23

    if-eqz v23, :cond_24c

    .line 729
    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v14

    .line 730
    .local v14, "files":[Ljava/io/File;
    const/4 v6, 0x0

    .line 731
    .local v6, "count":I
    const/16 v18, 0x0

    .line 732
    .local v18, "j":I
    const/16 v18, 0x0

    :goto_89
    array-length v0, v14

    move/from16 v23, v0

    move/from16 v0, v18

    move/from16 v1, v23

    if-ge v0, v1, :cond_bb

    .line 733
    aget-object v23, v14, v18

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->isDirectory()Z

    move-result v23

    if-nez v23, :cond_b8

    aget-object v23, v14, v18

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v23

    const-string v24, "jpg"

    invoke-virtual/range {v23 .. v24}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_b6

    aget-object v23, v14, v18

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v23

    const-string v24, "png"

    invoke-virtual/range {v23 .. v24}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_b8

    .line 735
    :cond_b6
    add-int/lit8 v6, v6, 0x1

    .line 732
    :cond_b8
    add-int/lit8 v18, v18, 0x1

    goto :goto_89

    .line 739
    :cond_bb
    move/from16 v19, v6

    .line 740
    .local v19, "nums":I
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "####&&& file nums : "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    move/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 741
    const/16 v23, 0x4

    move/from16 v0, v23

    new-array v2, v0, [B

    .line 742
    .local v2, "buf":[B
    invoke-static/range {v19 .. v19}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->intToBytes(I)[B

    move-result-object v2

    .line 743
    const/16 v23, 0x0

    array-length v0, v2

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v9, v2, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V

    .line 744
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->flush()V

    .line 745
    const/16 v17, 0x0

    .line 746
    .local v17, "i":I
    const/16 v23, 0x80

    move/from16 v0, v23

    new-array v3, v0, [B

    .line 747
    .local v3, "buf1":[B
    const/16 v23, 0x4

    move/from16 v0, v23

    new-array v4, v0, [B

    .line 748
    .local v4, "buf11":[B
    :goto_100
    array-length v0, v14

    move/from16 v23, v0
    :try_end_103
    .catch Ljava/io/IOException; {:try_start_7a .. :try_end_103} :catch_22b
    .catchall {:try_start_7a .. :try_end_103} :catchall_289

    move/from16 v0, v17

    move/from16 v1, v23

    if-ge v0, v1, :cond_24c

    .line 749
    if-eqz v15, :cond_16f

    .line 751
    :try_start_10b
    const-string v23, "STBRemoteServer"

    const-string v24, "colse fis and set null"

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 752
    invoke-virtual {v15}, Ljava/io/FileInputStream;->close()V
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_10b .. :try_end_11d} :catch_16b
    .catchall {:try_start_10b .. :try_end_11d} :catchall_289

    .line 753
    const/4 v15, 0x0

    move-object/from16 v16, v15

    .line 758
    .end local v15  # "fis":Ljava/io/FileInputStream;
    .local v16, "fis":Ljava/io/FileInputStream;
    :goto_120
    :try_start_120
    aget-object v23, v14, v17

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    .line 759
    .local v12, "filename":Ljava/lang/String;
    aget-object v23, v14, v17

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->length()J

    move-result-wide v23

    invoke-static/range {v23 .. v24}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    .line 760
    .local v11, "filelen":Ljava/lang/String;
    new-instance v23, Ljava/lang/StringBuilder;

    invoke-direct/range {v23 .. v23}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v23

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v23

    const-string v24, ":"

    invoke-virtual/range {v23 .. v24}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v23

    move-object/from16 v0, v23

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v22

    .line 761
    .local v22, "trans":Ljava/lang/String;
    const-string v23, "jpg"

    move-object/from16 v0, v23

    invoke-virtual {v12, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_172

    const-string v23, "png"

    move-object/from16 v0, v23

    invoke-virtual {v12, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_172

    .line 762
    const-string v23, "STBRemoteServer"

    const-string v24, "### file not end with jpg and png"

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_166
    .catch Ljava/io/IOException; {:try_start_120 .. :try_end_166} :catch_293
    .catchall {:try_start_120 .. :try_end_166} :catchall_28c

    .line 763
    add-int/lit8 v17, v17, 0x1

    move-object/from16 v15, v16

    .line 764
    .end local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v15  # "fis":Ljava/io/FileInputStream;
    goto :goto_100

    .line 754
    .end local v11  # "filelen":Ljava/lang/String;
    .end local v12  # "filename":Ljava/lang/String;
    .end local v22  # "trans":Ljava/lang/String;
    :catch_16b
    move-exception v10

    .line 755
    .local v10, "e":Ljava/io/IOException;
    :try_start_16c
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V
    :try_end_16f
    .catch Ljava/io/IOException; {:try_start_16c .. :try_end_16f} :catch_22b
    .catchall {:try_start_16c .. :try_end_16f} :catchall_289

    .end local v10  # "e":Ljava/io/IOException;
    :cond_16f
    move-object/from16 v16, v15

    .end local v15  # "fis":Ljava/io/FileInputStream;
    .restart local v16  # "fis":Ljava/io/FileInputStream;
    goto :goto_120

    .line 766
    .restart local v11  # "filelen":Ljava/lang/String;
    .restart local v12  # "filename":Ljava/lang/String;
    .restart local v22  # "trans":Ljava/lang/String;
    :cond_172
    :try_start_172
    const-string v23, "STBRemoteServer"

    const-string v24, "**** file is end with jpg and png"

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    new-instance v15, Ljava/io/FileInputStream;

    aget-object v23, v14, v17

    move-object/from16 v0, v23

    invoke-direct {v15, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_182
    .catch Ljava/io/IOException; {:try_start_172 .. :try_end_182} :catch_293
    .catchall {:try_start_172 .. :try_end_182} :catchall_28c

    .line 768
    .end local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v15  # "fis":Ljava/io/FileInputStream;
    :try_start_182
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 769
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "buf1.length: "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    array-length v0, v3

    move/from16 v25, v0

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    array-length v13, v3

    .line 772
    .local v13, "filenamelength":I
    invoke-static {v13}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->intToBytes(I)[B

    move-result-object v4

    .line 773
    const/16 v23, 0x0

    array-length v0, v4

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v9, v4, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V

    .line 774
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->flush()V

    .line 776
    const/16 v23, 0x0

    array-length v0, v3

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v1, v24

    invoke-virtual {v9, v3, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V

    .line 777
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->flush()V

    .line 778
    const-string v23, "STBRemoteServer"

    new-instance v24, Ljava/lang/StringBuilder;

    invoke-direct/range {v24 .. v24}, Ljava/lang/StringBuilder;-><init>()V

    const-string v25, "file name : "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    const-string v25, "  file len : "

    invoke-virtual/range {v24 .. v25}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    move-object/from16 v0, v24

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v24

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 780
    const/16 v23, 0x2000

    move/from16 v0, v23

    new-array v5, v0, [B

    .line 782
    .local v5, "buf2":[B
    const/16 v21, 0x0

    .line 785
    .local v21, "total":I
    :cond_1f2
    const/16 v20, 0x0

    .line 786
    .local v20, "read":I
    if-eqz v15, :cond_1fc

    .line 787
    invoke-virtual {v15, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v20

    .line 788
    add-int v21, v21, v20

    .line 790
    :cond_1fc
    const/16 v23, -0x1

    move/from16 v0, v20

    move/from16 v1, v23

    if-ne v0, v1, :cond_20b

    .line 799
    :goto_204
    invoke-virtual {v9}, Ljava/io/DataOutputStream;->flush()V

    .line 801
    add-int/lit8 v17, v17, 0x1

    .line 802
    goto/16 :goto_100

    .line 793
    :cond_20b
    const/16 v23, 0x0

    move/from16 v0, v23

    move/from16 v1, v20

    invoke-virtual {v9, v5, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V

    .line 794
    move/from16 v0, v21

    int-to-long v0, v0

    move-wide/from16 v23, v0

    aget-object v25, v14, v17

    invoke-virtual/range {v25 .. v25}, Ljava/io/File;->length()J

    move-result-wide v25

    cmp-long v23, v23, v25

    if-ltz v23, :cond_1f2

    .line 795
    const-string v23, "STBRemoteServer"

    const-string v24, "read over"

    invoke-static/range {v23 .. v24}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22a
    .catch Ljava/io/IOException; {:try_start_182 .. :try_end_22a} :catch_22b
    .catchall {:try_start_182 .. :try_end_22a} :catchall_289

    goto :goto_204

    .line 805
    .end local v2  # "buf":[B
    .end local v3  # "buf1":[B
    .end local v4  # "buf11":[B
    .end local v5  # "buf2":[B
    .end local v6  # "count":I
    .end local v7  # "dir":Ljava/io/File;
    .end local v11  # "filelen":Ljava/lang/String;
    .end local v12  # "filename":Ljava/lang/String;
    .end local v13  # "filenamelength":I
    .end local v14  # "files":[Ljava/io/File;
    .end local v17  # "i":I
    .end local v18  # "j":I
    .end local v19  # "nums":I
    .end local v20  # "read":I
    .end local v21  # "total":I
    .end local v22  # "trans":Ljava/lang/String;
    :catch_22b
    move-exception v10

    move-object v8, v9

    .line 806
    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    .restart local v10  # "e":Ljava/io/IOException;
    :goto_22d
    :try_start_22d
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V
    :try_end_230
    .catchall {:try_start_22d .. :try_end_230} :catchall_263

    .line 808
    const-string v23, "STBRemoteServer"

    const-string v24, "finally ... cillectimgcn..."

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 809
    if-eqz v15, :cond_79

    .line 811
    :try_start_241
    invoke-virtual {v15}, Ljava/io/FileInputStream;->close()V
    :try_end_244
    .catch Ljava/io/IOException; {:try_start_241 .. :try_end_244} :catch_246

    goto/16 :goto_79

    .line 812
    :catch_246
    move-exception v10

    .line 813
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_79

    .line 808
    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .end local v10  # "e":Ljava/io/IOException;
    .restart local v7  # "dir":Ljava/io/File;
    .restart local v9  # "dos":Ljava/io/DataOutputStream;
    :cond_24c
    const-string v23, "STBRemoteServer"

    const-string v24, "finally ... cillectimgcn..."

    const/16 v25, 0x0

    move/from16 v0, v25

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v25, v0

    invoke-static/range {v23 .. v25}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 809
    if-eqz v15, :cond_260

    .line 811
    :try_start_25d
    invoke-virtual {v15}, Ljava/io/FileInputStream;->close()V
    :try_end_260
    .catch Ljava/io/IOException; {:try_start_25d .. :try_end_260} :catch_284

    :cond_260
    :goto_260
    move-object v8, v9

    .line 816
    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    goto/16 :goto_79

    .line 808
    .end local v7  # "dir":Ljava/io/File;
    :catchall_263
    move-exception v23

    :goto_264
    const-string v24, "STBRemoteServer"

    const-string v25, "finally ... cillectimgcn..."

    const/16 v26, 0x0

    move/from16 v0, v26

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v26, v0

    invoke-static/range {v24 .. v26}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 809
    if-eqz v15, :cond_278

    .line 811
    :try_start_275
    invoke-virtual {v15}, Ljava/io/FileInputStream;->close()V
    :try_end_278
    .catch Ljava/io/IOException; {:try_start_275 .. :try_end_278} :catch_279

    .line 808
    :cond_278
    :goto_278
    throw v23

    .line 812
    :catch_279
    move-exception v10

    .line 813
    .restart local v10  # "e":Ljava/io/IOException;
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_278

    .line 812
    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .end local v10  # "e":Ljava/io/IOException;
    .restart local v7  # "dir":Ljava/io/File;
    .restart local v9  # "dos":Ljava/io/DataOutputStream;
    :catch_27e
    move-exception v10

    .line 813
    .restart local v10  # "e":Ljava/io/IOException;
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_78

    .line 812
    .end local v10  # "e":Ljava/io/IOException;
    :catch_284
    move-exception v10

    .line 813
    .restart local v10  # "e":Ljava/io/IOException;
    invoke-virtual {v10}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_260

    .line 808
    .end local v7  # "dir":Ljava/io/File;
    .end local v10  # "e":Ljava/io/IOException;
    :catchall_289
    move-exception v23

    move-object v8, v9

    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    goto :goto_264

    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .end local v15  # "fis":Ljava/io/FileInputStream;
    .restart local v2  # "buf":[B
    .restart local v3  # "buf1":[B
    .restart local v4  # "buf11":[B
    .restart local v6  # "count":I
    .restart local v7  # "dir":Ljava/io/File;
    .restart local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v14  # "files":[Ljava/io/File;
    .restart local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v17  # "i":I
    .restart local v18  # "j":I
    .restart local v19  # "nums":I
    :catchall_28c
    move-exception v23

    move-object v8, v9

    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    move-object/from16 v15, v16

    .end local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v15  # "fis":Ljava/io/FileInputStream;
    goto :goto_264

    .line 805
    .end local v2  # "buf":[B
    .end local v3  # "buf1":[B
    .end local v4  # "buf11":[B
    .end local v6  # "count":I
    .end local v7  # "dir":Ljava/io/File;
    .end local v14  # "files":[Ljava/io/File;
    .end local v17  # "i":I
    .end local v18  # "j":I
    .end local v19  # "nums":I
    :catch_291
    move-exception v10

    goto :goto_22d

    .end local v8  # "dos":Ljava/io/DataOutputStream;
    .end local v15  # "fis":Ljava/io/FileInputStream;
    .restart local v2  # "buf":[B
    .restart local v3  # "buf1":[B
    .restart local v4  # "buf11":[B
    .restart local v6  # "count":I
    .restart local v7  # "dir":Ljava/io/File;
    .restart local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v14  # "files":[Ljava/io/File;
    .restart local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v17  # "i":I
    .restart local v18  # "j":I
    .restart local v19  # "nums":I
    :catch_293
    move-exception v10

    move-object v8, v9

    .end local v9  # "dos":Ljava/io/DataOutputStream;
    .restart local v8  # "dos":Ljava/io/DataOutputStream;
    move-object/from16 v15, v16

    .end local v16  # "fis":Ljava/io/FileInputStream;
    .restart local v15  # "fis":Ljava/io/FileInputStream;
    goto :goto_22d
.end method
