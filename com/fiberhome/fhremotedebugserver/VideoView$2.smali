.class Lcom/fiberhome/fhremotedebugserver/VideoView$2;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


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
    .line 317
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 6
    .param p1, "mp"  # Landroid/media/MediaPlayer;

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 321
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$302(Lcom/fiberhome/fhremotedebugserver/VideoView;Z)Z

    .line 322
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$400(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnPreparedListener;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 323
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$400(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnPreparedListener;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/media/MediaPlayer$OnPreparedListener;->onPrepared(Landroid/media/MediaPlayer;)V

    .line 325
    :cond_1e
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_2f

    .line 326
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/MediaController;->setEnabled(Z)V

    .line 328
    :cond_2f
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$002(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 329
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$102(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 330
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_f0

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_f0

    .line 333
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 334
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$700(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    if-ne v0, v1, :cond_c5

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$800(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    if-ne v0, v1, :cond_c5

    .line 340
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_9e

    .line 341
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 342
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$902(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 344
    :cond_9e
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1000(Lcom/fiberhome/fhremotedebugserver/VideoView;)Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 345
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 346
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1002(Lcom/fiberhome/fhremotedebugserver/VideoView;Z)Z

    .line 347
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_c5

    .line 348
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    .line 370
    :cond_c5
    :goto_c5
    return-void

    .line 350
    :cond_c6
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_c5

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-nez v0, :cond_de

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getCurrentPosition()I

    move-result v0

    if-lez v0, :cond_c5

    .line 351
    :cond_de
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_c5

    .line 354
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/MediaController;->show(I)V

    goto :goto_c5

    .line 361
    :cond_f0
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_10c

    .line 362
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 363
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$902(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 365
    :cond_10c
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1000(Lcom/fiberhome/fhremotedebugserver/VideoView;)Z

    move-result v0

    if-eqz v0, :cond_c5

    .line 366
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 367
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1002(Lcom/fiberhome/fhremotedebugserver/VideoView;Z)Z

    goto :goto_c5
.end method
