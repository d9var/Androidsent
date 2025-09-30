.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$2;
.super Ljava/lang/Object;
.source "OneKeyService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/OneKeyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V
    .registers 2

    .prologue
    .line 65
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$2;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 68
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->localStartPcapCap()V

    .line 71
    const-wide/32 v1, 0xdbba0

    :try_start_6
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_9} :catch_d

    .line 76
    :goto_9
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/RemoteTools;->localStopPcapCap()V

    .line 77
    return-void

    .line 72
    :catch_d
    move-exception v0

    .line 73
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_9
.end method
