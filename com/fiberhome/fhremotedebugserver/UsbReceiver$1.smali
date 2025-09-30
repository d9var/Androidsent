.class Lcom/fiberhome/fhremotedebugserver/UsbReceiver$1;
.super Ljava/lang/Thread;
.source "UsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/UsbReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/UsbReceiver;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/UsbReceiver;)V
    .registers 2

    .prologue
    .line 105
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/UsbReceiver$1;->this$0:Lcom/fiberhome/fhremotedebugserver/UsbReceiver;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 108
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 110
    const-wide/16 v1, 0xbb8

    :try_start_5
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_8} :catch_10

    .line 114
    :goto_8
    const-string v1, "persist.sys.onekeyct"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    return-void

    .line 111
    :catch_10
    move-exception v0

    .line 112
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_8
.end method
