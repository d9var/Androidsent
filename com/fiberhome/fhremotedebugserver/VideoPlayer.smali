.class public Lcom/fiberhome/fhremotedebugserver/VideoPlayer;
.super Landroid/app/Activity;
.source "VideoPlayer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;
    }
.end annotation


# instance fields
.field private msgReceiver:Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;

.field public order:Ljava/lang/String;

.field public path:Ljava/lang/String;

.field private screenHeight:I

.field private screenWidth:I

.field public videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 19
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->order:Ljava/lang/String;

    .line 72
    return-void
.end method

.method private getScreenXY()V
    .registers 4

    .prologue
    .line 45
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 46
    .local v1, "dm":Landroid/util/DisplayMetrics;
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 47
    .local v0, "display":Landroid/view/Display;
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 48
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->screenHeight:I

    .line 49
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->screenWidth:I

    .line 50
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8
    .param p1, "savedInstanceState"  # Landroid/os/Bundle;

    .prologue
    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    const v2, 0x7f030005

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->setContentView(I)V

    .line 29
    const v2, 0x7f080019

    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/fiberhome/fhremotedebugserver/VideoView;

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    .line 30
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->getScreenXY()V

    .line 31
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->screenWidth:I

    iget v5, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->screenHeight:I

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 33
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "url"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    .line 34
    const-string v2, "StartOrNot"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->order:Ljava/lang/String;

    .line 35
    new-instance v2, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;

    invoke-direct {v2, p0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoPlayer;)V

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->msgReceiver:Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;

    .line 36
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 37
    .local v1, "intentFilter":Landroid/content/IntentFilter;
    const-string v2, "com.fhitvstbremoteserver.RECEIVER"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 38
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->msgReceiver:Lcom/fiberhome/fhremotedebugserver/VideoPlayer$MsgReceiver;

    invoke-virtual {p0, v2, v1}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 39
    const-string v2, "VideoPlayer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "videoView player"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 40
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->path:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 41
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->videoView:Lcom/fiberhome/fhremotedebugserver/VideoView;

    invoke-virtual {v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->start()V

    .line 42
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"  # I
    .param p2, "event"  # Landroid/view/KeyEvent;

    .prologue
    .line 53
    const/4 v0, 0x4

    if-ne p1, v0, :cond_8

    .line 54
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoPlayer;->finish()V

    .line 55
    const/4 v0, 0x1

    .line 57
    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method
