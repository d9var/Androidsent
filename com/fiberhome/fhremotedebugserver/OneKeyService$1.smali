.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;
.super Landroid/os/Handler;
.source "OneKeyService.java"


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
    .line 45
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"  # Landroid/os/Message;

    .prologue
    .line 48
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_3a

    .line 62
    :goto_5
    return-void

    .line 50
    :pswitch_6  #0x1
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->captureRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_5

    .line 53
    :pswitch_13  #0x2
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->systemlogRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_5

    .line 56
    :pswitch_20  #0x3
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->systemstatusRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_5

    .line 59
    :pswitch_2d  #0x4
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$1;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->configinfosRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_5

    .line 48
    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_6  #00000001
        :pswitch_13  #00000002
        :pswitch_20  #00000003
        :pswitch_2d  #00000004
    .end packed-switch
.end method
