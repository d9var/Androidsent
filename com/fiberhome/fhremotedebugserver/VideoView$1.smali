.class Lcom/fiberhome/fhremotedebugserver/VideoView$1;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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
    .line 301
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .registers 7
    .param p1, "mp"  # Landroid/media/MediaPlayer;
    .param p2, "width"  # I
    .param p3, "height"  # I

    .prologue
    .line 304
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$002(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 305
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$102(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 307
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 308
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;

    move-result-object v0

    invoke-interface {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;->doMyThings()V

    .line 311
    :cond_23
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v0

    if-eqz v0, :cond_48

    .line 312
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    .line 314
    :cond_48
    return-void
.end method
