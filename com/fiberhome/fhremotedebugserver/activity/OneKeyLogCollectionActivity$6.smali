.class Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;
.super Ljava/lang/Object;
.source "OneKeyLogCollectionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->showCollectInfoDialog(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;I)V
    .registers 3

    .prologue
    .line 454
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iput p2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 10
    .param p1, "dialog"  # Landroid/content/DialogInterface;
    .param p2, "keyCode"  # I
    .param p3, "event"  # Landroid/view/KeyEvent;

    .prologue
    const/4 v5, 0x0

    .line 458
    const/4 v1, 0x4

    if-ne p2, v1, :cond_46

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_46

    .line 459
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$300(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$400(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 460
    const-string v1, "OneKeyLogCollectionActivity"

    const-string v2, "## both log and package"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 461
    const-string v1, "persist.sys.collect.info"

    const-string v2, "3"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    :cond_2a
    :goto_2a
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 470
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$300(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-nez v1, :cond_79

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$400(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-nez v1, :cond_79

    .line 471
    const-string v1, "OneKeyLogCollectionActivity"

    const-string v2, "no select, do nothing"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 479
    :cond_46
    :goto_46
    return v5

    .line 462
    :cond_47
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$300(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-eqz v1, :cond_60

    .line 463
    const-string v1, "OneKeyLogCollectionActivity"

    const-string v2, "## only log "

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 464
    const-string v1, "persist.sys.collect.info"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    .line 465
    :cond_60
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$400(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 466
    const-string v1, "OneKeyLogCollectionActivity"

    const-string v2, "## only package"

    new-array v3, v5, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 467
    const-string v1, "persist.sys.collect.info"

    const-string v2, "2"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    .line 473
    :cond_79
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    iget v3, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->val$id:I

    const/4 v4, -0x1

    invoke-static {v1, v2, v3, v4}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    .line 474
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iget-object v1, v1, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 475
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1, v5}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$302(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z

    .line 476
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$6;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v1, v5}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$402(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z

    goto :goto_46
.end method
