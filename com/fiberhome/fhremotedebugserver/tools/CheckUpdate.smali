.class public Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;
.super Ljava/lang/Object;
.source "CheckUpdate.java"


# static fields
.field private static checkUpdate:Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 39
    const/4 v0, 0x0

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkUpdate:Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;
    .registers 1

    .prologue
    .line 45
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkUpdate:Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    if-nez v0, :cond_b

    .line 46
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    invoke-direct {v0}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;-><init>()V

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkUpdate:Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    .line 48
    :cond_b
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->checkUpdate:Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;

    return-object v0
.end method

.method private readVerFile(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
    .registers 16
    .param p1, "is"  # Ljava/io/InputStream;
    .param p2, "key"  # Ljava/lang/String;

    .prologue
    const/4 v12, 0x0

    .line 304
    const-string v0, ""

    .line 305
    .local v0, "currVer":Ljava/lang/String;
    const/4 v3, 0x0

    .line 306
    .local v3, "reader":Ljava/io/BufferedReader;
    if-nez p1, :cond_9

    .line 307
    const-string v8, ""

    .line 336
    :goto_8
    return-object v8

    .line 310
    :cond_9
    :try_start_9
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    const-string v9, "utf-8"

    invoke-direct {v8, p1, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_15
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_9 .. :try_end_15} :catch_34
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_15} :catch_80
    .catchall {:try_start_9 .. :try_end_15} :catchall_c9

    .line 311
    .end local v3  # "reader":Ljava/io/BufferedReader;
    .local v4, "reader":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 312
    .local v6, "tempString":Ljava/lang/String;
    :cond_16
    :try_start_16
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2c

    .line 313
    invoke-virtual {v6, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_16

    .line 314
    move-object v7, v6

    .line 315
    .local v7, "versionString":Ljava/lang/String;
    const-string v8, "="

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 316
    .local v5, "sourceStrArray":[Ljava/lang/String;
    const/4 v8, 0x1

    aget-object v0, v5, v8
    :try_end_2c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_16 .. :try_end_2c} :catch_11e
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_2c} :catch_11a
    .catchall {:try_start_16 .. :try_end_2c} :catchall_117

    .line 327
    .end local v5  # "sourceStrArray":[Ljava/lang/String;
    .end local v7  # "versionString":Ljava/lang/String;
    :cond_2c
    if-eqz v4, :cond_31

    .line 329
    :try_start_2e
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_f3

    :cond_31
    :goto_31
    move-object v3, v4

    .end local v4  # "reader":Ljava/io/BufferedReader;
    .end local v6  # "tempString":Ljava/lang/String;
    .restart local v3  # "reader":Ljava/io/BufferedReader;
    :cond_32
    :goto_32
    move-object v8, v0

    .line 336
    goto :goto_8

    .line 320
    :catch_34
    move-exception v1

    .line 321
    .local v1, "e1":Ljava/io/UnsupportedEncodingException;
    :goto_35
    :try_start_35
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 322
    const-string v8, "CheckUpdate"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "readVerFile Error:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_57
    .catchall {:try_start_35 .. :try_end_57} :catchall_c9

    .line 327
    if-eqz v3, :cond_32

    .line 329
    :try_start_59
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_5c} :catch_5d

    goto :goto_32

    .line 330
    :catch_5d
    move-exception v2

    .line 331
    .local v2, "e2":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 332
    const-string v8, "CheckUpdate"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "readVerFile Error:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    .end local v1  # "e1":Ljava/io/UnsupportedEncodingException;
    :goto_7c
    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_32

    .line 323
    .end local v2  # "e2":Ljava/io/IOException;
    :catch_80
    move-exception v2

    .line 324
    .restart local v2  # "e2":Ljava/io/IOException;
    :goto_81
    :try_start_81
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 325
    const-string v8, "CheckUpdate"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "readVerFile Error:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a3
    .catchall {:try_start_81 .. :try_end_a3} :catchall_c9

    .line 327
    if-eqz v3, :cond_32

    .line 329
    :try_start_a5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_a8
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_a8} :catch_a9

    goto :goto_32

    .line 330
    :catch_a9
    move-exception v2

    .line 331
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 332
    const-string v8, "CheckUpdate"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "readVerFile Error:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    goto :goto_7c

    .line 327
    .end local v2  # "e2":Ljava/io/IOException;
    :catchall_c9
    move-exception v8

    :goto_ca
    if-eqz v3, :cond_cf

    .line 329
    :try_start_cc
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_cc .. :try_end_cf} :catch_d0

    .line 327
    :cond_cf
    :goto_cf
    throw v8

    .line 330
    :catch_d0
    move-exception v2

    .line 331
    .restart local v2  # "e2":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 332
    const-string v9, "CheckUpdate"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "readVerFile Error:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_cf

    .line 330
    .end local v2  # "e2":Ljava/io/IOException;
    .end local v3  # "reader":Ljava/io/BufferedReader;
    .restart local v4  # "reader":Ljava/io/BufferedReader;
    .restart local v6  # "tempString":Ljava/lang/String;
    :catch_f3
    move-exception v2

    .line 331
    .restart local v2  # "e2":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 332
    const-string v8, "CheckUpdate"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "readVerFile Error:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v12, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_31

    .line 327
    .end local v2  # "e2":Ljava/io/IOException;
    :catchall_117
    move-exception v8

    move-object v3, v4

    .end local v4  # "reader":Ljava/io/BufferedReader;
    .restart local v3  # "reader":Ljava/io/BufferedReader;
    goto :goto_ca

    .line 323
    .end local v3  # "reader":Ljava/io/BufferedReader;
    .restart local v4  # "reader":Ljava/io/BufferedReader;
    :catch_11a
    move-exception v2

    move-object v3, v4

    .end local v4  # "reader":Ljava/io/BufferedReader;
    .restart local v3  # "reader":Ljava/io/BufferedReader;
    goto/16 :goto_81

    .line 320
    .end local v3  # "reader":Ljava/io/BufferedReader;
    .restart local v4  # "reader":Ljava/io/BufferedReader;
    :catch_11e
    move-exception v1

    move-object v3, v4

    .end local v4  # "reader":Ljava/io/BufferedReader;
    .restart local v3  # "reader":Ljava/io/BufferedReader;
    goto/16 :goto_35
