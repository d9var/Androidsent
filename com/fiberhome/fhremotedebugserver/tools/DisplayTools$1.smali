.class final Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;
.super Ljava/lang/Thread;
.source "DisplayTools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->setDisplayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .prologue
    .line 272
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 274
    invoke-static {}, Landroid/os/Looper;->prepare()V

    .line 275
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;->val$context:Landroid/content/Context;

    const v1, 0x7f060009

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 276
    invoke-static {}, Landroid/os/Looper;->loop()V

    .line 277
    return-void
.end method
