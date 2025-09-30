.class public Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
.super Landroid/app/Service;
.source "STBRemoteServer.java"


# static fields
.field public static context:Landroid/content/Context;

.field public static isClentSocketRun:I


# instance fields
.field channelThread:Ljava/lang/Thread;

.field private clientSocket:Ljava/net/Socket;

.field private clientUS:Ljava/net/Socket;

.field private cmdMsg:Ljava/lang/String;

.field private collectimgRun:Ljava/lang/Runnable;

.field collectimgth:Ljava/lang/Thread;

.field private fos:Ljava/io/FileOutputStream;

.field private getChannelList:Ljava/lang/Runnable;

.field private getruninfo:Ljava/lang/Runnable;

.field private handler:Landroid/os/Handler;

.field private imgPath:Ljava/lang/String;

.field private imgPathcn:Ljava/lang/String;

.field listenThread:Ljava/lang/Thread;

.field private mcmdId:I

.field private mmsgBuf:Ljava/lang/String;

.field private mmsgLen:I

.field private muser:Ljava/lang/String;

.field private pingThread:Ljava/lang/Runnable;

.field private receiveSock:Ljava/lang/Runnable;

.field private recvBuf:[B

.field private severSock:Ljava/lang/Runnable;

.field softwareStream:Ljava/io/InputStream;

.field softwareUPthread:Ljava/lang/Thread;

.field private tools:Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

.field public userID:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 64
    const/4 v0, 0x0

    sput v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 58
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 61
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientSocket:Ljava/net/Socket;

    .line 62
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->listenThread:Ljava/lang/Thread;

    .line 63
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareUPthread:Ljava/lang/Thread;

    .line 65
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientUS:Ljava/net/Socket;

    .line 68
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->softwareStream:Ljava/io/InputStream;

    .line 70
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->muser:Ljava/lang/String;

    .line 71
    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mcmdId:I

    .line 72
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mmsgBuf:Ljava/lang/String;

    .line 73
    iput v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mmsgLen:I

    .line 74
    const-string v0, "ITV"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->userID:Ljava/lang/String;

    .line 76
    const/16 v0, 0xfb8

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->recvBuf:[B

    .line 79
    const-string v0, "/data/img/screencapture.tar.gz"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPath:Ljava/lang/String;

    .line 81
    const-string v0, "/data/local/"

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPathcn:Ljava/lang/String;

    .line 82
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->collectimgth:Ljava/lang/Thread;

    .line 83
    iput-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->channelThread:Ljava/lang/Thread;

    .line 85
    const-string v0, ""

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    .line 113
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$1;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->severSock:Ljava/lang/Runnable;

    .line 565
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$2;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->receiveSock:Ljava/lang/Runnable;

    .line 643
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$3;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->handler:Landroid/os/Handler;

    .line 715
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$4;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->collectimgRun:Ljava/lang/Runnable;

    .line 961
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$5;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$5;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->pingThread:Ljava/lang/Runnable;

    .line 1095
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$8;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getChannelList:Ljava/lang/Runnable;

    .line 1183
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;

    invoke-direct {v0, p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$9;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getruninfo:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientSocket:Ljava/net/Socket;

    return-object v0
.end method

.method static synthetic access$002(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)Ljava/net/Socket;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientSocket:Ljava/net/Socket;

    return-object p1
.end method

.method static synthetic access$100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)[B
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->recvBuf:[B

    return-object v0
.end method

.method static synthetic access$1000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V
    .registers 1
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->deleteLogFile()V

    return-void
.end method

.method static synthetic access$1100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPathcn:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPathcn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->collectimgRun:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 4
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Landroid/content/Context;
    .param p2, "x2"  # Ljava/net/Socket;
    .param p3, "x3"  # Ljava/lang/String;

    .prologue
    .line 58
    invoke-direct {p0, p1, p2, p3}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->execuLinuxCommand(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->tools:Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getChannelList:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->deleteFiles(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)V
    .registers 1
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getRunMsg()V

    return-void
.end method

.method static synthetic access$1800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getruninfo:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1900(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/net/Socket;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientUS:Ljava/net/Socket;

    return-object v0
.end method

.method static synthetic access$1902(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)Ljava/net/Socket;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientUS:Ljava/net/Socket;

    return-object p1
.end method

.method static synthetic access$2000(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/io/FileOutputStream;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->fos:Ljava/io/FileOutputStream;

    return-object v0
.end method

.method static synthetic access$2002(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/io/FileOutputStream;)Ljava/io/FileOutputStream;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/io/FileOutputStream;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->fos:Ljava/io/FileOutputStream;

    return-object p1
.end method

.method static synthetic access$202(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->muser:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Landroid/os/Handler;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->handler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)V
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/UnsupportedEncodingException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getchannel(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)V
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # I

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getRunInfo(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mcmdId:I

    return v0
.end method

.method static synthetic access$302(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # I

    .prologue
    .line 58
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mcmdId:I

    return p1
.end method

.method static synthetic access$400(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mmsgBuf:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$402(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/lang/String;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mmsgBuf:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;I)I
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # I

    .prologue
    .line 58
    iput p1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->mmsgLen:I

    return p1
.end method

.method static synthetic access$600(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 3
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;
    .param p2, "x2"  # Ljava/lang/String;

    .prologue
    .line 58
    invoke-direct {p0, p1, p2}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->startPing(Ljava/net/Socket;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 3
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;
    .param p2, "x2"  # Ljava/lang/String;

    .prologue
    .line 58
    invoke-direct {p0, p1, p2}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->startTraceroute(Ljava/net/Socket;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;)Ljava/lang/Runnable;
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->receiveSock:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$900(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/net/Socket;)V
    .registers 2
    .param p0, "x0"  # Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;
    .param p1, "x1"  # Ljava/net/Socket;

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->copyStbLogFile(Ljava/net/Socket;)V

    return-void
.end method

.method private copyStbLogFile(Ljava/net/Socket;)V
    .registers 11
    .param p1, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 447
    const-string v6, "ctl.stop"

    const-string v7, "onekeycollect"

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 449
    .local v5, "version":I
    const-string v6, "STBRemoteServer"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "######### copyStbLogFile(), SDK_INT: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    const/16 v6, 0x1a

    if-lt v5, v6, :cond_3c

    .line 451
    const-string v6, "STBRemoteServer"

    const-string v7, "copyStbLogFile(), android 8 kill shell"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    const/4 v2, 0x0

    .line 453
    .local v2, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v2, Lcom/fiberhome/tools/SocketUtils;

    .end local v2  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v6, "upgradeserver"

    invoke-direct {v2, v6}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 454
    .restart local v2  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v6, "system busybox killall -9 onekeycollect.sh"

    invoke-virtual {v2, v6}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 455
    invoke-virtual {v2}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 457
    .end local v2  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    :cond_3c
    const-string v1, ""

    .line 458
    .local v1, "filename":Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 462
    .local v4, "stbRebootLogPath":Ljava/lang/String;
    invoke-direct {p0, v4}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getLogDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 464
    const-string v3, "STBLog.txt"

    .line 465
    .local v3, "stbLogName":Ljava/lang/String;
    const-string v6, "STBRemoteServer"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "logfile..................."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 466
    new-instance v0, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 467
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_ad

    .line 468
    const-string v6, "STBRemoteServer"

    const-string v7, "copy logfile.....yyyyyyyyy.............."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    invoke-direct {p0, v0, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->copyToPc(Ljava/io/File;Ljava/net/Socket;)V

    .line 473
    :goto_ac
    return-void

    .line 471
    :cond_ad
    const-string v6, "STBRemoteServer"

    const-string v7, "no logfile..................."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_ac
.end method

.method private copyToPc(Ljava/io/File;Ljava/net/Socket;)V
    .registers 16
    .param p1, "file"  # Ljava/io/File;
    .param p2, "clientSocket"  # Ljava/net/Socket;

    .prologue
    .line 496
    const-string v9, "STBRemoteServer"

    const-string v10, "copyToPc in..................."

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    const/4 v6, 0x0

    .line 498
    .local v6, "fis":Ljava/io/DataInputStream;
    const/4 v3, 0x0

    .line 500
    .local v3, "dos":Ljava/io/DataOutputStream;
    :try_start_9
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v9, Ljava/io/BufferedInputStream;

    invoke-virtual {p2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v9}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 502
    .local v2, "dis":Ljava/io/DataInputStream;
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    .line 503
    new-instance v7, Ljava/io/DataInputStream;

    new-instance v9, Ljava/io/BufferedInputStream;

    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v9}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_29} :catch_ba
    .catchall {:try_start_9 .. :try_end_29} :catchall_a2

    .line 505
    .end local v6  # "fis":Ljava/io/DataInputStream;
    .local v7, "fis":Ljava/io/DataInputStream;
    :try_start_29
    new-instance v4, Ljava/io/DataOutputStream;

    invoke-virtual {p2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    invoke-direct {v4, v9}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_32} :catch_bc
    .catchall {:try_start_29 .. :try_end_32} :catchall_b3

    .line 506
    .end local v3  # "dos":Ljava/io/DataOutputStream;
    .local v4, "dos":Ljava/io/DataOutputStream;
    :try_start_32
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 507
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 508
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v4, v9, v10}, Ljava/io/DataOutputStream;->writeLong(J)V

    .line 509
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V

    .line 510
    const-string v9, "STBRemoteServer"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "file name: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "  ############ file length: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 511
    const/16 v1, 0x2000

    .line 512
    .local v1, "buffersize":I
    new-array v0, v1, [B

    .line 514
    .local v0, "buf":[B
    :goto_77
    const/4 v8, 0x0

    .line 515
    .local v8, "read":I
    if-eqz v7, :cond_7e

    .line 516
    invoke-virtual {v7, v0}, Ljava/io/DataInputStream;->read([B)I

    move-result v8

    .line 518
    :cond_7e
    const/4 v9, -0x1

    if-ne v8, v9, :cond_8c

    .line 523
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_84} :catch_91
    .catchall {:try_start_32 .. :try_end_84} :catchall_b6

    .line 528
    if-eqz v7, :cond_89

    .line 530
    :try_start_86
    invoke-virtual {v7}, Ljava/io/DataInputStream;->close()V
    :try_end_89
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_89} :catch_ae

    :cond_89
    :goto_89
    move-object v3, v4

    .end local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v3  # "dos":Ljava/io/DataOutputStream;
    move-object v6, v7

    .line 536
    .end local v0  # "buf":[B
    .end local v1  # "buffersize":I
    .end local v2  # "dis":Ljava/io/DataInputStream;
    .end local v7  # "fis":Ljava/io/DataInputStream;
    .end local v8  # "read":I
    .restart local v6  # "fis":Ljava/io/DataInputStream;
    :cond_8b
    :goto_8b
    return-void

    .line 521
    .end local v3  # "dos":Ljava/io/DataOutputStream;
    .end local v6  # "fis":Ljava/io/DataInputStream;
    .restart local v0  # "buf":[B
    .restart local v1  # "buffersize":I
    .restart local v2  # "dis":Ljava/io/DataInputStream;
    .restart local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v7  # "fis":Ljava/io/DataInputStream;
    .restart local v8  # "read":I
    :cond_8c
    const/4 v9, 0x0

    :try_start_8d
    invoke-virtual {v4, v0, v9, v8}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_90} :catch_91
    .catchall {:try_start_8d .. :try_end_90} :catchall_b6

    goto :goto_77

    .line 525
    .end local v0  # "buf":[B
    .end local v1  # "buffersize":I
    .end local v8  # "read":I
    :catch_91
    move-exception v5

    move-object v3, v4

    .end local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v3  # "dos":Ljava/io/DataOutputStream;
    move-object v6, v7

    .line 526
    .end local v2  # "dis":Ljava/io/DataInputStream;
    .end local v7  # "fis":Ljava/io/DataInputStream;
    .local v5, "e":Ljava/io/IOException;
    .restart local v6  # "fis":Ljava/io/DataInputStream;
    :goto_94
    :try_start_94
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_a2

    .line 528
    if-eqz v6, :cond_8b

    .line 530
    :try_start_99
    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_9c} :catch_9d

    goto :goto_8b

    .line 531
    :catch_9d
    move-exception v5

    .line 532
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_8b

    .line 528
    .end local v5  # "e":Ljava/io/IOException;
    :catchall_a2
    move-exception v9

    :goto_a3
    if-eqz v6, :cond_a8

    .line 530
    :try_start_a5
    invoke-virtual {v6}, Ljava/io/DataInputStream;->close()V
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_a8} :catch_a9

    .line 528
    :cond_a8
    :goto_a8
    throw v9

    .line 531
    :catch_a9
    move-exception v5

    .line 532
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_a8

    .line 531
    .end local v3  # "dos":Ljava/io/DataOutputStream;
    .end local v5  # "e":Ljava/io/IOException;
    .end local v6  # "fis":Ljava/io/DataInputStream;
    .restart local v0  # "buf":[B
    .restart local v1  # "buffersize":I
    .restart local v2  # "dis":Ljava/io/DataInputStream;
    .restart local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v7  # "fis":Ljava/io/DataInputStream;
    .restart local v8  # "read":I
    :catch_ae
    move-exception v5

    .line 532
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_89

    .line 528
    .end local v0  # "buf":[B
    .end local v1  # "buffersize":I
    .end local v4  # "dos":Ljava/io/DataOutputStream;
    .end local v5  # "e":Ljava/io/IOException;
    .end local v8  # "read":I
    .restart local v3  # "dos":Ljava/io/DataOutputStream;
    :catchall_b3
    move-exception v9

    move-object v6, v7

    .end local v7  # "fis":Ljava/io/DataInputStream;
    .restart local v6  # "fis":Ljava/io/DataInputStream;
    goto :goto_a3

    .end local v3  # "dos":Ljava/io/DataOutputStream;
    .end local v6  # "fis":Ljava/io/DataInputStream;
    .restart local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v7  # "fis":Ljava/io/DataInputStream;
    :catchall_b6
    move-exception v9

    move-object v3, v4

    .end local v4  # "dos":Ljava/io/DataOutputStream;
    .restart local v3  # "dos":Ljava/io/DataOutputStream;
    move-object v6, v7

    .end local v7  # "fis":Ljava/io/DataInputStream;
    .restart local v6  # "fis":Ljava/io/DataInputStream;
    goto :goto_a3

    .line 525
    .end local v2  # "dis":Ljava/io/DataInputStream;
    :catch_ba
    move-exception v5

    goto :goto_94

    .end local v6  # "fis":Ljava/io/DataInputStream;
    .restart local v2  # "dis":Ljava/io/DataInputStream;
    .restart local v7  # "fis":Ljava/io/DataInputStream;
    :catch_bc
    move-exception v5

    move-object v6, v7

    .end local v7  # "fis":Ljava/io/DataInputStream;
    .restart local v6  # "fis":Ljava/io/DataInputStream;
    goto :goto_94
.end method

.method private deletFileandDir(Ljava/io/File;)V
    .registers 10
    .param p1, "dirname"  # Ljava/io/File;

    .prologue
    const/4 v7, 0x0

    .line 549
    if-eqz p1, :cond_f

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_19

    .line 550
    :cond_f
    const-string v4, "STBRemoteServer"

    const-string v5, "deletFileandDir()......directory not exist......"

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 562
    :goto_18
    return-void

    .line 553
    :cond_19
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .local v0, "arr$":[Ljava/io/File;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_1f
    if-ge v2, v3, :cond_57

    aget-object v1, v0, v2

    .line 554
    .local v1, "file":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_4d

    .line 555
    const-string v4, "STBRemoteServer"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "deletFileandDir()......file......"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v7, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 556
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 553
    :cond_4a
    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    .line 557
    :cond_4d
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_4a

    .line 558
    invoke-direct {p0, v1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->deletFileandDir(Ljava/io/File;)V

    goto :goto_4a

    .line 561
    .end local v1  # "file":Ljava/io/File;
    :cond_57
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_18
.end method

.method private deleteFiles(Ljava/lang/String;)V
    .registers 4
    .param p1, "path"  # Ljava/lang/String;

    .prologue
    .line 1113
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1114
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 1115
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1117
    :cond_e
    return-void
.end method

.method private deleteLogFile()V
    .registers 7

    .prologue
    .line 539
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 542
    .local v2, "stbRebootLogPath":Ljava/lang/String;
    invoke-direct {p0, v2}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getLogDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 543
    .local v1, "fileDir":Ljava/lang/String;
    const-string v3, "STBRemoteServer"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "deleteLogFile()......fileDir......"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 544
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 545
    .local v0, "dir":Ljava/io/File;
    invoke-direct {p0, v0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->deletFileandDir(Ljava/io/File;)V

    .line 546
    return-void
.end method

.method private execuLinuxCommand(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 10
    .param p1, "contex"  # Landroid/content/Context;
    .param p2, "clientSocket"  # Ljava/net/Socket;
    .param p3, "msg"  # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 706
    const-string v2, "STBRemoteServer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "execuLinuxCommand() , msg: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 707
    const/4 v1, 0x0

    .line 708
    .local v1, "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v1, Lcom/fiberhome/tools/SocketUtils;

    .end local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    const-string v2, "upgradeserver"

    invoke-direct {v1, v2}, Lcom/fiberhome/tools/SocketUtils;-><init>(Ljava/lang/String;)V

    .line 709
    .restart local v1  # "socketClient":Lcom/fiberhome/tools/SocketUtils;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "system "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fiberhome/tools/SocketUtils;->writeMess(Ljava/lang/String;)V

    .line 710
    invoke-virtual {v1}, Lcom/fiberhome/tools/SocketUtils;->readNetResponseSync()I

    .line 711
    const/16 v0, 0x131

    .line 712
    .local v0, "cmdId":I
    const-string v2, ""

    invoke-static {p2, v0, v2, v5}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 713
    return-void
.end method

.method private getCpuInfo()Ljava/lang/String;
    .registers 11

    .prologue
    .line 1256
    const-string v6, "/proc/stat"

    .line 1257
    .local v6, "path":Ljava/lang/String;
    const-string v2, ""

    .line 1258
    .local v2, "cpu":Ljava/lang/String;
    const/4 v0, 0x0

    .line 1260
    .local v0, "bufferedReader":Ljava/io/BufferedReader;
    :try_start_5
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1261
    .local v4, "f":Ljava/io/File;
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/FileReader;

    invoke-direct {v7, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_14} :catch_4c
    .catchall {:try_start_5 .. :try_end_14} :catchall_5b

    .line 1262
    .end local v0  # "bufferedReader":Ljava/io/BufferedReader;
    .local v1, "bufferedReader":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 1263
    .local v5, "line":Ljava/lang/String;
    :try_start_15
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2a

    .line 1264
    :cond_1b
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2a

    .line 1265
    const-string v7, "cpu "

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_26} :catch_6f
    .catchall {:try_start_15 .. :try_end_26} :catchall_6c

    move-result v7

    if-eqz v7, :cond_1b

    .line 1266
    move-object v2, v5

    .line 1275
    :cond_2a
    if-eqz v1, :cond_2f

    .line 1277
    :try_start_2c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_67

    :cond_2f
    :goto_2f
    move-object v0, v1

    .line 1283
    .end local v1  # "bufferedReader":Ljava/io/BufferedReader;
    .end local v4  # "f":Ljava/io/File;
    .end local v5  # "line":Ljava/lang/String;
    .restart local v0  # "bufferedReader":Ljava/io/BufferedReader;
    :cond_30
    :goto_30
    const-string v7, "STBRemoteServer"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "cpuinfo:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-static {v7, v8, v9}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1284
    return-object v2

    .line 1271
    :catch_4c
    move-exception v3

    .line 1273
    .local v3, "e":Ljava/io/IOException;
    :goto_4d
    :try_start_4d
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_5b

    .line 1275
    if-eqz v0, :cond_30

    .line 1277
    :try_start_52
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_55} :catch_56

    goto :goto_30

    .line 1278
    :catch_56
    move-exception v3

    .line 1279
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_30

    .line 1275
    .end local v3  # "e":Ljava/io/IOException;
    :catchall_5b
    move-exception v7

    :goto_5c
    if-eqz v0, :cond_61

    .line 1277
    :try_start_5e
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_61} :catch_62

    .line 1275
    :cond_61
    :goto_61
    throw v7

    .line 1278
    :catch_62
    move-exception v3

    .line 1279
    .restart local v3  # "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_61

    .line 1278
    .end local v0  # "bufferedReader":Ljava/io/BufferedReader;
    .end local v3  # "e":Ljava/io/IOException;
    .restart local v1  # "bufferedReader":Ljava/io/BufferedReader;
    .restart local v4  # "f":Ljava/io/File;
    .restart local v5  # "line":Ljava/lang/String;
    :catch_67
    move-exception v3

    .line 1279
    .restart local v3  # "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2f

    .line 1275
    .end local v3  # "e":Ljava/io/IOException;
    :catchall_6c
    move-exception v7

    move-object v0, v1

    .end local v1  # "bufferedReader":Ljava/io/BufferedReader;
    .restart local v0  # "bufferedReader":Ljava/io/BufferedReader;
    goto :goto_5c

    .line 1271
    .end local v0  # "bufferedReader":Ljava/io/BufferedReader;
    .restart local v1  # "bufferedReader":Ljava/io/BufferedReader;
    :catch_6f
    move-exception v3

    move-object v0, v1

    .end local v1  # "bufferedReader":Ljava/io/BufferedReader;
    .restart local v0  # "bufferedReader":Ljava/io/BufferedReader;
    goto :goto_4d
.end method

.method private getCpuUsage()D
    .registers 18

    .prologue
    .line 1287
    invoke-direct/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getCpuInfo()Ljava/lang/String;

    move-result-object v2

    .line 1289
    .local v2, "cpu1":Ljava/lang/String;
    const-wide/16 v13, 0x7d0

    :try_start_6
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_9} :catch_e4

    .line 1293
    :goto_9
    invoke-direct/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getCpuInfo()Ljava/lang/String;

    move-result-object v3

    .line 1294
    .local v3, "cpu2":Ljava/lang/String;
    const-string v13, " "

    invoke-virtual {v2, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1295
    .local v0, "c1":[Ljava/lang/String;
    const-string v13, " "

    invoke-virtual {v3, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1296
    .local v1, "c2":[Ljava/lang/String;
    const/4 v13, 0x5

    aget-object v13, v0, v13

    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    .line 1297
    .local v5, "idle1":D
    const/4 v13, 0x5

    aget-object v13, v1, v13

    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    .line 1298
    .local v7, "idle2":D
    const/4 v13, 0x2

    aget-object v13, v0, v13

    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v13

    const/4 v15, 0x3

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x4

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x5

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x6

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x7

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/16 v15, 0x8

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/16 v15, 0x9

    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double v9, v13, v15

    .line 1306
    .local v9, "total1":D
    const/4 v13, 0x2

    aget-object v13, v1, v13

    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v13

    const/4 v15, 0x3

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x4

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x5

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x6

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/4 v15, 0x7

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/16 v15, 0x8

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double/2addr v13, v15

    const/16 v15, 0x9

    aget-object v15, v1, v15

    invoke-static {v15}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    add-double v11, v13, v15

    .line 1314
    .local v11, "total2":D
    const-string v13, "STBRemoteServer"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "total2:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "  toatal1:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    new-array v15, v15, [Ljava/lang/Object;

    invoke-static {v13, v14, v15}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1315
    sub-double v13, v9, v11

    const-wide/16 v15, 0x0

    cmpl-double v13, v13, v15

    if-eqz v13, :cond_ea

    .line 1316
    sub-double v13, v11, v7

    sub-double v15, v9, v5

    sub-double/2addr v13, v15

    sub-double v15, v11, v9

    div-double/2addr v13, v15

    const-wide/high16 v15, 0x4059000000000000L  # 100.0

    mul-double/2addr v13, v15

    .line 1318
    :goto_e3
    return-wide v13

    .line 1290
    .end local v0  # "c1":[Ljava/lang/String;
    .end local v1  # "c2":[Ljava/lang/String;
    .end local v3  # "cpu2":Ljava/lang/String;
    .end local v5  # "idle1":D
    .end local v7  # "idle2":D
    .end local v9  # "total1":D
    .end local v11  # "total2":D
    :catch_e4
    move-exception v4

    .line 1291
    .local v4, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_9

    .line 1318
    .end local v4  # "e":Ljava/lang/InterruptedException;
    .restart local v0  # "c1":[Ljava/lang/String;
    .restart local v1  # "c2":[Ljava/lang/String;
    .restart local v3  # "cpu2":Ljava/lang/String;
    .restart local v5  # "idle1":D
    .restart local v7  # "idle2":D
    .restart local v9  # "total1":D
    .restart local v11  # "total2":D
    :cond_ea
    const-wide/16 v13, 0x0

    goto :goto_e3
.end method

.method private getLogDirectory(Ljava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p1, "logPath"  # Ljava/lang/String;

    .prologue
    const/4 v8, 0x0

    .line 476
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 477
    .local v1, "file1":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 478
    .local v3, "files":[Ljava/io/File;
    const-string v2, ""

    .line 479
    .local v2, "filename":Ljava/lang/String;
    if-eqz v3, :cond_69

    array-length v5, v3

    if-lez v5, :cond_69

    .line 480
    const-string v5, "STBRemoteServer"

    const-string v6, "sdcard is not empty..........."

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 481
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1b
    array-length v5, v3

    if-ge v4, v5, :cond_69

    .line 482
    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_6a

    .line 483
    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 484
    .local v0, "dirName":Ljava/lang/String;
    const-string v5, "STBRemoteServer"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "directory name is : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 485
    const-string v5, "STBLog"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6a

    const-string v5, "up"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6a

    .line 486
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 492
    .end local v0  # "dirName":Ljava/lang/String;
    .end local v4  # "i":I
    :cond_69
    return-object v2

    .line 481
    .restart local v4  # "i":I
    :cond_6a
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b
.end method

.method private getRamUsage()F
    .registers 10

    .prologue
    .line 1244
    const/high16 v3, 0x100000

    .line 1245
    .local v3, "mMB":I
    new-instance v2, Ljava/io/File;

    const-string v6, "/data"

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1246
    .local v2, "file":Ljava/io/File;
    new-instance v1, Landroid/os/StatFs;

    const-string v6, "/data"

    invoke-direct {v1, v6}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1247
    .local v1, "dataFs":Landroid/os/StatFs;
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    int-to-float v7, v3

    div-float v4, v6, v7

    .line 1248
    .local v4, "total":F
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    int-to-float v7, v3

    div-float v0, v6, v7

    .line 1249
    .local v0, "avail":F
    const-string v6, "STBRemoteServer"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getRamUsage(), toatal: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "  avail:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1250
    const/4 v5, 0x0

    .line 1251
    .local v5, "useage":F
    sub-float v6, v4, v0

    div-float/2addr v6, v4

    const/high16 v7, 0x42c80000  # 100.0f

    mul-float v5, v6, v7

    .line 1252
    return v5
.end method

.method private getRunInfo(I)V
    .registers 14
    .param p1, "id"  # I

    .prologue
    const/4 v11, 0x0

    .line 1192
    const/4 v0, 0x0

    .line 1193
    .local v0, "cmdID":I
    const/16 v8, 0x38

    if-ne p1, v8, :cond_91

    .line 1194
    const-string v8, "busybox iostat"

    iput-object v8, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    .line 1195
    const/16 v0, 0x138

    .line 1203
    :cond_c
    :goto_c
    const-string v8, "STBRemoteServer"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getRunInfo(), cmdID: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v11, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1204
    const-string v3, ""

    .line 1205
    .local v3, "msgBuffer":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1206
    .local v7, "tracePro":Ljava/lang/Process;
    const/4 v5, 0x0

    .line 1208
    .local v5, "reader":Ljava/io/BufferedReader;
    :try_start_2a
    const-string v8, "STBRemoteServer"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "11 traceMsg: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1209
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v8

    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v7

    .line 1210
    new-instance v6, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-virtual {v7}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v9, 0x400

    invoke-direct {v6, v8, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_61} :catch_da
    .catchall {:try_start_2a .. :try_end_61} :catchall_a9

    .line 1211
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .local v6, "reader":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 1212
    .local v2, "line":Ljava/lang/String;
    :try_start_62
    new-instance v4, Ljava/io/PrintWriter;

    iget-object v8, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientSocket:Ljava/net/Socket;

    invoke-virtual {v8}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    const/4 v9, 0x1

    invoke-direct {v4, v8, v9}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;Z)V

    .line 1214
    .local v4, "out":Ljava/io/PrintWriter;
    :cond_6e
    :goto_6e
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c3

    .line 1215
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_6e

    .line 1218
    if-eqz v4, :cond_6e

    .line 1219
    invoke-virtual {v4, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_7f} :catch_80
    .catchall {:try_start_62 .. :try_end_7f} :catchall_d7

    goto :goto_6e

    .line 1222
    .end local v4  # "out":Ljava/io/PrintWriter;
    :catch_80
    move-exception v8

    move-object v5, v6

    .line 1225
    .end local v2  # "line":Ljava/lang/String;
    .end local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    :goto_82
    sput v11, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1226
    if-eqz v7, :cond_8a

    .line 1227
    invoke-virtual {v7}, Ljava/lang/Process;->destroy()V

    .line 1228
    const/4 v7, 0x0

    .line 1230
    :cond_8a
    if-eqz v5, :cond_90

    .line 1232
    :try_start_8c
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_8f} :catch_b9

    .line 1233
    .end local v5  # "reader":Ljava/io/BufferedReader;
    :goto_8f
    const/4 v5, 0x0

    .line 1241
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    :cond_90
    :goto_90
    return-void

    .line 1196
    .end local v3  # "msgBuffer":Ljava/lang/String;
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .end local v7  # "tracePro":Ljava/lang/Process;
    :cond_91
    const/16 v8, 0x39

    if-ne p1, v8, :cond_9d

    .line 1197
    const-string v8, "ps"

    iput-object v8, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    .line 1198
    const/16 v0, 0x139

    goto/16 :goto_c

    .line 1199
    :cond_9d
    const/16 v8, 0x3a

    if-ne p1, v8, :cond_c

    .line 1200
    const-string v8, "top -n 1"

    iput-object v8, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->cmdMsg:Ljava/lang/String;

    .line 1201
    const/16 v0, 0x13a

    goto/16 :goto_c

    .line 1225
    .restart local v3  # "msgBuffer":Ljava/lang/String;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    .restart local v7  # "tracePro":Ljava/lang/Process;
    :catchall_a9
    move-exception v8

    :goto_aa
    sput v11, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1226
    if-eqz v7, :cond_b2

    .line 1227
    invoke-virtual {v7}, Ljava/lang/Process;->destroy()V

    .line 1228
    const/4 v7, 0x0

    .line 1230
    :cond_b2
    if-eqz v5, :cond_b8

    .line 1232
    :try_start_b4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_b7
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_b7} :catch_be

    .line 1233
    const/4 v5, 0x0

    .line 1225
    :cond_b8
    :goto_b8
    throw v8

    .line 1234
    :catch_b9
    move-exception v1

    .line 1236
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_90

    .line 1234
    .end local v1  # "e":Ljava/io/IOException;
    :catch_be
    move-exception v1

    .line 1236
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_b8

    .line 1225
    .end local v1  # "e":Ljava/io/IOException;
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .restart local v2  # "line":Ljava/lang/String;
    .restart local v4  # "out":Ljava/io/PrintWriter;
    .restart local v6  # "reader":Ljava/io/BufferedReader;
    :cond_c3
    sput v11, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->isClentSocketRun:I

    .line 1226
    if-eqz v7, :cond_cb

    .line 1227
    invoke-virtual {v7}, Ljava/lang/Process;->destroy()V

    .line 1228
    const/4 v7, 0x0

    .line 1230
    :cond_cb
    if-eqz v6, :cond_d5

    .line 1232
    :try_start_cd
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_cd .. :try_end_d0} :catch_d1

    goto :goto_8f

    .line 1234
    :catch_d1
    move-exception v1

    .line 1236
    .restart local v1  # "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .end local v1  # "e":Ljava/io/IOException;
    :cond_d5
    move-object v5, v6

    .end local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    goto :goto_90

    .line 1225
    .end local v4  # "out":Ljava/io/PrintWriter;
    .end local v5  # "reader":Ljava/io/BufferedReader;
    .restart local v6  # "reader":Ljava/io/BufferedReader;
    :catchall_d7
    move-exception v8

    move-object v5, v6

    .end local v6  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "reader":Ljava/io/BufferedReader;
    goto :goto_aa

    .line 1222
    .end local v2  # "line":Ljava/lang/String;
    :catch_da
    move-exception v8

    goto :goto_82
.end method

.method private getRunMsg()V
    .registers 7

    .prologue
    const/4 v5, 0x4

    const/4 v4, 0x0

    .line 1322
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getCpuUsage()D

    move-result-wide v0

    .line 1323
    invoke-direct {p0}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->getRamUsage()F

    move-result v2

    .line 1324
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1325
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1326
    const/16 v2, 0x137

    .line 1327
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 1328
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1329
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cpuUse="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ramUse="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1331
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->clientSocket:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    invoke-static {v0, v2, v1, v3}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 1332
    return-void
.end method

.method private getchannel(Ljava/net/Socket;)V
    .registers 26
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;,
            Ljava/io/UnsupportedEncodingException;,
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    .line 1121
    const-string v16, "/tmp/channel_info"

    .line 1122
    .local v16, "path":Ljava/lang/String;
    const-string v7, "/tmp/channelList"

    .line 1123
    .local v7, "f1":Ljava/lang/String;
    new-instance v9, Ljava/io/File;

    move-object/from16 v0, v16

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1124
    .local v9, "file":Ljava/io/File;
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v21

    if-eqz v21, :cond_107

    .line 1125
    const-string v21, "STBRemoteServer"

    const-string v22, "/tmp/channel_info exist"

    const/16 v23, 0x0

    move/from16 v0, v23

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v23, v0

    invoke-static/range {v21 .. v23}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1126
    const/16 v17, 0x0

    .line 1127
    .local v17, "reader":Ljava/io/BufferedReader;
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    .line 1129
    .local v3, "content":Ljava/lang/StringBuffer;
    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1130
    .local v11, "fnew":Ljava/io/File;
    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1131
    .local v12, "fos":Ljava/io/FileOutputStream;
    new-instance v15, Ljava/io/OutputStreamWriter;

    invoke-direct {v15, v12}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 1133
    .local v15, "osw":Ljava/io/OutputStreamWriter;
    :try_start_36
    new-instance v8, Ljava/io/FileReader;

    invoke-direct {v8, v9}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 1134
    .local v8, "fReader":Ljava/io/FileReader;
    new-instance v18, Ljava/io/BufferedReader;

    move-object/from16 v0, v18

    invoke-direct {v0, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_42} :catch_15d
    .catchall {:try_start_36 .. :try_end_42} :catchall_132

    .line 1135
    .end local v17  # "reader":Ljava/io/BufferedReader;
    .local v18, "reader":Ljava/io/BufferedReader;
    const/4 v13, 0x0

    .line 1136
    .local v13, "line":Ljava/lang/String;
    const/16 v21, 0x400

    :try_start_45
    move/from16 v0, v21

    new-array v4, v0, [B

    .line 1137
    .local v4, "data":[B
    :goto_49
    invoke-virtual/range {v18 .. v18}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_10c

    .line 1139
    new-instance v14, Lorg/json/JSONObject;

    invoke-direct {v14, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1140
    .local v14, "obj":Lorg/json/JSONObject;
    const-string v21, "UserChannelID"

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1141
    .local v2, "channelId":Ljava/lang/String;
    const-string v21, "TimeShift"

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1142
    .local v10, "flag":Ljava/lang/String;
    const-string v21, "ChannelURL"

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 1143
    .local v19, "url1":Ljava/lang/String;
    const-string v21, "TimeShiftURL"

    move-object/from16 v0, v21

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 1146
    .local v20, "url2":Ljava/lang/String;
    const-string v21, "1"

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_108

    .line 1147
    const-string v10, "YES"

    .line 1151
    :goto_80
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuilder;-><init>()V

    const-string v22, "\n"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, ";"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1152
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v21

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, ";"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1153
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v21

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, ";"

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1154
    new-instance v21, Ljava/lang/StringBuilder;

    invoke-direct/range {v21 .. v21}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v21

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    const-string v22, ""

    invoke-virtual/range {v21 .. v22}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_f2
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_f2} :catch_f4
    .catchall {:try_start_45 .. :try_end_f2} :catchall_159

    goto/16 :goto_49

    .line 1160
    .end local v2  # "channelId":Ljava/lang/String;
    .end local v4  # "data":[B
    .end local v10  # "flag":Ljava/lang/String;
    .end local v14  # "obj":Lorg/json/JSONObject;
    .end local v19  # "url1":Ljava/lang/String;
    .end local v20  # "url2":Ljava/lang/String;
    :catch_f4
    move-exception v5

    move-object/from16 v17, v18

    .line 1161
    .end local v8  # "fReader":Ljava/io/FileReader;
    .end local v13  # "line":Ljava/lang/String;
    .end local v18  # "reader":Ljava/io/BufferedReader;
    .local v5, "e":Ljava/io/IOException;
    .restart local v17  # "reader":Ljava/io/BufferedReader;
    :goto_f7
    :try_start_f7
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_fa
    .catchall {:try_start_f7 .. :try_end_fa} :catchall_132

    .line 1163
    if-eqz v17, :cond_ff

    .line 1165
    :try_start_fc
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedReader;->close()V
    :try_end_ff
    .catch Ljava/io/IOException; {:try_start_fc .. :try_end_ff} :catch_14b

    .line 1170
    :cond_ff
    :goto_ff
    if-eqz v15, :cond_107

    .line 1172
    :try_start_101
    invoke-virtual {v15}, Ljava/io/OutputStreamWriter;->close()V

    .line 1173
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_107
    .catch Ljava/io/IOException; {:try_start_101 .. :try_end_107} :catch_157

    .line 1181
    .end local v3  # "content":Ljava/lang/StringBuffer;
    .end local v5  # "e":Ljava/io/IOException;
    .end local v11  # "fnew":Ljava/io/File;
    .end local v12  # "fos":Ljava/io/FileOutputStream;
    .end local v15  # "osw":Ljava/io/OutputStreamWriter;
    .end local v17  # "reader":Ljava/io/BufferedReader;
    :cond_107
    :goto_107
    return-void

    .line 1149
    .restart local v2  # "channelId":Ljava/lang/String;
    .restart local v3  # "content":Ljava/lang/StringBuffer;
    .restart local v4  # "data":[B
    .restart local v8  # "fReader":Ljava/io/FileReader;
    .restart local v10  # "flag":Ljava/lang/String;
    .restart local v11  # "fnew":Ljava/io/File;
    .restart local v12  # "fos":Ljava/io/FileOutputStream;
    .restart local v13  # "line":Ljava/lang/String;
    .restart local v14  # "obj":Lorg/json/JSONObject;
    .restart local v15  # "osw":Ljava/io/OutputStreamWriter;
    .restart local v18  # "reader":Ljava/io/BufferedReader;
    .restart local v19  # "url1":Ljava/lang/String;
    .restart local v20  # "url2":Ljava/lang/String;
    :cond_108
    :try_start_108
    const-string v10, "NO"

    goto/16 :goto_80

    .line 1157
    .end local v2  # "channelId":Ljava/lang/String;
    .end local v10  # "flag":Ljava/lang/String;
    .end local v14  # "obj":Lorg/json/JSONObject;
    .end local v19  # "url1":Ljava/lang/String;
    .end local v20  # "url2":Ljava/lang/String;
    :cond_10c
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v21

    move-object/from16 v0, v21

    invoke-virtual {v15, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 1158
    invoke-virtual {v15}, Ljava/io/OutputStreamWriter;->flush()V

    .line 1159
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v11, v1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->copyToPc(Ljava/io/File;Ljava/net/Socket;)V
    :try_end_11f
    .catch Ljava/io/IOException; {:try_start_108 .. :try_end_11f} :catch_f4
    .catchall {:try_start_108 .. :try_end_11f} :catchall_159

    .line 1163
    if-eqz v18, :cond_124

    .line 1165
    :try_start_121
    invoke-virtual/range {v18 .. v18}, Ljava/io/BufferedReader;->close()V
    :try_end_124
    .catch Ljava/io/IOException; {:try_start_121 .. :try_end_124} :catch_150

    .line 1170
    :cond_124
    :goto_124
    if-eqz v15, :cond_107

    .line 1172
    :try_start_126
    invoke-virtual {v15}, Ljava/io/OutputStreamWriter;->close()V
    :try_end_129
    .catch Ljava/io/IOException; {:try_start_126 .. :try_end_129} :catch_155

    .line 1173
    :try_start_129
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_12c
    .catch Ljava/io/IOException; {:try_start_129 .. :try_end_12c} :catch_12d

    goto :goto_107

    .line 1174
    :catch_12d
    move-exception v6

    .line 1175
    .end local v4  # "data":[B
    .end local v8  # "fReader":Ljava/io/FileReader;
    .end local v13  # "line":Ljava/lang/String;
    .end local v18  # "reader":Ljava/io/BufferedReader;
    .local v6, "e2":Ljava/io/IOException;
    :goto_12e
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_107

    .line 1163
    .end local v6  # "e2":Ljava/io/IOException;
    .restart local v17  # "reader":Ljava/io/BufferedReader;
    :catchall_132
    move-exception v21

    :goto_133
    if-eqz v17, :cond_138

    .line 1165
    :try_start_135
    invoke-virtual/range {v17 .. v17}, Ljava/io/BufferedReader;->close()V
    :try_end_138
    .catch Ljava/io/IOException; {:try_start_135 .. :try_end_138} :catch_141

    .line 1170
    :cond_138
    :goto_138
    if-eqz v15, :cond_140

    .line 1172
    :try_start_13a
    invoke-virtual {v15}, Ljava/io/OutputStreamWriter;->close()V

    .line 1173
    invoke-virtual {v12}, Ljava/io/FileOutputStream;->close()V
    :try_end_140
    .catch Ljava/io/IOException; {:try_start_13a .. :try_end_140} :catch_146

    .line 1163
    :cond_140
    :goto_140
    throw v21

    .line 1166
    :catch_141
    move-exception v5

    .line 1167
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_138

    .line 1174
    .end local v5  # "e":Ljava/io/IOException;
    :catch_146
    move-exception v6

    .line 1175
    .restart local v6  # "e2":Ljava/io/IOException;
    invoke-virtual {v6}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_140

    .line 1166
    .end local v6  # "e2":Ljava/io/IOException;
    .restart local v5  # "e":Ljava/io/IOException;
    :catch_14b
    move-exception v5

    .line 1167
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_ff

    .line 1166
    .end local v5  # "e":Ljava/io/IOException;
    .end local v17  # "reader":Ljava/io/BufferedReader;
    .restart local v4  # "data":[B
    .restart local v8  # "fReader":Ljava/io/FileReader;
    .restart local v13  # "line":Ljava/lang/String;
    .restart local v18  # "reader":Ljava/io/BufferedReader;
    :catch_150
    move-exception v5

    .line 1167
    .restart local v5  # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_124

    .line 1174
    .end local v5  # "e":Ljava/io/IOException;
    :catch_155
    move-exception v6

    goto :goto_12e

    .end local v4  # "data":[B
    .end local v8  # "fReader":Ljava/io/FileReader;
    .end local v13  # "line":Ljava/lang/String;
    .end local v18  # "reader":Ljava/io/BufferedReader;
    .restart local v5  # "e":Ljava/io/IOException;
    .restart local v17  # "reader":Ljava/io/BufferedReader;
    :catch_157
    move-exception v6

    goto :goto_12e

    .line 1163
    .end local v5  # "e":Ljava/io/IOException;
    .end local v17  # "reader":Ljava/io/BufferedReader;
    .restart local v8  # "fReader":Ljava/io/FileReader;
    .restart local v13  # "line":Ljava/lang/String;
    .restart local v18  # "reader":Ljava/io/BufferedReader;
    :catchall_159
    move-exception v21

    move-object/from16 v17, v18

    .end local v18  # "reader":Ljava/io/BufferedReader;
    .restart local v17  # "reader":Ljava/io/BufferedReader;
    goto :goto_133

    .line 1160
    .end local v8  # "fReader":Ljava/io/FileReader;
    .end local v13  # "line":Ljava/lang/String;
    :catch_15d
    move-exception v5

    goto :goto_f7
.end method

.method public static intToBytes(I)[B
    .registers 4
    .param p0, "n"  # I

    .prologue
    .line 821
    const/4 v1, 0x4

    new-array v0, v1, [B

    .line 822
    .local v0, "src":[B
    const/4 v1, 0x0

    and-int/lit16 v2, p0, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 823
    const/4 v1, 0x1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 824
    const/4 v1, 0x2

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 825
    const/4 v1, 0x3

    shr-int/lit8 v2, p0, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 826
    return-object v0
.end method

.method private startPing(Ljava/net/Socket;Ljava/lang/String;)V
    .registers 5
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "msg"  # Ljava/lang/String;

    .prologue
    .line 1004
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;

    invoke-direct {v1, p0, p2, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$6;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;Ljava/net/Socket;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1044
    .local v0, "ping":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1046
    return-void
.end method

.method private startTraceroute(Ljava/net/Socket;Ljava/lang/String;)V
    .registers 5
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "msg"  # Ljava/lang/String;

    .prologue
    .line 1049
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;

    invoke-direct {v1, p0, p2, p1}, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer$7;-><init>(Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;Ljava/lang/String;Ljava/net/Socket;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1090
    .local v0, "trace":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1092
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3
    .param p1, "arg0"  # Landroid/content/Intent;

    .prologue
    .line 88
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 93
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 94
    const-string v0, "STBRemoteServer"

    const-string v1, "onCreate() function in."

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 95
    const-string v0, "STBRemoteServer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreate() Thread.currentThread().getId()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 98
    sput-object p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    .line 99
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    sget-object v1, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->tools:Lcom/fiberhome/fhremotedebugserver/tools/NetworkTools;

    .line 100
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->severSock:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->listenThread:Ljava/lang/Thread;

    .line 101
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->listenThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 102
    const-string v0, "STBRemoteServer"

    const-string v1, "onCreate...run..."

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 103
    const-string v0, "persist.sys.screencapture.path"

    const-string v1, "/data"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPath:Ljava/lang/String;

    .line 105
    const-string v0, "STBRemoteServer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persist.sys.screencapture.path......"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/STBRemoteServer;->imgPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    return-void
.end method

.method public onDestroy()V
    .registers 1

    .prologue
    .line 110
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 111
    return-void
.end method
