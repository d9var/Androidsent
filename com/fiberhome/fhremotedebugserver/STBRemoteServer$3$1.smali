.class Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;
.super Ljava/lang/Thread;
.source "STBRemoteServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;

.field final synthetic val$packageFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;Ljava/io/File;)V
    .registers 3

    .prologue
    .line 669
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;->this$1:Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;->val$packageFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .prologue
    .line 672
    const-string v1, "STBRemoteServer"

    const-string v2, "installPackage starting........"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    :try_start_7
    const-string v1, "STBRemoteServer"

    const-string v2, "installPackage starting........"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    sget-object v1, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3$1;->val$packageFile:Ljava/io/File;

    invoke-static {v1, v2}, Landroid/os/RecoverySystem;->installPackage(Landroid/content/Context;Ljava/io/File;)V
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_15} :catch_16

    .line 680
    :goto_15
    return-void

    .line 676
    :catch_16
    move-exception v0

    .line 677
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "STBRemoteServer"

    const-string v2, "[FHUpgrade] Can not installPackage....."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15
.end method
