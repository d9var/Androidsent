.class Lcom/fiberhome/fhremotedebugserver/FHUBootReciver$1;
.super Ljava/lang/Thread;
.source "FHUBootReciver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;)V
    .registers 2

    .prologue
    .line 63
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/FHUBootReciver$1;->this$0:Lcom/fiberhome/fhremotedebugserver/FHUBootReciver;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 66
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 68
    const-wide/16 v1, 0xbb8

    :try_start_5
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_8} :catch_10

    .line 72
    :goto_8
    const-string v1, "persist.sys.onekeyct"

    const-string v2, "0"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    return-void

    .line 69
    :catch_10
    move-exception v0

    .line 70
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_8
.end method
