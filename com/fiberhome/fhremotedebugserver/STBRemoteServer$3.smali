.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;
.super Landroid/os/Handler;
.source "STBRemoteServer.java"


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
    .line 643
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 12
    .param p1, "msg"  # Landroid/os/Message;

    .prologue
    .line 648
    const-string v2, ""

    .line 649
    .local v2, "msgBuf":Ljava/lang/String;
    const/4 v3, 0x0

    .line 650
    .local v3, "msgLen":I
    const/4 v0, 0x0

    .line 651
    .local v0, "cmdId":I
    const/4 v5, 0x0

    .line 653
    .local v5, "ret":Z
    iget v6, p1, Landroid/os/Message;->what:I

    .line 654
    .local v6, "what":I
    const-string v7, "STBRemoteServer"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "what: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v7, v8, v9}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 655
    packed-switch v6, :pswitch_data_9c

    .line 702
    :goto_25
    return-void

    .line 657
    :pswitch_26  #0x1
    iget-object v7, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v7, v7, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareUPthread:Ljava/lang/Thread;

    invoke-virtual {v7}, Ljava/lang/Thread;->interrupt()V

    .line 658
    const-string v7, "STBRemoteServer"

    const-string v8, "software has received over"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 659
    const-string v2, "receivedOK"

    .line 660
    const/16 v0, 0x10d

    .line 661
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    .line 662
    iget-object v7, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v7}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v7

    invoke-static {v7, v0, v2, v3}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    move-result v5

    .line 663
    if-eqz v5, :cond_5f

    .line 664
    const-string v7, "STBRemoteServer"

    const-string v8, "debugUpgrade() send socket message success."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :goto_4f
    new-instance v4, Ljava/io/File;

    const-string v7, "/cache/update.zip"

    invoke-direct {v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 669
    .local v4, "packageFile":Ljava/io/File;
    new-instance v7, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;

    invoke-direct {v7, p0, v4}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;Ljava/io/File;)V

    invoke-virtual {v7}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;->start()V

    goto :goto_25

    .line 666
    .end local v4  # "packageFile":Ljava/io/File;
    :cond_5f
    const-string v7, "STBRemoteServer"

    const-string v8, "debugUpgrade() send socket message failed."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4f

    .line 685
    :pswitch_67  #0x2
    const-string v7, "STBRemoteServer"

    const-string v8, "software received failed"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    const-string v2, "receivedFailed"

    .line 687
    const/16 v0, 0x10d

    .line 688
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    .line 689
    iget-object v7, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v7}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v7

    invoke-static {v7, v0, v2, v3}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    move-result v5

    .line 690
    if-eqz v5, :cond_94

    .line 691
    const-string v7, "STBRemoteServer"

    const-string v8, "debugUpgrade() send socket message success."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 695
    :goto_89
    new-instance v1, Ljava/io/File;

    const-string v7, "/cache/update.zip"

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 696
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_25

    .line 693
    .end local v1  # "file":Ljava/io/File;
    :cond_94
    const-string v7, "STBRemoteServer"

    const-string v8, "debugUpgrade() send socket message failed."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_89

    .line 655
    :pswitch_data_9c
    .packed-switch 0x1
        :pswitch_26  #00000001
        :pswitch_67  #00000002
    .end packed-switch
.end method
