.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;
.super Ljava/lang/Object;
.source "OneKeyService.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fiberhome/fhremotedebugserver/OneKeyService;->showSaveBootInforDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

.field final synthetic val$mChooseDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/fiberhome/fhremotedebugserver/OneKeyService;Landroid/app/Dialog;)V
    .registers 3

    .prologue
    .line 292
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5
    .param p1, "v"  # Landroid/view/View;

    .prologue
    .line 295
    const-string v0, "OneKeyService"

    const-string v1, "OnekeyService start..."

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 296
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/OneKeyService;->access$200(Lcom/fiberhome/fhremotedebugserver/OneKeyService;)V

    .line 297
    iget-object v0, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$9;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 298
    return-void
.end method
