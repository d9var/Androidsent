.class public Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$SingleIntance;
.super Ljava/lang/Object;
.source "LoadTipView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SingleIntance"
.end annotation


# static fields
.field private static final INATANCE:Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 29
    new-instance v0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;-><init>(Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$1;)V

    sput-object v0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$SingleIntance;->INATANCE:Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;
    .registers 1

    .prologue
    .line 28
    sget-object v0, Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView$SingleIntance;->INATANCE:Lcom/fiberhome/fhremotedebugserver/tools/LoadTipView;

    return-object v0
.end method