.end method


# virtual methods
.method public checkHardwareVer(Ljava/lang/String;)Z
    .registers 15
    .param p1, "zippath"  # Ljava/lang/String;

    .prologue
    const/4 v9, 0x0

    .line 173
    const/4 v2, 0x0

    .line 174
    .local v2, "result":Z
    const-string v7, ""

    .line 175
    .local v7, "updateHarewareVer":Ljava/lang/String;
    const-string v4, ""

    .line 177
    .local v4, "stbHarewareVer":Ljava/lang/String;
    const-string v10, "META-INF/com/android/metadata"

    invoke-virtual {p0, p1, v10}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->getFileFromZIP(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 178
    .local v1, "is":Ljava/io/InputStream;
    const-string v10, "post-build"

    invoke-direct {p0, v1, v10}, Lcom/fiberhome/fhremotedebugserver/tools/CheckUpdate;->readVerFile(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 179
    .local v6, "updateFingerprint":Ljava/lang/String;
    const-string v10, "CheckUpdate"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "updateFingerprint:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    const-string v10, "ro.build.fingerprint"

    const-string v11, ""

    invoke-static {v10, v11}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 183
    .local v3, "stbFingerprint":Ljava/lang/String;
    const-string v10, ":"

    invoke-virtual {v6, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 184
    .local v8, "updateStrs":[Ljava/lang/String;
    const-string v10, ":"

    invoke-virtual {v3, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 186
    .local v5, "stbStrs":[Ljava/lang/String;
    array-length v10, v8

    if-lez v10, :cond_45

    .line 187
    aget-object v7, v8, v9

    .line 190
    :cond_45
    array-length v10, v5

    if-lez v10, :cond_4a

    .line 191
    aget-object v4, v5, v9

    .line 193
    :cond_4a
    const-string v10, "CheckUpdate"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "zippath:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 194
    const-string v10, "CheckUpdate"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "(Package)HarewareVer:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 195
    const-string v10, "CheckUpdate"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "(STB)HarewareVer:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 197
    if-eqz v1, :cond_9d

    .line 198
    :try_start_9a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_9d
    .catch Ljava/io/IOException; {:try_start_9a .. :try_end_9d} :catch_bc

    .line 204
    :cond_9d
    :goto_9d
    if-eqz v7, :cond_b1

    const-string v10, ""

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b1

    if-eqz v4, :cond_b1

    const-string v10, ""

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c1

    .line 206
    :cond_b1
    const-string v10, "CheckUpdate"

    const-string v11, "Error:Hareware version is null"

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v10, v11, v12}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    move v2, v9

    .line 213
    .end local v2  # "result":Z
    :cond_bb
    :goto_bb
    return v2

    .line 200
    .restart local v2  # "result":Z
    :catch_bc
    move-exception v0

    .line 202
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_9d

    .line 210
    .end local v0  # "e":Ljava/io/IOException;
    :cond_c1
    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_bb

    .line 211
    const/4 v2, 0x1

    goto :goto_bb
.end method

.method public getFileFromZIP(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
    .registers 11
    .param p1, "zipfile"  # Ljava/lang/String;
    .param p2, "filepath"  # Ljava/lang/String;

    .prologue
    .line 273
    :try_start_0
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 274
    .local v3, "update":Ljava/util/zip/ZipFile;
    const/4 v2, 0x0

    .line 275
    .local v2, "in":Ljava/io/InputStream;
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .local v1, "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<*>;"
    :cond_a
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_48

    .line 276
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 277
    .local v4, "zipentry":Ljava/util/zip/ZipEntry;
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 278
    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_23} :catch_25

    move-result-object v2

    .line 286
    .end local v1  # "entries":Ljava/util/Enumeration;, "Ljava/util/Enumeration<*>;"
    .end local v2  # "in":Ljava/io/InputStream;
    .end local v3  # "update":Ljava/util/zip/ZipFile;
    .end local v4  # "zipentry":Ljava/util/zip/ZipEntry;
    :goto_24
    return-object v2

    .line 282
    :catch_25
    move-exception v0

    .line 283
    .local v0, "e1":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 284
    const-string v5, "CheckUpdate"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getFileFromZIP Error:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-static {v5, v6, v7}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 286
    .end local v0  # "e1":Ljava/io/IOException;
    :cond_48
    const/4 v2, 0x0

    goto :goto_24
.end method
