.class public Lcom/fiberhome/tools/ApplicationContext;
.super Landroid/app/Application;
.source "ApplicationContext.java"


# static fields
.field private static context:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 6
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 2

    .prologue
    .line 10
    invoke-virtual {p0}, Lcom/fiberhome/tools/ApplicationContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/fiberhome/tools/ApplicationContext;->context:Landroid/content/Context;

    .line 11
    return-void
.end method
