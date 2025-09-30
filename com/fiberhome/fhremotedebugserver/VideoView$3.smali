.class Lcom/fiberhome/fhremotedebugserver/VideoView$3;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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
    .line 373
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4
    .param p1, "mp"  # Landroid/media/MediaPlayer;

    .prologue
    .line 376
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 377
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    .line 379
    :cond_11
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1100(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 380
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1100(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnCompletionListener;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/media/MediaPlayer$OnCompletionListener;->onCompletion(Landroid/media/MediaPlayer;)V

    .line 382
    :cond_28
    return-void
.end method
