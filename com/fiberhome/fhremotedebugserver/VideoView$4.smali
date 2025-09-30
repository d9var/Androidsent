.class Lcom/fiberhome/fhremotedebugserver/VideoView$4;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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
    .line 385
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 8
    .param p1, "mp"  # Landroid/media/MediaPlayer;
    .param p2, "framework_err"  # I
    .param p3, "impl_err"  # I

    .prologue
    const/4 v3, 0x1

    .line 388
    const-string v0, "VideoView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 389
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    if-eqz v0, :cond_37

    .line 390
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    .line 394
    :cond_37
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object v0

    if-eqz v0, :cond_52

    .line 395
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnErrorListener;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-interface {v0, v1, p2, p3}, Landroid/media/MediaPlayer$OnErrorListener;->onError(Landroid/media/MediaPlayer;II)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 432
    :cond_51
    :goto_51
    return v3

    .line 405
    :cond_52
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_51

    goto :goto_51
.end method
