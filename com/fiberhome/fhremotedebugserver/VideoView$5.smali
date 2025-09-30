.class Lcom/fiberhome/fhremotedebugserver/VideoView$5;
.super Ljava/lang/Object;
.source "VideoView.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;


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
    .line 436
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$5;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBufferingUpdate(Landroid/media/MediaPlayer;I)V
    .registers 4
    .param p1, "mp"  # Landroid/media/MediaPlayer;
    .param p2, "percent"  # I

    .prologue
    .line 439
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView$5;->this$0:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-static {v0, p2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->access$1302(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I

    .line 440
    return-void
.end method
