.class public Lcom/fiberhome/fhremotedebugserver/VideoView;
.super Landroid/view/SurfaceView;
.source "VideoView.java"

# interfaces
.implements Landroid/widget/MediaController$MediaPlayerControl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;
    }
.end annotation


# instance fields
.field private mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

.field private mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private mContext:Landroid/content/Context;

.field private mCurrentBufferPercentage:I

.field private mDuration:I

.field private mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private mIsPrepared:Z

.field private mMediaController:Landroid/widget/MediaController;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mMyChangeLinstener:Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;

.field private mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

.field private mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field mSHCallback:Landroid/view/SurfaceHolder$Callback;

.field private mSeekWhenPrepared:I

.field mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

.field private mStartWhenPrepared:Z

.field private mSurfaceHeight:I

.field private mSurfaceHolder:Landroid/view/SurfaceHolder;

.field private mSurfaceWidth:I

.field private mUri:Landroid/net/Uri;

.field private mVideoHeight:I

.field private mVideoWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/4 v0, 0x0

    .line 89
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 41
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 42
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 301
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$1;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    .line 317
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$2;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 373
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$3;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 385
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$4;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 436
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$5;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$5;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    .line 475
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$6;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSHCallback:Landroid/view/SurfaceHolder$Callback;

    .line 90
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mContext:Landroid/content/Context;

    .line 91
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->initVideoView()V

    .line 92
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;

    .prologue
    .line 103
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 104
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mContext:Landroid/content/Context;

    .line 105
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->initVideoView()V

    .line 106
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1, "context"  # Landroid/content/Context;
    .param p2, "attrs"  # Landroid/util/AttributeSet;
    .param p3, "defStyle"  # I

    .prologue
    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, p1, p2, p3}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 41
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 42
    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 301
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$1;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    .line 317
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$2;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    .line 373
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$3;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$3;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 385
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$4;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$4;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    .line 436
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$5;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$5;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    .line 475
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/VideoView$6;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/VideoView$6;-><init>(Lcom/fiberhome/fhremotedebugserver/VideoView;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSHCallback:Landroid/view/SurfaceHolder$Callback;

    .line 119
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mContext:Landroid/content/Context;

    .line 120
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->initVideoView()V

    .line 121
    return-void
.end method

.method static synthetic access$000(Lcom/fiberhome/fhremotedebugserver/VideoView;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoWidth:I

    return v0
.end method

.method static synthetic access$002(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoWidth:I

    return p1
.end method

.method static synthetic access$100(Lcom/fiberhome/fhremotedebugserver/VideoView;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoHeight:I

    return v0
.end method

.method static synthetic access$1000(Lcom/fiberhome/fhremotedebugserver/VideoView;)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    return v0
.end method

.method static synthetic access$1002(Lcom/fiberhome/fhremotedebugserver/VideoView;Z)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # Z

    .prologue
    .line 31
    iput-boolean p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    return p1
.end method

.method static synthetic access$102(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoHeight:I

    return p1
.end method

.method static synthetic access$1100(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnCompletionListener;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mOnCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnErrorListener;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mOnErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCurrentBufferPercentage:I

    return p1
.end method

.method static synthetic access$1402(Lcom/fiberhome/fhremotedebugserver/VideoView;Landroid/view/SurfaceHolder;)Landroid/view/SurfaceHolder;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # Landroid/view/SurfaceHolder;

    .prologue
    .line 31
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/fiberhome/fhremotedebugserver/VideoView;)V
    .registers 1
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->openVideo()V

    return-void
.end method

.method static synthetic access$200(Lcom/fiberhome/fhremotedebugserver/VideoView;)Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMyChangeLinstener:Lcom/fiberhome/fhremotedebugserver/VideoView$MySizeChangeLinstener;

    return-object v0
.end method

.method static synthetic access$300(Lcom/fiberhome/fhremotedebugserver/VideoView;)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    return v0
.end method

.method static synthetic access$302(Lcom/fiberhome/fhremotedebugserver/VideoView;Z)Z
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # Z

    .prologue
    .line 31
    iput-boolean p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    return p1
.end method

.method static synthetic access$400(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer$OnPreparedListener;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mOnPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    return-object v0
.end method

.method static synthetic access$500(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/media/MediaPlayer;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$502(Lcom/fiberhome/fhremotedebugserver/VideoView;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # Landroid/media/MediaPlayer;

    .prologue
    .line 31
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic access$600(Lcom/fiberhome/fhremotedebugserver/VideoView;)Landroid/widget/MediaController;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    return-object v0
.end method

.method static synthetic access$700(Lcom/fiberhome/fhremotedebugserver/VideoView;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceWidth:I

    return v0
.end method

.method static synthetic access$702(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceWidth:I

    return p1
.end method

.method static synthetic access$800(Lcom/fiberhome/fhremotedebugserver/VideoView;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHeight:I

    return v0
.end method

.method static synthetic access$802(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHeight:I

    return p1
.end method

.method static synthetic access$900(Lcom/fiberhome/fhremotedebugserver/VideoView;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;

    .prologue
    .line 31
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSeekWhenPrepared:I

    return v0
.end method

.method static synthetic access$902(Lcom/fiberhome/fhremotedebugserver/VideoView;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/VideoView;
    .param p1, "x1"  # I

    .prologue
    .line 31
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSeekWhenPrepared:I

    return p1
.end method

.method private attachMediaController()V
    .registers 4

    .prologue
    .line 293
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    if-eqz v1, :cond_28

    .line 294
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v1, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    .line 295
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_29

    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    move-object v0, v1

    .line 296
    .local v0, "anchorView":Landroid/view/View;
    :goto_1c
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 297
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    iget-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    invoke-virtual {v1, v2}, Landroid/widget/MediaController;->setEnabled(Z)V

    .line 299
    .end local v0  # "anchorView":Landroid/view/View;
    :cond_28
    return-void

    :cond_29
    move-object v0, p0

    .line 295
    goto :goto_1c
.end method

.method private initVideoView()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 183
    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoWidth:I

    .line 184
    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoHeight:I

    .line 185
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSHCallback:Landroid/view/SurfaceHolder$Callback;

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 186
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, 0x3

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setType(I)V

    .line 187
    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setFocusable(Z)V

    .line 188
    invoke-virtual {p0, v2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setFocusableInTouchMode(Z)V

    .line 189
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->requestFocus()Z

    .line 190
    return-void
.end method

.method private openVideo()V
    .registers 8

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 235
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mUri:Landroid/net/Uri;

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    if-nez v2, :cond_b

    .line 275
    :cond_a
    :goto_a
    return-void

    .line 242
    :cond_b
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.music.musicservicecommand"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 243
    .local v1, "i":Landroid/content/Intent;
    const-string v2, "command"

    const-string v3, "pause"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 246
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_2f

    .line 247
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->reset()V

    .line 248
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->release()V

    .line 249
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 252
    :cond_2f
    :try_start_2f
    new-instance v2, Landroid/media/MediaPlayer;

    invoke-direct {v2}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    .line 253
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mPreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 254
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSizeChangedListener:Landroid/media/MediaPlayer$OnVideoSizeChangedListener;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 255
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    .line 256
    const-string v2, "VideoView"

    const-string v3, "reset duration to -1 in openVideo"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 257
    const/4 v2, -0x1

    iput v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    .line 258
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 259
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mErrorListener:Landroid/media/MediaPlayer$OnErrorListener;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 260
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mBufferingUpdateListener:Landroid/media/MediaPlayer$OnBufferingUpdateListener;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    .line 261
    const/4 v2, 0x0

    iput v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCurrentBufferPercentage:I

    .line 262
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mUri:Landroid/net/Uri;

    invoke-virtual {v2, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 263
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSurfaceHolder:Landroid/view/SurfaceHolder;

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 264
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 265
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/MediaPlayer;->setScreenOnWhilePlaying(Z)V

    .line 266
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 267
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->attachMediaController()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_90} :catch_92
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2f .. :try_end_90} :catch_b3

    goto/16 :goto_a

    .line 268
    :catch_92
    move-exception v0

    .line 269
    .local v0, "ex":Ljava/io/IOException;
    const-string v2, "VideoView"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to open content: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_a

    .line 271
    .end local v0  # "ex":Ljava/io/IOException;
    :catch_b3
    move-exception v0

    .line 272
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const-string v2, "VideoView"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to open content: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mUri:Landroid/net/Uri;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_a
.end method

.method private toggleMediaControlsVisiblity()V
    .registers 2

    .prologue
    .line 556
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 557
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    .line 561
    :goto_d
    return-void

    .line 559
    :cond_e
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    goto :goto_d
.end method


# virtual methods
.method public canPause()Z
    .registers 2

    .prologue
    .line 632
    const/4 v0, 0x0

    return v0
.end method

.method public canSeekBackward()Z
    .registers 2

    .prologue
    .line 638
    const/4 v0, 0x0

    return v0
.end method

.method public canSeekForward()Z
    .registers 2

    .prologue
    .line 644
    const/4 v0, 0x0

    return v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .prologue
    .line 649
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    return v0
.end method

.method public getBufferPercentage()I
    .registers 2

    .prologue
    .line 623
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_7

    .line 624
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mCurrentBufferPercentage:I

    .line 626
    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method public getCurrentPosition()I
    .registers 2

    .prologue
    .line 598
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_f

    .line 599
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 601
    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public getDuration()I
    .registers 2

    .prologue
    .line 585
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_1a

    .line 586
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    if-lez v0, :cond_f

    .line 587
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    .line 593
    :goto_e
    return v0

    .line 589
    :cond_f
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    .line 590
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    goto :goto_e

    .line 592
    :cond_1a
    const/4 v0, -0x1

    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    .line 593
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mDuration:I

    goto :goto_e
.end method

.method public isPlaying()Z
    .registers 2

    .prologue
    .line 615
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_f

    .line 616
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    .line 618
    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4
    .param p1, "keyCode"  # I
    .param p2, "event"  # Landroid/view/KeyEvent;

    .prologue
    .line 531
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_58

    const/4 v0, 0x4

    if-eq p1, v0, :cond_58

    const/16 v0, 0x18

    if-eq p1, v0, :cond_58

    const/16 v0, 0x19

    if-eq p1, v0, :cond_58

    const/16 v0, 0x52

    if-eq p1, v0, :cond_58

    const/4 v0, 0x5

    if-eq p1, v0, :cond_58

    const/4 v0, 0x6

    if-eq p1, v0, :cond_58

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_58

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    if-eqz v0, :cond_58

    .line 535
    const/16 v0, 0x4f

    if-eq p1, v0, :cond_29

    const/16 v0, 0x55

    if-ne p1, v0, :cond_44

    .line 536
    :cond_29
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 537
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->pause()V

    .line 538
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    .line 543
    :goto_39
    const/4 v0, 0x1

    .line 552
    :goto_3a
    return v0

    .line 540
    :cond_3b
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->start()V

    .line 541
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->hide()V

    goto :goto_39

    .line 544
    :cond_44
    const/16 v0, 0x56

    if-ne p1, v0, :cond_5d

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 545
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->pause()V

    .line 546
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    invoke-virtual {v0}, Landroid/widget/MediaController;->show()V

    .line 552
    :cond_58
    :goto_58
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_3a

    .line 548
    :cond_5d
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->toggleMediaControlsVisiblity()V

    goto :goto_58
.end method

.method protected onMeasure(II)V
    .registers 6
    .param p1, "widthMeasureSpec"  # I
    .param p2, "heightMeasureSpec"  # I

    .prologue
    .line 125
    iget v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoWidth:I

    invoke-static {v2, p1}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getDefaultSize(II)I

    move-result v1

    .line 126
    .local v1, "width":I
    iget v2, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mVideoHeight:I

    invoke-static {v2, p2}, Lcom/fiberhome/fhremotedebugserver/VideoView;->getDefaultSize(II)I

    move-result v0

    .line 141
    .local v0, "height":I
    invoke-virtual {p0, v1, v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setMeasuredDimension(II)V

    .line 142
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "ev"  # Landroid/view/MotionEvent;

    .prologue
    .line 515
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    if-eqz v0, :cond_f

    .line 516
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->toggleMediaControlsVisiblity()V

    .line 518
    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public onTrackballEvent(Landroid/view/MotionEvent;)Z
    .registers 3
    .param p1, "ev"  # Landroid/view/MotionEvent;

    .prologue
    .line 523
    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaController:Landroid/widget/MediaController;

    if-eqz v0, :cond_f

    .line 524
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->toggleMediaControlsVisiblity()V

    .line 526
    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public pause()V
    .registers 2

    .prologue
    .line 575
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_15

    .line 576
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 577
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 580
    :cond_15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    .line 581
    return-void
.end method

.method public seekTo(I)V
    .registers 3
    .param p1, "msec"  # I

    .prologue
    .line 606
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_e

    .line 607
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 611
    :goto_d
    return-void

    .line 609
    :cond_e
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSeekWhenPrepared:I

    goto :goto_d
.end method

.method public setVideoPath(Ljava/lang/String;)V
    .registers 3
    .param p1, "path"  # Ljava/lang/String;

    .prologue
    .line 200
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 201
    return-void
.end method

.method public setVideoURI(Landroid/net/Uri;)V
    .registers 3
    .param p1, "uri"  # Landroid/net/Uri;

    .prologue
    const/4 v0, 0x0

    .line 211
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mUri:Landroid/net/Uri;

    .line 212
    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    .line 213
    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mSeekWhenPrepared:I

    .line 214
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->openVideo()V

    .line 215
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->requestLayout()V

    .line 216
    invoke-virtual {p0}, Lcom/fiberhome/fhremotedebugserver/VideoView;->invalidate()V

    .line 217
    return-void
.end method

.method public start()V
    .registers 2

    .prologue
    .line 565
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mIsPrepared:Z

    if-eqz v0, :cond_11

    .line 566
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 567
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    .line 571
    :goto_10
    return-void

    .line 569
    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fiberhome/fhremotedebugserver/VideoView;->mStartWhenPrepared:Z

    goto :goto_10
.end method
