.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;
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
    .line 1183
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 1187
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;->this$0:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->access$2300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)V

    .line 1188
    return-void
.end method
