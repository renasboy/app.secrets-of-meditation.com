.class public final Lcom/secrets_of_meditation/app/Practice$tick$1;
.super Ljava/lang/Object;
.source "Practice.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/secrets_of_meditation/app/Practice;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016"
    }
    d2 = {
        "com/secrets_of_meditation/app/Practice$tick$1",
        "Ljava/lang/Runnable;",
        "run",
        ""
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/secrets_of_meditation/app/Practice;


# direct methods
.method public static synthetic $r8$lambda$aR477J2MTkEHOoNKDehrroJoCOc(Lcom/secrets_of_meditation/app/Practice;)V
    .locals 0

    invoke-static {p0}, Lcom/secrets_of_meditation/app/Practice$tick$1;->run$lambda$0(Lcom/secrets_of_meditation/app/Practice;)V

    return-void
.end method

.method constructor <init>(Lcom/secrets_of_meditation/app/Practice;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/secrets_of_meditation/app/Practice;

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final run$lambda$0(Lcom/secrets_of_meditation/app/Practice;)V
    .locals 0
    .param p0, "this$0"    # Lcom/secrets_of_meditation/app/Practice;

    .line 163
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Practice;->finishPlayback()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    .line 143
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Practice;->getDone()Z

    move-result v1

    if-nez v1, :cond_e

    iget-object v1, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Clock;->getPaused()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_8

    .line 144
    :cond_0
    iget-object v1, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v1

    invoke-static {}, Lcom/secrets_of_meditation/app/PracticeKt;->now()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/secrets_of_meditation/app/Clock;->elapsed(J)J

    move-result-wide v1

    .line 145
    .local v1, "t":J
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v3, v1, v2}, Lcom/secrets_of_meditation/app/Practice;->access$updateAmbient(Lcom/secrets_of_meditation/app/Practice;J)V

    .line 146
    :cond_1
    :goto_0
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/Practice;->access$getNext$p(Lcom/secrets_of_meditation/app/Practice;)I

    move-result v3

    iget-object v4, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v4}, Lcom/secrets_of_meditation/app/Practice;->access$getCues$p(Lcom/secrets_of_meditation/app/Practice;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/Practice;->access$getCues$p(Lcom/secrets_of_meditation/app/Practice;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v4}, Lcom/secrets_of_meditation/app/Practice;->access$getNext$p(Lcom/secrets_of_meditation/app/Practice;)I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/secrets_of_meditation/app/Cue;

    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v3

    cmp-long v3, v3, v1

    if-gtz v3, :cond_3

    .line 147
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/Practice;->access$getCues$p(Lcom/secrets_of_meditation/app/Practice;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v4}, Lcom/secrets_of_meditation/app/Practice;->access$getNext$p(Lcom/secrets_of_meditation/app/Practice;)I

    move-result v4

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    add-int/lit8 v6, v4, 0x1

    invoke-static {v5, v6}, Lcom/secrets_of_meditation/app/Practice;->access$setNext$p(Lcom/secrets_of_meditation/app/Practice;I)V

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/secrets_of_meditation/app/Cue;

    .line 148
    .local v3, "cue":Lcom/secrets_of_meditation/app/Cue;
    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v4

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v6

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Clock;->getTotal()J

    move-result-wide v6

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v4

    sub-long v4, v1, v4

    const-wide/16 v6, 0x5dc

    cmp-long v4, v4, v6

    if-gez v4, :cond_1

    :cond_2
    iget-object v4, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v4, v3}, Lcom/secrets_of_meditation/app/Practice;->access$play(Lcom/secrets_of_meditation/app/Practice;Lcom/secrets_of_meditation/app/Cue;)V

    .end local v3    # "cue":Lcom/secrets_of_meditation/app/Cue;
    goto :goto_0

    .line 150
    :cond_3
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Clock;->getTotal()J

    move-result-wide v3

    cmp-long v3, v1, v3

    if-ltz v3, :cond_b

    .line 151
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/secrets_of_meditation/app/Practice;->setDone(Z)V

    .line 152
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v3, Landroid/content/Context;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v5, Landroid/content/Context;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "total"

    const-wide/16 v7, 0x0

    invoke-interface {v5, v6, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v5}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v5

    invoke-static {}, Lcom/secrets_of_meditation/app/PracticeKt;->now()J

    move-result-wide v11

    invoke-virtual {v5, v11, v12}, Lcom/secrets_of_meditation/app/Clock;->active(J)J

    move-result-wide v11

    add-long/2addr v9, v11

    invoke-interface {v3, v6, v9, v10}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 153
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v3, Landroid/content/Context;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v5, "guidance"

    const/4 v6, 0x2

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 154
    .local v3, "level":I
    iget-object v9, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v9, Landroid/content/Context;

    invoke-static {v9}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v10, "progress"

    invoke-interface {v9, v10, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v11

    iget-object v9, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v9}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v9

    invoke-static {}, Lcom/secrets_of_meditation/app/PracticeKt;->now()J

    move-result-wide v13

    invoke-virtual {v9, v13, v14}, Lcom/secrets_of_meditation/app/Clock;->active(J)J

    move-result-wide v13

    add-long/2addr v11, v13

    .line 155
    .local v11, "practice":J
    iget-object v9, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v9, Landroid/content/Context;

    invoke-static {v9}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v13, "policy"

    invoke-interface {v9, v13, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 156
    .local v9, "policy":I
    invoke-static {v3}, Lcom/secrets_of_meditation/app/OptionsKt;->threshold(I)J

    move-result-wide v13

    cmp-long v13, v11, v13

    const/4 v14, 0x0

    if-ltz v13, :cond_4

    if-eqz v9, :cond_4

    move v13, v4

    goto :goto_1

    :cond_4
    move v13, v14

    .line 157
    .local v13, "due":Z
    :goto_1
    iget-object v15, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v15, Landroid/content/Context;

    invoke-static {v15}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v15

    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v15

    if-eqz v13, :cond_5

    goto :goto_2

    :cond_5
    move-wide v7, v11

    :goto_2
    invoke-interface {v15, v10, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    .line 158
    .local v7, "edit":Landroid/content/SharedPreferences$Editor;
    if-eqz v13, :cond_6

    if-ne v9, v6, :cond_6

    add-int/lit8 v8, v3, -0x1

    invoke-interface {v7, v5, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 159
    :cond_6
    if-eqz v13, :cond_7

    if-ne v9, v4, :cond_7

    const-string v5, "ask"

    invoke-interface {v7, v5, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 160
    :cond_7
    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 161
    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v5}, Lcom/secrets_of_meditation/app/Practice;->getGuided()Z

    move-result v5

    if-eqz v5, :cond_8

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v5, Landroid/content/Context;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/PracticeKt;->recipe(Landroid/content/Context;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v5

    invoke-virtual {v5}, Lcom/secrets_of_meditation/app/Recipe;->getDirection()I

    move-result v5

    const/4 v8, 0x3

    if-ne v5, v8, :cond_8

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v5, Landroid/content/Context;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/PracticeKt;->recipe(Landroid/content/Context;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v5

    invoke-virtual {v5, v6}, Lcom/secrets_of_meditation/app/Recipe;->enabled(I)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 162
    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v5, Landroid/content/Context;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v8, "reverse"

    invoke-interface {v6, v8, v14}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    xor-int/2addr v6, v4

    invoke-interface {v5, v8, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 163
    :cond_8
    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/Practice;->access$getHandler$p(Lcom/secrets_of_meditation/app/Practice;)Landroid/os/Handler;

    move-result-object v5

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    new-instance v8, Lcom/secrets_of_meditation/app/Practice$tick$1$$ExternalSyntheticLambda0;

    invoke-direct {v8, v6}, Lcom/secrets_of_meditation/app/Practice$tick$1$$ExternalSyntheticLambda0;-><init>(Lcom/secrets_of_meditation/app/Practice;)V

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/Practice;->access$getCues$p(Lcom/secrets_of_meditation/app/Practice;)Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/secrets_of_meditation/app/Cue;

    if-eqz v6, :cond_9

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v16

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v6

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Clock;->getTotal()J

    move-result-wide v18

    cmp-long v6, v16, v18

    if-nez v6, :cond_9

    goto :goto_3

    :cond_9
    move v4, v14

    :goto_3
    if-eqz v4, :cond_a

    const-wide/16 v14, 0x30d4

    goto :goto_4

    :cond_a
    const-wide/16 v14, 0x0

    :goto_4
    invoke-virtual {v5, v8, v14, v15}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .end local v3    # "level":I
    .end local v7    # "edit":Landroid/content/SharedPreferences$Editor;
    .end local v9    # "policy":I
    .end local v11    # "practice":J
    .end local v13    # "due":Z
    goto :goto_7

    .line 164
    :cond_b
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/Practice;->access$getHandler$p(Lcom/secrets_of_meditation/app/Practice;)Landroid/os/Handler;

    move-result-object v3

    move-object v4, v0

    check-cast v4, Ljava/lang/Runnable;

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/Practice;->access$getAmbient$p(Lcom/secrets_of_meditation/app/Practice;)Landroid/media/MediaPlayer;

    move-result-object v5

    if-eqz v5, :cond_c

    iget-object v5, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/Practice;->access$getLastGain$p(Lcom/secrets_of_meditation/app/Practice;)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_c

    const-wide/16 v5, 0x96

    goto :goto_5

    :cond_c
    const-wide/16 v5, 0x3e8

    :goto_5
    iget-object v7, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v7}, Lcom/secrets_of_meditation/app/Practice;->access$getCues$p(Lcom/secrets_of_meditation/app/Practice;)Ljava/util/List;

    move-result-object v7

    iget-object v8, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v8}, Lcom/secrets_of_meditation/app/Practice;->access$getNext$p(Lcom/secrets_of_meditation/app/Practice;)I

    move-result v8

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/secrets_of_meditation/app/Cue;

    if-eqz v7, :cond_d

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v7

    goto :goto_6

    :cond_d
    iget-object v7, v0, Lcom/secrets_of_meditation/app/Practice$tick$1;->this$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Practice;->getClock()Lcom/secrets_of_meditation/app/Clock;

    move-result-object v7

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Clock;->getTotal()J

    move-result-wide v7

    :goto_6
    sub-long/2addr v7, v1

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 165
    :goto_7
    return-void

    .line 143
    .end local v1    # "t":J
    :cond_e
    :goto_8
    return-void
.end method
