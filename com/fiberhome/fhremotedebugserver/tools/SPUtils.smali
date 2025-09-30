.class public Lcom/fiberhome/fhremotedebugserver/tools/SPUtils;
.super Ljava/lang/Object;
.source "SPUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fiberhome/fhremotedebugserver/tools/SPUtils$SharedPreferencesCompat;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    return-void
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "key"  # Ljava/lang/String;
    .param p2, "defaultObject"  # Ljava/lang/Object;

    .prologue
    .line 53
    const-string v1, "share_data"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 55
    .local v0, "sp":Landroid/content/SharedPreferences;
    instance-of v1, p2, Ljava/lang/String;

    if-eqz v1, :cond_12

    .line 56
    check-cast p2, Ljava/lang/String;

    .end local p2  # "defaultObject":Ljava/lang/Object;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 67
    :goto_11
    return-object v1

    .line 57
    .restart local p2  # "defaultObject":Ljava/lang/Object;
    :cond_12
    instance-of v1, p2, Ljava/lang/Integer;

    if-eqz v1, :cond_25

    .line 58
    check-cast p2, Ljava/lang/Integer;

    .end local p2  # "defaultObject":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_11

    .line 59
    .restart local p2  # "defaultObject":Ljava/lang/Object;
    :cond_25
    instance-of v1, p2, Ljava/lang/Boolean;

    if-eqz v1, :cond_38

    .line 60
    check-cast p2, Ljava/lang/Boolean;

    .end local p2  # "defaultObject":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_11

    .line 61
    .restart local p2  # "defaultObject":Ljava/lang/Object;
    :cond_38
    instance-of v1, p2, Ljava/lang/Float;

    if-eqz v1, :cond_4b

    .line 62
    check-cast p2, Ljava/lang/Float;

    .end local p2  # "defaultObject":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_11

    .line 63
    .restart local p2  # "defaultObject":Ljava/lang/Object;
    :cond_4b
    instance-of v1, p2, Ljava/lang/Long;

    if-eqz v1, :cond_5e

    .line 64
    check-cast p2, Ljava/lang/Long;

    .end local p2  # "defaultObject":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_11

    .line 67
    .restart local p2  # "defaultObject":Ljava/lang/Object;
    :cond_5e
    const/4 v1, 0x0

    goto :goto_11
.end method

.method public static put(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 7
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "key"  # Ljava/lang/String;
    .param p2, "object"  # Ljava/lang/Object;

    .prologue
    .line 24
    const-string v2, "share_data"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 25
    .local v1, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 27
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    instance-of v2, p2, Ljava/lang/String;

    if-eqz v2, :cond_18

    .line 28
    check-cast p2, Ljava/lang/String;

    .end local p2  # "object":Ljava/lang/Object;
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 41
    :goto_14
    invoke-static {v0}, Lcom/fiberhome/fhremotedebugserver/tools/SPUtils$SharedPreferencesCompat;->apply(Landroid/content/SharedPreferences$Editor;)V

    .line 42
    return-void

    .line 29
    .restart local p2  # "object":Ljava/lang/Object;
    :cond_18
    instance-of v2, p2, Ljava/lang/Integer;

    if-eqz v2, :cond_26

    .line 30
    check-cast p2, Ljava/lang/Integer;

    .end local p2  # "object":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_14

    .line 31
    .restart local p2  # "object":Ljava/lang/Object;
    :cond_26
    instance-of v2, p2, Ljava/lang/Boolean;

    if-eqz v2, :cond_34

    .line 32
    check-cast p2, Ljava/lang/Boolean;

    .end local p2  # "object":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_14

    .line 33
    .restart local p2  # "object":Ljava/lang/Object;
    :cond_34
    instance-of v2, p2, Ljava/lang/Float;

    if-eqz v2, :cond_42

    .line 34
    check-cast p2, Ljava/lang/Float;

    .end local p2  # "object":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_14

    .line 35
    .restart local p2  # "object":Ljava/lang/Object;
    :cond_42
    instance-of v2, p2, Ljava/lang/Long;

    if-eqz v2, :cond_50

    .line 36
    check-cast p2, Ljava/lang/Long;

    .end local p2  # "object":Ljava/lang/Object;
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-interface {v0, p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_14

    .line 38
    .restart local p2  # "object":Ljava/lang/Object;
    :cond_50
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_14
.end method
