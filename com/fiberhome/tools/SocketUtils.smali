.class public Lcom/fiberhome/tools/SocketUtils;
.super Ljava/lang/Object;
.source "SocketUtils.java"


# instance fields
.field dos:Ljava/io/DataOutputStream;

.field is:Ljava/io/InputStream;

.field lSocket:Landroid/net/LocalSocket;

.field os:Ljava/io/OutputStream;

.field recData:Ljava/lang/String;

.field private socketName:Ljava/lang/String;

.field private syncFlag:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "upgradeserver"

    iput-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->socketName:Ljava/lang/String;

    .line 15
    iput-boolean v2, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    .line 17
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    .line 18
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->is:Ljava/io/InputStream;

    .line 19
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;

    .line 20
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    .line 22
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->recData:Ljava/lang/String;

    .line 41
    iput-boolean v2, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    .line 42
    invoke-virtual {p0}, Lcom/fiberhome/tools/SocketUtils;->connect()V

    .line 43
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 6
    .param p1, "serverName"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "upgradeserver"

    iput-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->socketName:Ljava/lang/String;

    .line 15
    iput-boolean v3, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    .line 17
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    .line 18
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->is:Ljava/io/InputStream;

    .line 19
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;

    .line 20
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    .line 22
    iput-object v1, p0, Lcom/fiberhome/tools/SocketUtils;->recData:Ljava/lang/String;

    .line 29
    const-string v0, "SocketUtil"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init serverName:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    iput-object p1, p0, Lcom/fiberhome/tools/SocketUtils;->socketName:Ljava/lang/String;

    .line 31
    iput-boolean v3, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    .line 32
    invoke-virtual {p0}, Lcom/fiberhome/tools/SocketUtils;->connect()V

    .line 33
    return-void
.end method

.method private intToBytes2(I)[B
    .registers 5
    .param p1, "val"  # I

    .prologue
    .line 101
    const/4 v2, 0x4

    new-array v0, v2, [B

    .line 102
    .local v0, "b":[B
    const/4 v1, 0x3

    .local v1, "i":I
    :goto_4
    if-ltz v1, :cond_10

    .line 103
    mul-int/lit8 v2, v1, 0x8

    shr-int v2, p1, v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    .line 102
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 105
    :cond_10
    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 2

    .prologue
    .line 156
    :try_start_0
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    if-eqz v0, :cond_9

    .line 157
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_9} :catch_36

    .line 163
    :cond_9
    :goto_9
    :try_start_9
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    if-eqz v0, :cond_12

    .line 164
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->close()V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_12} :catch_34

    .line 170
    :cond_12
    :goto_12
    :try_start_12
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->is:Ljava/io/InputStream;

    if-eqz v0, :cond_1b

    .line 171
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->is:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1b} :catch_32

    .line 177
    :cond_1b
    :goto_1b
    :try_start_1b
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;

    if-eqz v0, :cond_24

    .line 178
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_24} :catch_30

    .line 184
    :cond_24
    :goto_24
    :try_start_24
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    if-eqz v0, :cond_2d

    .line 185
    iget-object v0, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_2d} :catch_2e

    .line 190
    :cond_2d
    :goto_2d
    return-void

    .line 187
    :catch_2e
    move-exception v0

    goto :goto_2d

    .line 180
    :catch_30
    move-exception v0

    goto :goto_24

    .line 173
    :catch_32
    move-exception v0

    goto :goto_1b

    .line 166
    :catch_34
    move-exception v0

    goto :goto_12

    .line 159
    :catch_36
    move-exception v0

    goto :goto_9
.end method

.method public connect()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 48
    const-string v2, "SocketUtil"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "socketName:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/fiberhome/tools/SocketUtils;->socketName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    :try_start_1d
    new-instance v2, Landroid/net/LocalSocket;

    invoke-direct {v2}, Landroid/net/LocalSocket;-><init>()V

    iput-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    .line 51
    new-instance v1, Landroid/net/LocalSocketAddress;

    iget-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->socketName:Ljava/lang/String;

    sget-object v3, Landroid/net/LocalSocketAddress$Namespace;->RESERVED:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v1, v2, v3}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    .line 53
    .local v1, "lSocketAddr":Landroid/net/LocalSocketAddress;
    iget-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2, v1}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 54
    iget-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->is:Ljava/io/InputStream;

    .line 55
    iget-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    invoke-virtual {v2}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    iput-object v2, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_42} :catch_43

    .line 60
    .end local v1  # "lSocketAddr":Landroid/net/LocalSocketAddress;
    :goto_42
    return-void

    .line 56
    :catch_43
    move-exception v0

    .line 57
    .local v0, "e":Ljava/io/IOException;
    const-string v2, "SocketUtil"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " connect() Error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_42
.end method

