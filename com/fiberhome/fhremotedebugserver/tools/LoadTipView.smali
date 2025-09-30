.class public Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
.super Ljava/lang/Object;
.source "LoadTipView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$1;,
        Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$SingleIntance;
    }
.end annotation


# static fields
.field public static mContext:Landroid/content/Context;


# instance fields
.field private mFloatLayout:Landroid/widget/LinearLayout;

.field mFloatView:Landroid/widget/Button;

.field private mWindowManager:Landroid/view/WindowManager;

.field private wmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method synthetic constructor <init>(Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$1;)V
    .registers 2
    .param p1, "x0"  # Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$1;

    .prologue
    .line 17
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;-><init>()V

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
    .registers 2
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 32
    sput-object p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mContext:Landroid/content/Context;

    .line 33
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$SingleIntance;->access$100()Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public createFloatView()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 41
    const-string v1, "LoadTipView"

    const-string v2, "createFloatView....."

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 42
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    .line 43
    sget-object v1, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mContext:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mWindowManager:Landroid/view/WindowManager;

    .line 44
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x7d2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 45
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v2, 0x1

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    .line 46
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x8

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 47
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x55

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 48
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v2, -0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 49
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x28

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 51
    sget-object v1, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 52
    .local v0, "inflater":Landroid/view/LayoutInflater;
    const v1, 0x7f030004

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    .line 53
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v1, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    const v2, 0x7f080018

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    .line 55
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const v2, 0x7f020010

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setBackgroundResource(I)V

    .line 56
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    invoke-virtual {v1}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0x96

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 57
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    invoke-static {v4, v4, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 58
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const/high16 v2, 0x41880000  # 17.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 60
    return-void
.end method

.method public dismissFloatView()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 86
    const-string v0, "LoadTipView"

    const-string v1, "dismissFloatView....."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 87
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mWindowManager:Landroid/view/WindowManager;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a

    .line 88
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 90
    :cond_1a
    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mWindowManager:Landroid/view/WindowManager;

    .line 91
    iput-object v3, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatLayout:Landroid/widget/LinearLayout;

    .line 92
    return-void
.end method

.method public updageFloatView(I)V
    .registers 5
    .param p1, "flag"  # I

    .prologue
    .line 68
    const-string v0, "LoadTipView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updageFloatView..... flag: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 69
    const/4 v0, 0x2

    if-ne p1, v0, :cond_27

    .line 70
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const v1, 0x7f06001b

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 79
    :cond_26
    :goto_26
    return-void

    .line 71
    :cond_27
    const/4 v0, 0x1

    if-ne p1, v0, :cond_33

    .line 72
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const v1, 0x7f060015

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_26

    .line 73
    :cond_33
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3f

    .line 74
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const v1, 0x7f06001c

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_26

    .line 75
    :cond_3f
    const/4 v0, 0x4

    if-ne p1, v0, :cond_26

    .line 76
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;->mFloatView:Landroid/widget/Button;

    const v1, 0x7f06001d

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_26
.end method
