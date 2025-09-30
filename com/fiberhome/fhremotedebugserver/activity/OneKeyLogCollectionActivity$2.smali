.class Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;
.super Landroid/content/BroadcastReceiver;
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
    .line 105
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    const/4 v4, 0x0

    .line 109
    const-string v1, "OneKeyLogCollectionActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive  :  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ONEKEYCOLLECT_BROADCAST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 111
    const-string v1, "actionName"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    .local v0, "keyValue":Ljava/lang/String;
    const-string v1, "OneKeyLogCollectionActivity"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "actionName is : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    const-string v1, "realTimeOver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 114
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$000(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-static {v1, v4, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V

    .line 122
    .end local v0  # "keyValue":Ljava/lang/String;
    :cond_5a
    :goto_5a
    return-void

    .line 115
    .restart local v0  # "keyValue":Ljava/lang/String;
    :cond_5b
    const-string v1, "startupOver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6f

    .line 116
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$2;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$200(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-static {v1, v4, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V

    goto :goto_5a

    .line 117
    :cond_6f
    const-string v1, "copyOver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 119
    const-string v1, "OneKeyLogCollectionActivity"

    const-string v2, "copyOver  :  do in UsbReceiver.java"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a
.end method
