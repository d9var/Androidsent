.class Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;
.super Landroid/os/Handler;
.source "OneKeyLogCollectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)V
    .registers 2

    .prologue
    .line 77
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 80
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "handleMessage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    iget v0, p1, Landroid/os/Message;->arg1:I

    packed-switch v0, :pswitch_data_7e

    .line 102
    :goto_d
    :pswitch_d  #0x7f080005
    return-void

    .line 83
    :pswitch_e  #0x7f080004
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "enable_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 84
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$000(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V

    .line 86
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    const-class v2, Lcom/fiberhome/fhremotedebugserver/LogCollectionService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 87
    const-string v1, "request_type"

    const-string v2, "request_logger_settings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 88
    const-string v1, "command_type"

    const-string v2, "start"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 89
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-virtual {v1, v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_d

    .line 92
    :pswitch_45  #0x7f080006
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "enable_boot_logger"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;->put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V

    .line 93
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$200(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V

    .line 94
    const-string v0, "persist.sys.onekeyct"

    const-string v1, "1"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    const-string v0, "OneKeyLogCollectionActivity"

    const-string v1, "start boot trace log....reboot stb...."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$1;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    const-string v1, "power"

    invoke-virtual {v0, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 97
    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    goto :goto_d

    nop

    :pswitch_data_7e
    .packed-switch 0x7f080004
        :pswitch_e  #7f080004
        :pswitch_d  #7f080005
        :pswitch_45  #7f080006
    .end packed-switch
.end method
