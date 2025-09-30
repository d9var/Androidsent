.class Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;
.super Ljava/lang/Object;
.source "OneKeyLogCollectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$pkgIcon:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Landroid/widget/ImageView;)V
    .registers 3

    .prologue
    .line 440
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->val$pkgIcon:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4
    .param p1, "v"  # Landroid/view/View;

    .prologue
    .line 444
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$400(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 445
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->val$pkgIcon:Landroid/widget/ImageView;

    const v1, 0x7f020006

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 446
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$402(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z

    .line 451
    :goto_16
    return-void

    .line 448
    :cond_17
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->val$pkgIcon:Landroid/widget/ImageView;

    const v1, 0x7f020007

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 449
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity$5;->this$0:Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;->access$402(Lcom/fiberhome/fhremotedebugserver/activity/OneKeyLogCollectionActivity;Z)Z

    goto :goto_16
.end method