.method public readNetResponseSync()I
    .registers 10

    .prologue
    const/4 v8, 0x0

    .line 114
    const/4 v4, -0x1

    .line 116
    .local v4, "result":I
    :try_start_2
    iget-object v5, p0, Lcom/fiberhome/tools/SocketUtils;->lSocket:Landroid/net/LocalSocket;

    invoke-virtual {v5}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 118
    .local v2, "mRece":Ljava/io/InputStream;
    const/4 v3, 0x0

    .line 119
    .local v3, "receiveLen":I
    :goto_9
    iget-boolean v5, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    if-eqz v5, :cond_83

    .line 120
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v3

    .line 121
    new-array v0, v3, [B

    .line 122
    .local v0, "data":[B
    if-eqz v3, :cond_2d

    .line 123
    invoke-virtual {v2, v0}, Ljava/io/InputStream;->read([B)I

    .line 124
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v0}, Ljava/lang/String;-><init>([B)V

    iput-object v5, p0, Lcom/fiberhome/tools/SocketUtils;->recData:Ljava/lang/String;

    .line 126
    iget-object v5, p0, Lcom/fiberhome/tools/SocketUtils;->recData:Ljava/lang/String;

    const-string v6, "execute ok"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_74

    .line 127
    const/4 v4, 0x0

    .line 128
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2d} :catch_54

    .line 138
    :cond_2d
    :goto_2d
    const-wide/16 v5, 0x32

    :try_start_2f
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_32
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_32} :catch_33
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_54

    goto :goto_9

    .line 139
    :catch_33
    move-exception v1

    .line 140
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_34
    const-string v5, "SocketUtil"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " sleep Error:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_53} :catch_54

    goto :goto_9

    .line 145
    .end local v0  # "data":[B
    .end local v1  # "e":Ljava/lang/InterruptedException;
    .end local v2  # "mRece":Ljava/io/InputStream;
    .end local v3  # "receiveLen":I
    :catch_54
    move-exception v1

    .line 146
    .local v1, "e":Ljava/io/IOException;
    const-string v5, "SocketUtil"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " readNetResponseSync Error:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v8, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 148
    .end local v1  # "e":Ljava/io/IOException;
    :goto_73
    return v4

    .line 131
    .restart local v0  # "data":[B
    .restart local v2  # "mRece":Ljava/io/InputStream;
    .restart local v3  # "receiveLen":I
    :cond_74
    :try_start_74
    iget-object v5, p0, Lcom/fiberhome/tools/SocketUtils;->recData:Ljava/lang/String;

    const-string v6, "failed execute"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 132
    const/4 v4, -0x1

    .line 133
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/fiberhome/tools/SocketUtils;->syncFlag:Z

    goto :goto_2d

    .line 143
    .end local v0  # "data":[B
    :cond_83
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 144
    invoke-virtual {p0}, Lcom/fiberhome/tools/SocketUtils;->close()V
    :try_end_89
    .catch Ljava/io/IOException; {:try_start_74 .. :try_end_89} :catch_54

    goto :goto_73
.end method

.method public writeMess(Ljava/lang/String;)V
    .registers 12
    .param p1, "writestr"  # Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    .line 70
    :try_start_1
    new-instance v6, Ljava/io/DataOutputStream;

    iget-object v7, p0, Lcom/fiberhome/tools/SocketUtils;->os:Ljava/io/OutputStream;

    invoke-direct {v6, v7}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v6, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    array-length v5, v6

    .line 72
    .local v5, "strLen":I
    const-string v6, "SocketUtil"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "writestr:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 73
    invoke-direct {p0, v5}, Lcom/fiberhome/tools/SocketUtils;->intToBytes2(I)[B

    move-result-object v3

    .line 74
    .local v3, "sendLen":[B
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    array-length v6, v6

    add-int/lit8 v6, v6, 0x4

    new-array v0, v6, [B

    .line 75
    .local v0, "allLen":[B
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 77
    .local v4, "srcLen":[B
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_3c
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    array-length v6, v6

    add-int/lit8 v6, v6, 0x4

    if-ge v2, v6, :cond_76

    .line 78
    const/4 v6, 0x4

    if-ge v2, v6, :cond_4f

    .line 79
    aget-byte v6, v3, v2

    aput-byte v6, v0, v2

    .line 77
    :goto_4c
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    .line 81
    :cond_4f
    add-int/lit8 v6, v2, -0x4

    aget-byte v6, v4, v6

    aput-byte v6, v0, v2
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_55} :catch_56

    goto :goto_4c

    .line 88
    .end local v0  # "allLen":[B
    .end local v2  # "i":I
    .end local v3  # "sendLen":[B
    .end local v4  # "srcLen":[B
    .end local v5  # "strLen":I
    :catch_56
    move-exception v1

    .line 89
    .local v1, "e":Ljava/io/IOException;
    const-string v6, "SocketUtil"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " writeMess Error:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v9, [Ljava/lang/Object;

    invoke-static {v6, v7, v8}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 91
    .end local v1  # "e":Ljava/io/IOException;
    :cond_75
    :goto_75
    return-void

    .line 84
    .restart local v0  # "allLen":[B
    .restart local v2  # "i":I
    .restart local v3  # "sendLen":[B
    .restart local v4  # "srcLen":[B
    .restart local v5  # "strLen":I
    :cond_76
    :try_start_76
    iget-object v6, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    if-eqz v6, :cond_75

    .line 85
    iget-object v6, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v6, v0}, Ljava/io/DataOutputStream;->write([B)V

    .line 86
    iget-object v6, p0, Lcom/fiberhome/tools/SocketUtils;->dos:Ljava/io/DataOutputStream;

    invoke-virtual {v6}, Ljava/io/DataOutputStream;->flush()V
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_84} :catch_56

    goto :goto_75
.end method
