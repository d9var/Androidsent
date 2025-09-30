.class public Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;
.super Ljava/lang/Object;
.source "DisplayTools.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p0, "sb"  # Ljava/lang/StringBuffer;
    .param p1, "paramName"  # Ljava/lang/String;
    .param p2, "paramValue"  # Ljava/lang/String;

    .prologue
    const/4 v3, 0x0

    .line 457
    const-string v0, "STBRemoteServer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paramName "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 458
    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 459
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 460
    const-string v0, "STBRemoteServer"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "paramValue "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 461
    invoke-virtual {p0, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 462
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 463
    return-void
.end method

.method public static getDisplayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 21
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 42
    const-string v6, ""

    .line 43
    .local v6, "msgBuf":Ljava/lang/String;
    const/4 v7, 0x0

    .line 44
    .local v7, "msgLen":I
    const/4 v1, 0x0

    .line 45
    .local v1, "cmdId":I
    const/4 v11, 0x0

    .line 46
    .local v11, "ret":Z
    const/4 v14, 0x0

    .line 47
    .local v14, "strB":Ljava/lang/StringBuffer;
    new-instance v14, Ljava/lang/StringBuffer;

    .end local v14  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v14}, Ljava/lang/StringBuffer;-><init>()V

    .line 48
    .restart local v14  # "strB":Ljava/lang/StringBuffer;
    const-string v15, "\n"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 50
    new-instance v4, Landroid/provider/fhagent/DisplayManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v4, v0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 52
    .local v4, "displayManager":Landroid/provider/fhagent/DisplayManagerImpl;
    invoke-virtual {v4}, Landroid/provider/fhagent/DisplayManagerImpl;->getOutRange()Landroid/graphics/Rect;

    move-result-object v9

    .line 53
    .local v9, "rect":Landroid/graphics/Rect;
    move-object/from16 v0, p0

    invoke-static {v4, v0}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedResolution(Landroid/provider/fhagent/DisplayManagerImpl;Landroid/content/Context;)I

    move-result v10

    .line 55
    .local v10, "resolutionSelected":I
    invoke-virtual {v4}, Landroid/provider/fhagent/DisplayManagerImpl;->getSupportColorSpaceList()Ljava/lang/String;

    move-result-object v2

    .line 56
    .local v2, "colorList":Ljava/lang/String;
    invoke-static {v4, v2}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedColor(Landroid/provider/fhagent/DisplayManagerImpl;Ljava/lang/String;)I

    move-result v3

    .line 57
    .local v3, "colorSelected":I
    invoke-static {v4}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedProportion(Landroid/provider/fhagent/DisplayManagerImpl;)I

    move-result v8

    .line 58
    .local v8, "proportionSelected":I
    invoke-static {}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedFontsize()I

    move-result v5

    .line 59
    .local v5, "fontsizeSelected":I
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedSleeptime(Landroid/content/Context;)I

    move-result v13

    .line 60
    .local v13, "sleeptimeSelected":I
    const-string v15, "tt"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    const-string v17, "sleeptime_selected "

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-static/range {p0 .. p0}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->getSelectedSleeppic(Landroid/content/Context;)I

    move-result v12

    .line 62
    .local v12, "sleeppicSelected":I
    const-string v15, "tt"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    const-string v17, "sleeppic_selected "

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v15 .. v16}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    const-string v15, "display.right"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v9, Landroid/graphics/Rect;->right:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v15, "display.left"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v9, Landroid/graphics/Rect;->left:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v15, "display.buttom"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v9, Landroid/graphics/Rect;->bottom:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v15, "display.top"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v9, Landroid/graphics/Rect;->top:I

    move/from16 v17, v0

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v15, "display.resolution"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v15, "display.color"

    invoke-static {v14, v15, v2}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v15, "display.colorindex"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    const-string v15, "display.proportion"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string v15, "display.fontsize"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v15, "display.sleeptime"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    const-string v15, "display.sleeppic"

    new-instance v16, Ljava/lang/StringBuilder;

    invoke-direct/range {v16 .. v16}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v0, v16

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v16

    const-string v17, ""

    invoke-virtual/range {v16 .. v17}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v14 .. v16}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools;->buildDisplayParamLine(Ljava/lang/StringBuffer;Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const/16 v1, 0x114

    .line 82
    invoke-virtual {v14}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    .line 83
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    .line 84
    move-object/from16 v0, p1

    invoke-static {v0, v1, v6, v7}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 85
    return-void
.end method

.method private static getSelectedColor(Landroid/provider/fhagent/DisplayManagerImpl;Ljava/lang/String;)I
    .registers 9
    .param p0, "displayManager"  # Landroid/provider/fhagent/DisplayManagerImpl;
    .param p1, "colorList"  # Ljava/lang/String;

    .prologue
    const/4 v3, -0x1

    .line 89
    if-nez p1, :cond_5

    move v2, v3

    .line 101
    :cond_4
    :goto_4
    return v2

    .line 92
    :cond_5
    const-string v4, ","

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 94
    .local v1, "colors":[Ljava/lang/String;
    invoke-virtual {p0}, Landroid/provider/fhagent/DisplayManagerImpl;->getColorspaceMode()Ljava/lang/String;

    move-result-object v0

    .line 95
    .local v0, "colormode":Ljava/lang/String;
    const-string v4, "STBRemoteServer"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "initdate........colormode........"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_28
    array-length v4, v1

    if-ge v2, v4, :cond_38

    .line 97
    if-eqz v0, :cond_35

    aget-object v4, v1, v2

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 96
    :cond_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_38
    move v2, v3

    .line 101
    goto :goto_4
.end method

.method private static getSelectedFontsize()I
    .registers 4

    .prologue
    const/high16 v3, 0x3f800000  # 1.0f

    .line 140
    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1}, Landroid/content/res/Configuration;-><init>()V

    .line 142
    .local v1, "mConfig":Landroid/content/res/Configuration;
    :try_start_7
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/app/IActivityManager;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/Configuration;->updateFrom(Landroid/content/res/Configuration;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_12} :catch_1a

    .line 147
    iget v2, v1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1d

    .line 148
    const/4 v2, 0x2

    .line 154
    :goto_19
    return v2

    .line 144
    :catch_1a
    move-exception v0

    .line 145
    .local v0, "e":Ljava/lang/Exception;
    const/4 v2, -0x1

    goto :goto_19

    .line 150
    .end local v0  # "e":Ljava/lang/Exception;
    :cond_1d
    iget v2, v1, Landroid/content/res/Configuration;->fontScale:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_25

    .line 151
    const/4 v2, 0x0

    goto :goto_19

    .line 154
    :cond_25
    const/4 v2, 0x1

    goto :goto_19
.end method

.method private static getSelectedProportion(Landroid/provider/fhagent/DisplayManagerImpl;)I
    .registers 2
    .param p0, "displayManager"  # Landroid/provider/fhagent/DisplayManagerImpl;

    .prologue
    .line 159
    invoke-virtual {p0}, Landroid/provider/fhagent/DisplayManagerImpl;->getAspectRatio()I

    move-result v0

    return v0
.end method

.method private static getSelectedResolution(Landroid/provider/fhagent/DisplayManagerImpl;Landroid/content/Context;)I
    .registers 13
    .param p0, "displayManager"  # Landroid/provider/fhagent/DisplayManagerImpl;
    .param p1, "context"  # Landroid/content/Context;

    .prologue
    const/4 v10, -0x2

    const/4 v4, 0x0

    .line 164
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f040003

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    .line 165
    .local v6, "resolutionValues":[Ljava/lang/String;
    const/4 v1, -0x1

    .line 166
    .local v1, "deviceType":I
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 173
    .local v7, "resolver":Landroid/content/ContentResolver;
    const-string v8, "display_px"

    invoke-static {v7, v8, v10}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v8

    if-ne v10, v8, :cond_3d

    .line 174
    invoke-virtual {p0}, Landroid/provider/fhagent/DisplayManagerImpl;->getFmt()I

    move-result v3

    .line 175
    .local v3, "fmtVal":I
    const-string v8, "STBRemoteServer"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "initView: fmtVal = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 176
    const-string v8, "display_px"

    invoke-static {v7, v8, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 178
    .end local v3  # "fmtVal":I
    :cond_3d
    const-string v8, "display_px"

    invoke-static {v7, v8}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 179
    .local v5, "resolutionName":Ljava/lang/String;
    const/4 v0, 0x1

    .line 181
    .local v0, "autoType":I
    :try_start_44
    invoke-virtual {p0, v7}, Landroid/provider/fhagent/DisplayManagerImpl;->getOptimalFormatEnable(Landroid/content/ContentResolver;)I

    move-result v0

    .line 182
    const-string v8, "STBRemoteServer"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "autoType = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    new-array v10, v10, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_63} :catch_67

    .line 186
    :goto_63
    const/4 v8, 0x1

    if-ne v0, v8, :cond_74

    .line 195
    :cond_66
    :goto_66
    return v4

    .line 183
    :catch_67
    move-exception v2

    .line 184
    .local v2, "e":Ljava/lang/Exception;
    const-string v8, "STBRemoteServer"

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Object;

    invoke-static {v8, v9, v10}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_63

    .line 189
    .end local v2  # "e":Ljava/lang/Exception;
    :cond_74
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_75
    array-length v8, v6

    if-ge v4, v8, :cond_83

    .line 190
    aget-object v8, v6, v4

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_66

    .line 189
    add-int/lit8 v4, v4, 0x1

    goto :goto_75

    .line 195
    :cond_83
    const/4 v4, -0x1

    goto :goto_66
.end method

.method private static getSelectedSleeppic(Landroid/content/Context;)I
    .registers 7
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    .line 127
    :try_start_0
    const-string v3, "com.fiberhome.settings"

    const/4 v4, 0x2

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 129
    .local v0, "ct":Landroid/content/Context;
    const-string v3, "pingbao"

    const/4 v4, 0x4

    invoke-virtual {v0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 131
    .local v2, "sp":Landroid/content/SharedPreferences;
    const-string v3, "item"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_14
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_14} :catch_16

    move-result v3

    .line 136
    .end local v0  # "ct":Landroid/content/Context;
    .end local v2  # "sp":Landroid/content/SharedPreferences;
    :goto_15
    return v3

    .line 132
    :catch_16
    move-exception v1

    .line 133
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 134
    const-string v3, "tt"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSelectedSleeppic "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    const/4 v3, -0x1

    goto :goto_15
.end method

.method private static getSelectedSleeptime(Landroid/content/Context;)I
    .registers 11
    .param p0, "context"  # Landroid/content/Context;

    .prologue
    const/4 v6, -0x1

    .line 105
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f040004

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    .line 108
    .local v5, "timeValueArr":[Ljava/lang/String;
    :try_start_c
    const-string v7, "com.fiberhome.settings"

    const/4 v8, 0x2

    invoke-virtual {p0, v7, v8}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    .line 110
    .local v0, "ct":Landroid/content/Context;
    const-string v7, "wallpapers_time"

    const/4 v8, 0x4

    invoke-virtual {v0, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 112
    .local v4, "sp":Landroid/content/SharedPreferences;
    const-string v7, "wallpapers_time"

    const/4 v8, -0x1

    invoke-interface {v4, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 113
    .local v3, "oldTime":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_22
    array-length v7, v5

    if-ge v2, v7, :cond_64

    .line 114
    aget-object v7, v5, v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_3d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_3d} :catch_44

    move-result v7

    if-eqz v7, :cond_41

    .line 122
    .end local v0  # "ct":Landroid/content/Context;
    .end local v2  # "i":I
    .end local v3  # "oldTime":I
    .end local v4  # "sp":Landroid/content/SharedPreferences;
    :goto_40
    return v2

    .line 113
    .restart local v0  # "ct":Landroid/content/Context;
    .restart local v2  # "i":I
    .restart local v3  # "oldTime":I
    .restart local v4  # "sp":Landroid/content/SharedPreferences;
    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    .line 118
    .end local v0  # "ct":Landroid/content/Context;
    .end local v2  # "i":I
    .end local v3  # "oldTime":I
    .end local v4  # "sp":Landroid/content/SharedPreferences;
    :catch_44
    move-exception v1

    .line 119
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    .line 120
    const-string v7, "tt"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getSelectedSleeptime "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$NameNotFoundException;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1  # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_64
    move v2, v6

    .line 122
    goto :goto_40
.end method

.method public static setAspectRatio(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 10
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 412
    const-string v3, ""

    .line 413
    .local v3, "msgBuf":Ljava/lang/String;
    const/4 v4, 0x0

    .line 414
    .local v4, "msgLen":I
    const/4 v5, 0x0

    .line 415
    .local v5, "strB":Ljava/lang/StringBuffer;
    new-instance v5, Ljava/lang/StringBuffer;

    .end local v5  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 416
    .restart local v5  # "strB":Ljava/lang/StringBuffer;
    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 417
    const/16 v0, 0x134

    .line 419
    .local v0, "cmdId":I
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 420
    .local v2, "mode":I
    new-instance v1, Landroid/provider/fhagent/DisplayManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 421
    .local v1, "displayManagerImp":Landroid/provider/fhagent/DisplayManagerImpl;
    invoke-virtual {v1, v2}, Landroid/provider/fhagent/DisplayManagerImpl;->setAspectRatio(I)I

    .line 423
    const-string v6, "success\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 425
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 426
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 427
    invoke-static {p1, v0, v3, v4}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 428
    return-void
.end method

.method public static setAudioOutput(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 10
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 437
    const-string v3, ""

    .line 438
    .local v3, "msgBuf":Ljava/lang/String;
    const/4 v4, 0x0

    .line 439
    .local v4, "msgLen":I
    const/4 v5, 0x0

    .line 440
    .local v5, "strB":Ljava/lang/StringBuffer;
    new-instance v5, Ljava/lang/StringBuffer;

    .end local v5  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 441
    .restart local v5  # "strB":Ljava/lang/StringBuffer;
    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 442
    const/16 v0, 0x134

    .line 444
    .local v0, "cmdId":I
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 445
    .local v2, "mode":I
    new-instance v1, Landroid/provider/fhagent/AudioServiceImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/AudioServiceImpl;-><init>(Landroid/content/Context;)V

    .line 446
    .local v1, "mAOService":Landroid/provider/fhagent/AudioServiceImpl;
    const/4 v6, 0x1

    invoke-virtual {v1, v6, v2}, Landroid/provider/fhagent/AudioServiceImpl;->setAudioOutput(II)I

    .line 448
    const-string v6, "success\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 450
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 451
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 452
    invoke-static {p1, v0, v3, v4}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 453
    return-void
.end method

.method public static setDisplayConfig(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 44
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 200
    const/16 v17, 0x0

    .line 201
    .local v17, "line":Ljava/lang/String;
    const/16 v22, 0x0

    .line 202
    .local v22, "paramName":Ljava/lang/String;
    const/16 v23, 0x0

    .line 203
    .local v23, "paramVal":Ljava/lang/String;
    const/16 v36, 0x0

    .line 204
    .local v36, "trimLine":Ljava/lang/String;
    const/16 v21, 0x0

    .line 205
    .local v21, "msgLen":I
    const/4 v5, 0x0

    .line 206
    .local v5, "cmdId":I
    const/16 v24, 0x0

    .line 207
    .local v24, "pos":I
    const/16 v29, 0x0

    .line 208
    .local v29, "ret":Z
    const-string v37, "STBRemoteServer"

    const-string v38, "SetStbConfig() Function in."

    const/16 v39, 0x0

    move/from16 v0, v39

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v39, v0

    invoke-static/range {v37 .. v39}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    new-instance v15, Ljava/io/ByteArrayInputStream;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v37

    move-object/from16 v0, v37

    invoke-direct {v15, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 210
    .local v15, "input":Ljava/io/InputStream;
    new-instance v25, Ljava/io/BufferedReader;

    new-instance v37, Ljava/io/InputStreamReader;

    move-object/from16 v0, v37

    invoke-direct {v0, v15}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    move-object/from16 v0, v25

    move-object/from16 v1, v37

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 211
    .local v25, "reader":Ljava/io/BufferedReader;
    new-instance v10, Landroid/provider/fhagent/DisplayManagerImpl;

    move-object/from16 v0, p0

    invoke-direct {v10, v0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 213
    .local v10, "displayManager":Landroid/provider/fhagent/DisplayManagerImpl;
    invoke-virtual {v10}, Landroid/provider/fhagent/DisplayManagerImpl;->getOutRange()Landroid/graphics/Rect;

    move-result-object v26

    .line 214
    .local v26, "rect":Landroid/graphics/Rect;
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v28

    .line 216
    .local v28, "resolver":Landroid/content/ContentResolver;
    :cond_48
    :goto_48
    :try_start_48
    invoke-virtual/range {v25 .. v25}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_33a

    .line 217
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v36

    .line 218
    const-string v37, "#"

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v37

    if-nez v37, :cond_48

    .line 219
    const-string v37, "="

    invoke-virtual/range {v36 .. v37}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v24

    .line 220
    const/16 v37, -0x1

    move/from16 v0, v24

    move/from16 v1, v37

    if-eq v0, v1, :cond_48

    .line 223
    const/16 v37, 0x0

    move-object/from16 v0, v36

    move/from16 v1, v37

    move/from16 v2, v24

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v37

    invoke-virtual/range {v37 .. v37}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v22

    .line 224
    add-int/lit8 v37, v24, 0x1

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->length()I

    move-result v38

    invoke-virtual/range {v36 .. v38}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v23

    .line 225
    const-string v37, "STBRemoteServer"

    new-instance v38, Ljava/lang/StringBuilder;

    invoke-direct/range {v38 .. v38}, Ljava/lang/StringBuilder;-><init>()V

    const-string v39, "setDisplayConfig, Name: "

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v38

    move-object/from16 v0, v38

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v38

    const-string v39, ", Value: "

    invoke-virtual/range {v38 .. v39}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v38

    move-object/from16 v0, v38

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v38

    invoke-virtual/range {v38 .. v38}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v38

    const/16 v39, 0x0

    move/from16 v0, v39

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v39, v0

    invoke-static/range {v37 .. v39}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 228
    if-eqz v22, :cond_b8

    if-nez v23, :cond_d0

    .line 229
    :cond_b8
    const-string v37, "STBRemoteServer"

    const-string v38, "setDisplayConfig(),parameter error!"

    const/16 v39, 0x0

    move/from16 v0, v39

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v39, v0

    invoke-static/range {v37 .. v39}, Lcom/fiberhome/tools/LogDebug;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_c7
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_c7} :catch_c8
    .catchall {:try_start_48 .. :try_end_c7} :catchall_2a7

    goto :goto_48

    .line 364
    :catch_c8
    move-exception v11

    .line 365
    .local v11, "e":Ljava/io/IOException;
    :try_start_c9
    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V
    :try_end_cc
    .catchall {:try_start_c9 .. :try_end_cc} :catchall_2a7

    .line 368
    :try_start_cc
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_cc .. :try_end_cf} :catch_35a

    .line 373
    .end local v11  # "e":Ljava/io/IOException;
    :goto_cf
    return-void

    .line 232
    :cond_d0
    :try_start_d0
    const-string v37, "display.left"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_f9

    .line 233
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v16

    .line 234
    .local v16, "left":I
    move-object/from16 v0, v26

    iget v0, v0, Landroid/graphics/Rect;->left:I

    move/from16 v37, v0

    sub-int v37, v16, v37

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    move/from16 v0, v37

    move/from16 v1, v38

    move/from16 v2, v39

    move/from16 v3, v40

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/provider/fhagent/DisplayManagerImpl;->setOutRange(IIII)I

    .line 236
    .end local v16  # "left":I
    :cond_f9
    const-string v37, "display.right"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_122

    .line 237
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v30

    .line 238
    .local v30, "right":I
    const/16 v37, 0x0

    const/16 v38, 0x0

    move-object/from16 v0, v26

    iget v0, v0, Landroid/graphics/Rect;->right:I

    move/from16 v39, v0

    sub-int v39, v30, v39

    const/16 v40, 0x0

    move/from16 v0, v37

    move/from16 v1, v38

    move/from16 v2, v39

    move/from16 v3, v40

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/provider/fhagent/DisplayManagerImpl;->setOutRange(IIII)I

    .line 241
    .end local v30  # "right":I
    :cond_122
    const-string v37, "display.buttom"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_14b

    .line 242
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 243
    .local v4, "bottom":I
    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v0, v26

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    move/from16 v40, v0

    sub-int v40, v4, v40

    move/from16 v0, v37

    move/from16 v1, v38

    move/from16 v2, v39

    move/from16 v3, v40

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/provider/fhagent/DisplayManagerImpl;->setOutRange(IIII)I

    .line 246
    .end local v4  # "bottom":I
    :cond_14b
    const-string v37, "display.top"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_174

    .line 247
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v35

    .line 248
    .local v35, "top":I
    const/16 v37, 0x0

    move-object/from16 v0, v26

    iget v0, v0, Landroid/graphics/Rect;->top:I

    move/from16 v38, v0

    sub-int v38, v35, v38

    const/16 v39, 0x0

    const/16 v40, 0x0

    move/from16 v0, v37

    move/from16 v1, v38

    move/from16 v2, v39

    move/from16 v3, v40

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/provider/fhagent/DisplayManagerImpl;->setOutRange(IIII)I

    .line 250
    .end local v35  # "top":I
    :cond_174
    const-string v37, "display.resolution"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_1a4

    .line 251
    const-string v37, "0"

    move-object/from16 v0, v37

    move-object/from16 v1, v23

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_2ac

    .line 252
    const-string v37, "STBRemoteServer"

    const-string v38, "SET DISPLAY_OUTPUTMODE_AUTO 0 !!!"

    const/16 v39, 0x0

    move/from16 v0, v39

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v39, v0

    invoke-static/range {v37 .. v39}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 253
    const/16 v37, 0x1

    move-object/from16 v0, v28

    move/from16 v1, v37

    invoke-virtual {v10, v0, v1}, Landroid/provider/fhagent/DisplayManagerImpl;->setOptimalFormatEnable(Landroid/content/ContentResolver;I)I

    .line 283
    :cond_1a4
    :goto_1a4
    const-string v37, "display.colorindex"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_1cf

    .line 284
    invoke-virtual {v10}, Landroid/provider/fhagent/DisplayManagerImpl;->getSupportColorSpaceList()Ljava/lang/String;

    move-result-object v6

    .line 286
    .local v6, "colorList":Ljava/lang/String;
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 287
    .local v14, "index":I
    const/16 v37, -0x1

    move/from16 v0, v37

    if-eq v14, v0, :cond_1cf

    if-eqz v6, :cond_1cf

    .line 288
    const-string v37, ","

    move-object/from16 v0, v37

    invoke-virtual {v6, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 289
    .local v7, "colors":[Ljava/lang/String;
    aget-object v37, v7, v14

    move-object/from16 v0, v37

    invoke-virtual {v10, v0}, Landroid/provider/fhagent/DisplayManagerImpl;->setColorspaceMode(Ljava/lang/String;)V

    .line 293
    .end local v6  # "colorList":Ljava/lang/String;
    .end local v7  # "colors":[Ljava/lang/String;
    .end local v14  # "index":I
    :cond_1cf
    const-string v37, "display.proportion"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_1e4

    .line 294
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v37

    move/from16 v0, v37

    invoke-virtual {v10, v0}, Landroid/provider/fhagent/DisplayManagerImpl;->setAspectRatio(I)I

    .line 297
    :cond_1e4
    const-string v37, "display.fontsize"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_216

    .line 298
    new-instance v18, Landroid/content/res/Configuration;

    invoke-direct/range {v18 .. v18}, Landroid/content/res/Configuration;-><init>()V
    :try_end_1f5
    .catch Ljava/io/IOException; {:try_start_d0 .. :try_end_1f5} :catch_c8
    .catchall {:try_start_d0 .. :try_end_1f5} :catchall_2a7

    .line 300
    .local v18, "mConfig":Landroid/content/res/Configuration;
    :try_start_1f5
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v37

    invoke-interface/range {v37 .. v37}, Landroid/app/IActivityManager;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v37

    move-object/from16 v0, v18

    move-object/from16 v1, v37

    invoke-virtual {v0, v1}, Landroid/content/res/Configuration;->updateFrom(Landroid/content/res/Configuration;)I

    .line 302
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    .line 303
    .local v13, "font":I
    packed-switch v13, :pswitch_data_35c

    .line 316
    :goto_20b
    invoke-static {}, Landroid/app/ActivityManagerNative;->getDefault()Landroid/app/IActivityManager;

    move-result-object v37

    move-object/from16 v0, v37

    move-object/from16 v1, v18

    invoke-interface {v0, v1}, Landroid/app/IActivityManager;->updatePersistentConfiguration(Landroid/content/res/Configuration;)V
    :try_end_216
    .catch Ljava/lang/Exception; {:try_start_1f5 .. :try_end_216} :catch_319
    .catch Ljava/io/IOException; {:try_start_1f5 .. :try_end_216} :catch_c8
    .catchall {:try_start_1f5 .. :try_end_216} :catchall_2a7

    .line 323
    .end local v13  # "font":I
    .end local v18  # "mConfig":Landroid/content/res/Configuration;
    :cond_216
    :goto_216
    :try_start_216
    const-string v37, "display.sleeptime"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_263

    .line 324
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v32

    .line 325
    .local v32, "sleepTime":I
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v37

    const v38, 0x7f040004

    invoke-virtual/range {v37 .. v38}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    :try_end_230
    .catch Ljava/io/IOException; {:try_start_216 .. :try_end_230} :catch_c8
    .catchall {:try_start_216 .. :try_end_230} :catchall_2a7

    move-result-object v34

    .line 329
    .local v34, "timeValueArr":[Ljava/lang/String;
    :try_start_231
    const-string v37, "com.fiberhome.settings"

    const/16 v38, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v37

    move/from16 v2, v38

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v8

    .line 332
    .local v8, "ct":Landroid/content/Context;
    const-string v37, "wallpapers_time"

    const/16 v38, 0x4

    move-object/from16 v0, v37

    move/from16 v1, v38

    invoke-virtual {v8, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v33

    .line 334
    .local v33, "sp":Landroid/content/SharedPreferences;
    invoke-interface/range {v33 .. v33}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v19

    .line 335
    .local v19, "mEditor":Landroid/content/SharedPreferences$Editor;
    const-string v37, "wallpapers_time"

    aget-object v38, v34, v32

    invoke-static/range {v38 .. v38}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v38

    move-object/from16 v0, v19

    move-object/from16 v1, v37

    move/from16 v2, v38

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 337
    invoke-interface/range {v19 .. v19}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_263
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_231 .. :try_end_263} :catch_334
    .catch Ljava/io/IOException; {:try_start_231 .. :try_end_263} :catch_c8
    .catchall {:try_start_231 .. :try_end_263} :catchall_2a7

    .line 342
    .end local v8  # "ct":Landroid/content/Context;
    .end local v19  # "mEditor":Landroid/content/SharedPreferences$Editor;
    .end local v32  # "sleepTime":I
    .end local v33  # "sp":Landroid/content/SharedPreferences;
    .end local v34  # "timeValueArr":[Ljava/lang/String;
    :cond_263
    :goto_263
    :try_start_263
    const-string v37, "display.sleeppic"

    move-object/from16 v0, v37

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v37

    if-eqz v37, :cond_48

    .line 343
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_272
    .catch Ljava/io/IOException; {:try_start_263 .. :try_end_272} :catch_c8
    .catchall {:try_start_263 .. :try_end_272} :catchall_2a7

    move-result v31

    .line 345
    .local v31, "sleepPic":I
    :try_start_273
    const-string v37, "com.fiberhome.settings"

    const/16 v38, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v37

    move/from16 v2, v38

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v8

    .line 348
    .restart local v8  # "ct":Landroid/content/Context;
    const-string v37, "pingbao"

    const/16 v38, 0x4

    move-object/from16 v0, v37

    move/from16 v1, v38

    invoke-virtual {v8, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v33

    .line 350
    .restart local v33  # "sp":Landroid/content/SharedPreferences;
    invoke-interface/range {v33 .. v33}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v19

    .line 351
    .restart local v19  # "mEditor":Landroid/content/SharedPreferences$Editor;
    const-string v37, "item"

    move-object/from16 v0, v19

    move-object/from16 v1, v37

    move/from16 v2, v31

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 352
    invoke-interface/range {v19 .. v19}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_29f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_273 .. :try_end_29f} :catch_2a1
    .catch Ljava/io/IOException; {:try_start_273 .. :try_end_29f} :catch_c8
    .catchall {:try_start_273 .. :try_end_29f} :catchall_2a7

    goto/16 :goto_48

    .line 353
    .end local v8  # "ct":Landroid/content/Context;
    .end local v19  # "mEditor":Landroid/content/SharedPreferences$Editor;
    .end local v33  # "sp":Landroid/content/SharedPreferences;
    :catch_2a1
    move-exception v11

    .line 354
    .local v11, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :try_start_2a2
    invoke-virtual {v11}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V
    :try_end_2a5
    .catch Ljava/io/IOException; {:try_start_2a2 .. :try_end_2a5} :catch_c8
    .catchall {:try_start_2a2 .. :try_end_2a5} :catchall_2a7

    goto/16 :goto_48

    .line 367
    .end local v11  # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v31  # "sleepPic":I
    :catchall_2a7
    move-exception v37

    .line 368
    :try_start_2a8
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_2ab
    .catch Ljava/io/IOException; {:try_start_2a8 .. :try_end_2ab} :catch_354

    .line 367
    :goto_2ab
    throw v37

    .line 257
    :cond_2ac
    const/4 v9, -0x1

    .line 258
    .local v9, "deviceType":I
    const/16 v37, 0x1

    move/from16 v0, v37

    if-gt v9, v0, :cond_2f4

    .line 259
    :try_start_2b3
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v37

    const v38, 0x7f040003

    invoke-virtual/range {v37 .. v38}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v27

    .line 265
    .local v27, "resolutionValues":[Ljava/lang/String;
    :goto_2be
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v37

    aget-object v37, v27, v37

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .line 266
    .local v12, "fmt":I
    invoke-virtual {v10, v12}, Landroid/provider/fhagent/DisplayManagerImpl;->isSupportFmt(I)Z

    move-result v37

    if-eqz v37, :cond_300

    .line 267
    const-string v37, "STBRemoteServer"

    const-string v38, "SET DISPLAY_OUTPUTMODE_AUTO 1 !!!"

    const/16 v39, 0x0

    move/from16 v0, v39

    new-array v0, v0, [Ljava/lang/Object;

    move-object/from16 v39, v0

    invoke-static/range {v37 .. v39}, Lcom/fiberhome/tools/LogDebug;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 268
    const/16 v37, 0x0

    move-object/from16 v0, v28

    move/from16 v1, v37

    invoke-virtual {v10, v0, v1}, Landroid/provider/fhagent/DisplayManagerImpl;->setOptimalFormatEnable(Landroid/content/ContentResolver;I)I

    .line 269
    invoke-virtual {v10, v12}, Landroid/provider/fhagent/DisplayManagerImpl;->setFmt(I)I

    .line 270
    const-string v37, "display_px"

    move-object/from16 v0, v28

    move-object/from16 v1, v37

    invoke-static {v0, v1, v12}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto/16 :goto_1a4

    .line 262
    .end local v12  # "fmt":I
    .end local v27  # "resolutionValues":[Ljava/lang/String;
    :cond_2f4
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v37

    const v38, 0x7f040002

    invoke-virtual/range {v37 .. v38}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v27

    .restart local v27  # "resolutionValues":[Ljava/lang/String;
    goto :goto_2be

    .line 272
    .restart local v12  # "fmt":I
    :cond_300
    new-instance v37, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;

    move-object/from16 v0, v37

    move-object/from16 v1, p0

    invoke-direct {v0, v1}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;-><init>(Landroid/content/Context;)V

    invoke-virtual/range {v37 .. v37}, Lcom/fiberhome/fhremotedebugserver/tools/DisplayTools$1;->start()V
    :try_end_30c
    .catch Ljava/io/IOException; {:try_start_2b3 .. :try_end_30c} :catch_c8
    .catchall {:try_start_2b3 .. :try_end_30c} :catchall_2a7

    goto/16 :goto_1a4

    .line 305
    .end local v9  # "deviceType":I
    .end local v12  # "fmt":I
    .end local v27  # "resolutionValues":[Ljava/lang/String;
    .restart local v13  # "font":I
    .restart local v18  # "mConfig":Landroid/content/res/Configuration;
    :pswitch_30e  #0x0
    const v37, 0x3f59999a  # 0.85f

    :try_start_311
    move/from16 v0, v37

    move-object/from16 v1, v18

    iput v0, v1, Landroid/content/res/Configuration;->fontScale:F
    :try_end_317
    .catch Ljava/lang/Exception; {:try_start_311 .. :try_end_317} :catch_319
    .catch Ljava/io/IOException; {:try_start_311 .. :try_end_317} :catch_c8
    .catchall {:try_start_311 .. :try_end_317} :catchall_2a7

    goto/16 :goto_20b

    .line 318
    .end local v13  # "font":I
    :catch_319
    move-exception v11

    .line 319
    .local v11, "e":Ljava/lang/Exception;
    :try_start_31a
    invoke-virtual {v11}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_31d
    .catch Ljava/io/IOException; {:try_start_31a .. :try_end_31d} :catch_c8
    .catchall {:try_start_31a .. :try_end_31d} :catchall_2a7

    goto/16 :goto_216

    .line 308
    .end local v11  # "e":Ljava/lang/Exception;
    .restart local v13  # "font":I
    :pswitch_31f  #0x1
    const/high16 v37, 0x3f800000  # 1.0f

    :try_start_321
    move/from16 v0, v37

    move-object/from16 v1, v18

    iput v0, v1, Landroid/content/res/Configuration;->fontScale:F

    goto/16 :goto_20b

    .line 311
    :pswitch_329  #0x2
    const v37, 0x3f933333  # 1.15f

    move/from16 v0, v37

    move-object/from16 v1, v18

    iput v0, v1, Landroid/content/res/Configuration;->fontScale:F
    :try_end_332
    .catch Ljava/lang/Exception; {:try_start_321 .. :try_end_332} :catch_319
    .catch Ljava/io/IOException; {:try_start_321 .. :try_end_332} :catch_c8
    .catchall {:try_start_321 .. :try_end_332} :catchall_2a7

    goto/16 :goto_20b

    .line 338
    .end local v13  # "font":I
    .end local v18  # "mConfig":Landroid/content/res/Configuration;
    .restart local v32  # "sleepTime":I
    .restart local v34  # "timeValueArr":[Ljava/lang/String;
    :catch_334
    move-exception v11

    .line 339
    .local v11, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :try_start_335
    invoke-virtual {v11}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    goto/16 :goto_263

    .line 360
    .end local v11  # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    .end local v32  # "sleepTime":I
    .end local v34  # "timeValueArr":[Ljava/lang/String;
    :cond_33a
    const/16 v5, 0x113

    .line 361
    const-string v20, ""

    .line 362
    .local v20, "msgBuf":Ljava/lang/String;
    const/16 v21, 0x0

    .line 363
    move-object/from16 v0, p1

    move-object/from16 v1, v20

    move/from16 v2, v21

    invoke-static {v0, v5, v1, v2}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z
    :try_end_349
    .catch Ljava/io/IOException; {:try_start_335 .. :try_end_349} :catch_c8
    .catchall {:try_start_335 .. :try_end_349} :catchall_2a7

    .line 368
    :try_start_349
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_34c
    .catch Ljava/io/IOException; {:try_start_349 .. :try_end_34c} :catch_34e

    goto/16 :goto_cf

    .line 369
    :catch_34e
    move-exception v11

    .line 370
    .end local v20  # "msgBuf":Ljava/lang/String;
    .local v11, "e":Ljava/io/IOException;
    :goto_34f
    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_cf

    .line 369
    .end local v11  # "e":Ljava/io/IOException;
    :catch_354
    move-exception v11

    .line 370
    .restart local v11  # "e":Ljava/io/IOException;
    invoke-virtual {v11}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2ab

    .line 369
    :catch_35a
    move-exception v11

    goto :goto_34f

    .line 303
    :pswitch_data_35c
    .packed-switch 0x0
        :pswitch_30e  #00000000
        :pswitch_31f  #00000001
        :pswitch_329  #00000002
    .end packed-switch
.end method

.method public static setFmt(Landroid/content/Context;Ljava/net/Socket;Ljava/lang/String;)V
    .registers 11
    .param p0, "context"  # Landroid/content/Context;
    .param p1, "clientSocket"  # Ljava/net/Socket;
    .param p2, "mMsgBuf"  # Ljava/lang/String;

    .prologue
    .line 382
    const-string v3, ""

    .line 383
    .local v3, "msgBuf":Ljava/lang/String;
    const/4 v4, 0x0

    .line 384
    .local v4, "msgLen":I
    const/4 v5, 0x0

    .line 385
    .local v5, "strB":Ljava/lang/StringBuffer;
    new-instance v5, Ljava/lang/StringBuffer;

    .end local v5  # "strB":Ljava/lang/StringBuffer;
    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    .line 386
    .restart local v5  # "strB":Ljava/lang/StringBuffer;
    const-string v6, "\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 387
    const/16 v0, 0x132

    .line 389
    .local v0, "cmdId":I
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 390
    .local v2, "fmt":I
    new-instance v1, Landroid/provider/fhagent/DisplayManagerImpl;

    invoke-direct {v1, p0}, Landroid/provider/fhagent/DisplayManagerImpl;-><init>(Landroid/content/Context;)V

    .line 391
    .local v1, "displayManagerImp":Landroid/provider/fhagent/DisplayManagerImpl;
    invoke-virtual {v1, v2}, Landroid/provider/fhagent/DisplayManagerImpl;->isSupportFmt(I)Z

    move-result v6

    if-eqz v6, :cond_3f

    .line 392
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v7}, Landroid/provider/fhagent/DisplayManagerImpl;->setOptimalFormatEnable(Landroid/content/ContentResolver;I)I

    .line 393
    invoke-virtual {v1, v2}, Landroid/provider/fhagent/DisplayManagerImpl;->setFmt(I)I

    .line 394
    const-string v6, "success\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 399
    :goto_33
    invoke-virtual {v5}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    .line 400
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    .line 401
    invoke-static {p1, v0, v3, v4}, Lcom/fiberhome/fhremotedebugserver/tools/SocketMessage;->send(Ljava/net/Socket;ILjava/lang/String;I)Z

    .line 403
    return-void

    .line 396
    :cond_3f
    const-string v6, "not support\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_33
.end method
