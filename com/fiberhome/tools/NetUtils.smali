.class public Lcom/fiberhome/tools/NetUtils;
.super Ljava/lang/Object;
.source "NetUtils.java"


# static fields
.field private static addr:Ljava/net/InetAddress;

.field public static defaultHwAddrString:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 69
    const/4 v0, 0x0

    sput-object v0, Lcom/fiberhome/tools/NetUtils;->addr:Ljava/net/InetAddress;

    .line 70
    const-string v0, "001122334455"

    sput-object v0, Lcom/fiberhome/tools/NetUtils;->defaultHwAddrString:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .prologue
    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "cannot be instantiated"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static intToInetAddress(I)Ljava/net/InetAddress;
    .registers 5
    .param p0, "hostAddress"  # I

    .prologue
    .line 547
    const/4 v2, 0x4

    new-array v0, v2, [B

    const/4 v2, 0x0

    and-int/lit16 v3, p0, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x1

    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x2

    shr-int/lit8 v3, p0, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x3

    shr-int/lit8 v3, p0, 0x18

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 552
    .local v0, "addressBytes":[B
    :try_start_21
    invoke-static {v0}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;
    :try_end_24
    .catch Ljava/net/UnknownHostException; {:try_start_21 .. :try_end_24} :catch_26

    move-result-object v2

    return-object v2

    .line 553
    :catch_26
    move-exception v1

    .line 554
    .local v1, "e":Ljava/net/UnknownHostException;
    new-instance v2, Ljava/lang/AssertionError;

    invoke-direct {v2}, Ljava/lang/AssertionError;-><init>()V

    throw v2
.end method

.method public static saveNetworkInfo(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 9
    .param p0, "cr"  # Landroid/content/ContentResolver;
    .param p1, "networkType"  # Ljava/lang/String;
    .param p2, "username"  # Ljava/lang/String;
    .param p3, "password"  # Ljava/lang/String;
    .param p4, "ipInfo"  # [Ljava/lang/String;

    .prologue
    .line 799
    const/4 v0, -0x1

    .line 800
    .local v0, "ret":I
    const-string v1, "2"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 818
    :goto_9
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.type"

    invoke-static {p0, v1, v2, p1}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .end local v0  # "ret":I
    :cond_11
    return v0

    .line 802
    .restart local v0  # "ret":I
    :cond_12
    const-string v1, "4"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 803
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.dhcp.username"

    invoke-static {p0, v1, v2, p2}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.dhcp.password"

    invoke-static {p0, v1, v2, p3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 805
    :cond_29
    const-string v1, "3"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 806
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.lan.ipaddr"

    const/4 v3, 0x0

    aget-object v3, p4, v3

    invoke-static {p0, v1, v2, v3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.lan.mask"

    const/4 v3, 0x1

    aget-object v3, p4, v3

    invoke-static {p0, v1, v2, v3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.lan.gateway"

    const/4 v3, 0x2

    aget-object v3, p4, v3

    invoke-static {p0, v1, v2, v3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.lan.dns"

    const/4 v3, 0x3

    aget-object v3, p4, v3

    invoke-static {p0, v1, v2, v3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 810
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.lan.dnsbak"

    const/4 v3, 0x4

    aget-object v3, p4, v3

    invoke-static {p0, v1, v2, v3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    .line 811
    :cond_64
    const-string v1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 812
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.pppoe.username"

    invoke-static {p0, v1, v2, p2}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    sget-object v1, Landroid/provider/fhagent/StbConfigUtil;->SUMMARY_URI:Landroid/net/Uri;

    const-string v2, "network.pppoe.password"

    invoke-static {p0, v1, v2, p3}, Landroid/provider/fhagent/StbConfigUtil;->update(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9
.end method
