.class public Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
.super Ljava/lang/Object;
.source "SocketMsg.java"


# static fields
.field public static everynum:I

.field public static softwareBuf:[B

.field public static softwaretemp:[B

.field public static totalnum:I


# instance fields
.field public mCmdId:I

.field public mMsgBuf:Ljava/lang/String;

.field public mMsgLen:I

.field public mUser:Ljava/lang/String;

.field private sockBuf:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/16 v2, 0x400

    const/4 v1, 0x0

    .line 22
    new-array v0, v2, [B

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->softwaretemp:[B

    .line 23
    sput v1, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->totalnum:I

    .line 24
    sput v1, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->everynum:I

    .line 25
    new-array v0, v2, [B

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->softwareBuf:[B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 11
    .param p1, "user"  # Ljava/lang/String;
    .param p2, "cmdId"  # I
    .param p3, "msgBuf"  # Ljava/lang/String;
    .param p4, "msgLen"  # I

    .prologue
    const/4 v5, 0x0

    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v2, ""

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mUser:Ljava/lang/String;

    .line 15
    iput v5, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mCmdId:I

    .line 16
    const-string v2, ""

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgBuf:Ljava/lang/String;

    .line 17
    iput v5, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgLen:I

    .line 19
    const/16 v2, 0xfb8

    new-array v2, v2, [B

    iput-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    .line 198
    const/4 v0, 0x0

    .line 200
    .local v0, "offset":I
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mUser:Ljava/lang/String;

    .line 201
    iput p2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mCmdId:I

    .line 202
    iput-object p3, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgBuf:Ljava/lang/String;

    .line 203
    iput p4, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->mMsgLen:I

    .line 205
    const-string v2, "SocketMsg"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SocketMsg(), user = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 206
    const-string v2, "SocketMsg"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SocketMsg(), cmdId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 207
    const-string v2, "SocketMsg"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SocketMsg(), msgBuf = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 208
    const-string v2, "SocketMsg"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SocketMsg(), msgLen = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 211
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 212
    .local v1, "tmpBuf":[B
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    array-length v3, v1

    invoke-static {v1, v5, v2, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 213
    const/16 v0, 0x10

    .line 216
    invoke-static {p2}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->tolh(I)[B

    move-result-object v1

    .line 217
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    array-length v3, v1

    invoke-static {v1, v5, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 218
    add-int/lit8 v0, v0, 0x4

    .line 221
    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 222
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    array-length v3, v1

    invoke-static {v1, v5, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 223
    add-int/lit16 v0, v0, 0xfa0

    .line 226
    invoke-static {p2}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->tolh(I)[B

    move-result-object v1

    .line 227
    iget-object v2, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    array-length v3, v1

    invoke-static {v1, v5, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 228
    return-void
.end method

.method public static getSocketMsg([B)Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;
    .registers 13
    .param p0, "bArr"  # [B

    .prologue
    const/4 v11, 0x4

    const/16 v10, 0xfa0

    const/4 v9, 0x0

    .line 121
    const-string v5, ""

    .line 122
    .local v5, "user":Ljava/lang/String;
    const/4 v0, 0x0

    .line 123
    .local v0, "cmdId":I
    const-string v1, ""

    .line 124
    .local v1, "msgBuf":Ljava/lang/String;
    const/4 v2, 0x0

    .line 125
    .local v2, "msgLen":I
    new-array v4, v10, [B

    .line 126
    .local v4, "temp":[B
    const/4 v3, 0x0

    .line 128
    .local v3, "offset":I
    const-string v6, "SocketMsg"

    const-string v7, "getSocketMsg function in."

    new-array v8, v9, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 130
    const/16 v6, 0xf

    invoke-static {p0, v6}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->toStr([BI)Ljava/lang/String;

    move-result-object v5

    .line 131
    const/16 v3, 0x10

    .line 134
    invoke-static {p0, v3, v4, v9, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 135
    invoke-static {v4}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->vtolh([B)I

    move-result v0

    .line 136
    add-int/lit8 v3, v3, 0x4

    .line 139
    invoke-static {p0, v3, v4, v9, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 140
    invoke-static {v4, v10}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->toStr([BI)Ljava/lang/String;

    move-result-object v1

    .line 141
    add-int/lit16 v3, v3, 0xfa0

    .line 144
    invoke-static {p0, v3, v4, v9, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 145
    invoke-static {v4}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->vtolh([B)I

    move-result v2

    .line 147
    new-instance v6, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;

    invoke-direct {v6, v5, v0, v1, v2}, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    return-object v6
.end method

.method private static toStr([BI)Ljava/lang/String;
    .registers 6
    .param p0, "valArr"  # [B
    .param p1, "maxLen"  # I

    .prologue
    const/4 v3, 0x0

    .line 52
    const/4 v0, 0x0

    .line 54
    .local v0, "index":I
    :goto_2
    array-length v2, p0

    if-ge v0, v2, :cond_b

    if-ge v0, p1, :cond_b

    .line 55
    aget-byte v2, p0, v0

    if-nez v2, :cond_16

    .line 61
    :cond_b
    new-array v1, v0, [B

    .line 62
    .local v1, "temp":[B
    invoke-static {p0, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 63
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V

    return-object v2

    .line 58
    .end local v1  # "temp":[B
    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_2
.end method

.method private static tolh(I)[B
    .registers 4
    .param p0, "n"  # I

    .prologue
    .line 35
    const/4 v1, 0x4

    new-array v0, v1, [B

    .line 36
    .local v0, "b":[B
    const/4 v1, 0x0

    and-int/lit16 v2, p0, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 37
    const/4 v1, 0x1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 38
    const/4 v1, 0x2

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 39
    const/4 v1, 0x3

    shr-int/lit8 v2, p0, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 41
    return-object v0
.end method

.method private static vtolh([B)I
    .registers 5
    .param p0, "bArr"  # [B

    .prologue
    .line 74
    const/4 v2, 0x0

    .line 76
    .local v2, "n":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_2
    array-length v3, p0

    if-ge v0, v3, :cond_13

    const/4 v3, 0x4

    if-ge v0, v3, :cond_13

    .line 77
    mul-int/lit8 v1, v0, 0x8

    .line 78
    .local v1, "left":I
    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    shl-int/2addr v3, v1

    add-int/2addr v2, v3

    .line 76
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 81
    .end local v1  # "left":I
    :cond_13
    return v2
.end method


# virtual methods
.method public getSockBuf()[B
    .registers 2

    .prologue
    .line 236
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/data/SocketMsg;->sockBuf:[B

    return-object v0
.end method
