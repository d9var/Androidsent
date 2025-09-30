.class Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;
.super Ljava/lang/Object;
.source "OneKeyService.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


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
    .line 311
    iput-object p1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;->this$0:Lcom/fiberhome/fhremotedebugserver/OneKeyService;

    iput-object p2, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 8
    .param p1, "dialog"  # Landroid/content/DialogInterface;
    .param p2, "keyCode"  # I
    .param p3, "event"  # Landroid/view/KeyEvent;

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 314
    sparse-switch p2, :sswitch_data_34

    move v0, v1

    .line 330
    :goto_6
    return v0

    .line 316
    :sswitch_7
    const-string v2, "OneKeyService"

    const-string v3, "OnekeyService KEYCODE_HOME"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 317
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_6

    .line 321
    :sswitch_16
    const-string v2, "OneKeyService"

    const-string v3, "OnekeyService KEYCODE_SETTINGS"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 322
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_6

    .line 325
    :sswitch_25
    const-string v2, "OneKeyService"

    const-string v3, "OnekeyService KEYCODE_BACK"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v1}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 326
    iget-object v1, p0, Lcom/fiberhome/fhremotedebugserver/OneKeyService$11;->val$mChooseDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_6

    .line 314
    :sswitch_data_34
    .sparse-switch
        0x3 -> :sswitch_7
        0x4 -> :sswitch_25
        0xb0 -> :sswitch_16
    .end sparse-switch
.end method
