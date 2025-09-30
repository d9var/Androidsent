.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;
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
    .line 1095
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 1100
    :try_start_0
    const-string v1, "STBRemoteServer"

    const-string v2, "### getChannelList"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1101
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2200(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)V
    :try_end_15
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_15} :catch_16
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_15} :catch_1b
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_15} :catch_20

    .line 1109
    :goto_15
    return-void

    .line 1102
    :catch_16
    move-exception v0

    .line 1103
    .local v0, "e":Ljava/io/FileNotFoundException;
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_15

    .line 1104
    .end local v0  # "e":Ljava/io/FileNotFoundException;
    :catch_1b
    move-exception v0

    .line 1105
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_15

    .line 1106
    .end local v0  # "e":Ljava/io/UnsupportedEncodingException;
    :catch_20
    move-exception v0

    .line 1107
    .local v0, "e":Lorg/json/JSONException;
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_15
.end method
