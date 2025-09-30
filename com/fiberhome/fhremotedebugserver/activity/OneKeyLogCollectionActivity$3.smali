.class Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;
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
    .line 125
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "intent"  # Landroid/content/Intent;

    .prologue
    .line 129
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 130
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$3;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$000(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$100(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;ZLandroid/widget/ImageView;)V

    .line 132
    :cond_18
    return-void
.end method
