.class Lcom/fiberhome/fhremotedebugserver/VideoView$6;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/VideoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V
    .registers 2

    .prologue
    .line 475
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 7
    .param p1, "holder"  # Landroid/view/SurfaceHolder;
    .param p2, "format"  # I
    .param p3, "w"  # I
    .param p4, "h"  # I

    .prologue
    .line 478
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, p3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$702(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 479
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, p4}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$802(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 480
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$300(Lcom/fiberhome/fhremotedebugserver/VideoView;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-ne v0, p3, :cond_61

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-ne v0, p4, :cond_61

    .line 481
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_47

    .line 482
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 483
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$902(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 485
    :cond_47
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 486
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_61

    .line 487
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    .line 490
    :cond_61
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3
    .param p1, "holder"  # Landroid/view/SurfaceHolder;

    .prologue
    .line 494
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, p1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1402(Lcom/fiberhome/fhremotedebugserver/VideoView;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;

    .line 495
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1500(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    .line 496
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 4
    .param p1, "holder"  # Landroid/view/SurfaceHolder;

    .prologue
    const/4 v1, 0x0

    .line 501
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1402(Lcom/fiberhome/fhremotedebugserver/VideoView;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;

    .line 502
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 503
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    .line 505
    :cond_17
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_36

    .line 506
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 507
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 508
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$502(Lcom/fiberhome/fhremotedebugserver/VideoView;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;

    .line 510
    :cond_36
    return-void
.end method
