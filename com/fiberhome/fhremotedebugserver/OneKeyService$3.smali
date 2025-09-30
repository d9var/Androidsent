.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$3;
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
    .line 80
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$3;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 83
    const-string v1, "/data/local/stb_logcat.log"

    .line 84
    .local v1, "logfile":Ljava/lang/String;
    new-instance v2, Lcom/fiberhome/fhremotedebugserver/tools/LocalLogDumper;

    invoke-direct {v2, v1}, Lcom/fiberhome/fhremotedebugserver/tools/LocalLogDumper;-><init>(Ljava/lang/String;)V

    .line 85
    .local v2, "startDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalLogDumper;
    invoke-virtual {v2}, Lcom/fiberhome/fhremotedebugserver/tools/LocalLogDumper;->start()V

    .line 88
    const-wide/32 v3, 0xdbba0

    :try_start_d
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_10} :catch_1b

    .line 93
    :goto_10
    const-string v3, "ctl.start"

    const-string v4, "runnative:busybox killall -9 logcat"

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v2}, Lcom/fiberhome/fhremotedebugserver/tools/LocalLogDumper;->stopLogs()V

    .line 95
    return-void

    .line 89
    :catch_1b
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_10
.end method
