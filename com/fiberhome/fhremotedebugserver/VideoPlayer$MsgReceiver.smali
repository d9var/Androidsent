.class public Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;
.super Landroid/content/BroadcastReceiver;
.source "VideoPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/VideoPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MsgReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;


# direct methods
.method public constructor <init>(Lcom/fiberhome/fhremotedebugserver/VideoPlayer;)V
    .registers 2

    .prologue
    .line 72
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    const/4 v3, 0x0

    .line 76
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    const-string v1, "StartOrNot"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->order:Ljava/lang/String;

    .line 77
    const-string v0, "VideoPlayer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BroadcastReceiver. url:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v2, v2, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ",StartOrNot:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v2, v2, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->order:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 78
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->order:Ljava/lang/String;

    const-string v1, "yes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_60

    .line 79
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    const-string v1, "url"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    .line 80
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 81
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    iget-object v0, v0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->start()V

    .line 86
    :goto_5f
    return-void

    .line 83
    :cond_60
    const-string v0, "VideoPlayer"

    const-string v1, "videoView finish"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 84
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoPlayer;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->finish()V

    goto :goto_5f
.end method
