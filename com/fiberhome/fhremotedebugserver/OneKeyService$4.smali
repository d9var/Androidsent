.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$4;
.super Ljava/lang/Object;
.source "OneKeyService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/OneKeyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V
    .registers 2

    .prologue
    .line 98
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$4;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .prologue
    const/4 v12, 0x0

    .line 102
    const-string v9, "OneKeyService"

    const-string v10, "traceroute info"

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 103
    const-string v7, "/data/local/stb_traceroute.log"

    .line 104
    .local v7, "traceRouteInfo":Ljava/lang/String;
    new-instance v8, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;

    iget-object v9, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$4;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-static {v9}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->access$000(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9, v7}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 105
    .local v8, "traceroute":Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;
    invoke-virtual {v8}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->start()V

    .line 107
    const-wide/16 v9, 0x2710

    :try_start_1c
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1f} :catch_74

    .line 111
    :goto_1f
    invoke-virtual {v8}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTraceRouteDumper;->stopTraceRoute()V

    .line 113
    const-string v9, "OneKeyService"

    const-string v10, "arp info"

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    const-string v1, "/data/local/stb_arp.log"

    .line 115
    .local v1, "arpfile":Ljava/lang/String;
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;

    invoke-direct {v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;-><init>(Ljava/lang/String;)V

    .line 116
    .local v0, "arpDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;
    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;->start()V

    .line 118
    const-wide/16 v9, 0x2710

    :try_start_37
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_3a
    .catch Ljava/lang/InterruptedException; {:try_start_37 .. :try_end_3a} :catch_79

    .line 122
    :goto_3a
    invoke-virtual {v0}, Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;->stopARP()V

    .line 124
    const-string v9, "OneKeyService"

    const-string v10, "top info"

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 125
    const-string v6, "/data/local/stb_top.log"

    .line 126
    .local v6, "topfile":Ljava/lang/String;
    new-instance v5, Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;

    invoke-direct {v5, v6}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;-><init>(Ljava/lang/String;)V

    .line 127
    .local v5, "topDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;
    invoke-virtual {v5}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;->start()V

    .line 129
    const-wide/16 v9, 0x2710

    :try_start_52
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_55
    .catch Ljava/lang/InterruptedException; {:try_start_52 .. :try_end_55} :catch_7e

    .line 133
    :goto_55
    invoke-virtual {v5}, Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;->stopTOP()V

    .line 135
    const-string v9, "OneKeyService"

    const-string v10, "ifconfig info"

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v9, v10, v11}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    const-string v2, "/data/local/stb_ifconfig.log"

    .line 137
    .local v2, "configfile":Ljava/lang/String;
    new-instance v4, Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;

    invoke-direct {v4, v2}, Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;-><init>(Ljava/lang/String;)V

    .line 138
    .local v4, "ifconfigDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;->start()V

    .line 140
    const-wide/16 v9, 0x2710

    :try_start_6d
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_70
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_70} :catch_83

    .line 144
    :goto_70
    invoke-virtual {v4}, Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;->stopTOP()V

    .line 147
    return-void

    .line 108
    .end local v0  # "arpDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;
    .end local v1  # "arpfile":Ljava/lang/String;
    .end local v2  # "configfile":Ljava/lang/String;
    .end local v4  # "ifconfigDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;
    .end local v5  # "topDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;
    .end local v6  # "topfile":Ljava/lang/String;
    :catch_74
    move-exception v3

    .line 109
    .local v3, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1f

    .line 119
    .end local v3  # "e":Ljava/lang/InterruptedException;
    .restart local v0  # "arpDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalARPDumper;
    .restart local v1  # "arpfile":Ljava/lang/String;
    :catch_79
    move-exception v3

    .line 120
    .restart local v3  # "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_3a

    .line 130
    .end local v3  # "e":Ljava/lang/InterruptedException;
    .restart local v5  # "topDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalTOPDumper;
    .restart local v6  # "topfile":Ljava/lang/String;
    :catch_7e
    move-exception v3

    .line 131
    .restart local v3  # "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_55

    .line 141
    .end local v3  # "e":Ljava/lang/InterruptedException;
    .restart local v2  # "configfile":Ljava/lang/String;
    .restart local v4  # "ifconfigDumper":Lcom/fiberhome/fhremotedebugserver/tools/LocalIFCONFIGDumper;
    :catch_83
    move-exception v3

    .line 142
    .restart local v3  # "e":Ljava/lang/InterruptedException;
    invoke-virtual {v3}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_70
.end method
