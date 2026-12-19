.class public final Lcom/secrets_of_meditation/app/Main$Bridge;
.super Ljava/lang/Object;
.source "Main.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/secrets_of_meditation/app/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "Bridge"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMain.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Main.kt\ncom/secrets_of_meditation/app/Main$Bridge\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,206:1\n216#2,2:207\n1557#3:209\n1628#3,3:210\n1557#3:213\n1628#3,3:214\n1557#3:217\n1628#3,3:218\n774#3:222\n865#3,2:223\n1863#3,2:225\n1#4:221\n*S KotlinDebug\n*F\n+ 1 Main.kt\ncom/secrets_of_meditation/app/Main$Bridge\n*L\n129#1:207,2\n131#1:209\n131#1:210,3\n132#1:213\n132#1:214,3\n135#1:217\n135#1:218,3\n165#1:222\n165#1:223,2\n165#1:225,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0007J\u0018\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u0005H\u0007J\u0018\u0010\r\u001a\u00020\u00052\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0005H\u0007J\u0018\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00052\u0006\u0010\u0010\u001a\u00020\u0011H\u0007J\u0008\u0010\u0012\u001a\u00020\u0011H\u0007J\u0018\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005H\u0007"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Main$Bridge;",
        "",
        "<init>",
        "(Lcom/secrets_of_meditation/app/Main;)V",
        "read",
        "",
        "parts",
        "m",
        "",
        "s",
        "save",
        "",
        "raw",
        "preset",
        "action",
        "alarm",
        "remove",
        "",
        "allowed",
        "cmd",
        "value"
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
.field final synthetic this$0:Lcom/secrets_of_meditation/app/Main;


# direct methods
.method public static synthetic $r8$lambda$2ZOExkF4d-hFI7kwUKGIqb9PtgQ(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/secrets_of_meditation/app/Main$Bridge;->action$lambda$10(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$CRr7JyM2sofWrMUp1sm5mV1yl8Y(Lcom/secrets_of_meditation/app/Main;)V
    .locals 0

    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main$Bridge;->alarm$lambda$9(Lcom/secrets_of_meditation/app/Main;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z5MnxyoAsDvPrPVLCo77S45a-uM(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/secrets_of_meditation/app/Main$Bridge;->save$lambda$4(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V

    return-void
.end method

.method public constructor <init>(Lcom/secrets_of_meditation/app/Main;)V
    .locals 0
    .param p1, "this$0"    # Lcom/secrets_of_meditation/app/Main;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final action$lambda$10(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p0, "this$0"    # Lcom/secrets_of_meditation/app/Main;
    .param p1, "$cmd"    # Ljava/lang/String;
    .param p2, "$value"    # Ljava/lang/String;

    .line 184
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Main;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 185
    :cond_0
    sget-object v0, Lcom/secrets_of_meditation/app/Practice;->Companion:Lcom/secrets_of_meditation/app/Practice$Companion;

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice$Companion;->getLive()Lcom/secrets_of_meditation/app/Practice;

    move-result-object v0

    .line 186
    .local v0, "p":Lcom/secrets_of_meditation/app/Practice;
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    :goto_0
    goto/16 :goto_1

    :sswitch_0
    const-string v1, "notifications"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 188
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Main;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/secrets_of_meditation/app/Main;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 186
    :sswitch_1
    const-string v1, "start"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 192
    :cond_2
    if-nez v0, :cond_c

    .line 193
    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$stopSample(Lcom/secrets_of_meditation/app/Main;)V

    invoke-static {p0, v3}, Lcom/secrets_of_meditation/app/Main;->access$setCurrent$p(Lcom/secrets_of_meditation/app/Main;Lcom/secrets_of_meditation/app/Practice;)V

    invoke-static {p0, v2}, Lcom/secrets_of_meditation/app/Main;->access$setLast$p(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;)V

    .line 194
    new-instance v1, Landroid/content/Intent;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const-class v3, Lcom/secrets_of_meditation/app/Practice;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const/16 v3, 0x1e

    const-string v5, "minutes"

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "guided"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "opening"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/secrets_of_meditation/app/Main;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto/16 :goto_1

    .line 186
    :sswitch_2
    const-string v1, "pause"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto/16 :goto_0

    .line 196
    :cond_3
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice;->pause()V

    goto/16 :goto_1

    .line 186
    :sswitch_3
    const-string v1, "seek"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_0

    .line 198
    :cond_4
    if-eqz v0, :cond_c

    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/secrets_of_meditation/app/Practice;->seek(J)V

    goto/16 :goto_1

    .line 186
    :sswitch_4
    const-string v1, "exit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto/16 :goto_0

    .line 187
    :cond_5
    invoke-virtual {p0, v4}, Lcom/secrets_of_meditation/app/Main;->moveTaskToBack(Z)Z

    goto :goto_1

    .line 186
    :sswitch_5
    const-string v1, "end"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_0

    .line 199
    :cond_6
    invoke-static {p0, v0}, Lcom/secrets_of_meditation/app/Main;->access$setDismissed$p(Lcom/secrets_of_meditation/app/Main;Lcom/secrets_of_meditation/app/Practice;)V

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice;->finishPlayback()V

    :cond_7
    invoke-static {p0, v3}, Lcom/secrets_of_meditation/app/Main;->access$setCurrent$p(Lcom/secrets_of_meditation/app/Main;Lcom/secrets_of_meditation/app/Practice;)V

    invoke-static {p0, v2}, Lcom/secrets_of_meditation/app/Main;->access$setLast$p(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;)V

    return-void

    .line 186
    :sswitch_6
    const-string v1, "sample"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto/16 :goto_0

    .line 189
    :cond_8
    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p0, p2, v1, v2, v3}, Lcom/secrets_of_meditation/app/Main;->preview$default(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;ZILjava/lang/Object;)V

    goto :goto_1

    .line 186
    :sswitch_7
    const-string v1, "resume"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_0

    .line 197
    :cond_9
    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$stopSample(Lcom/secrets_of_meditation/app/Main;)V

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice;->resume()V

    goto :goto_1

    .line 186
    :sswitch_8
    const-string v1, "releaseSample"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto/16 :goto_0

    .line 191
    :cond_a
    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$getTemporary$p(Lcom/secrets_of_meditation/app/Main;)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$stopSample(Lcom/secrets_of_meditation/app/Main;)V

    goto :goto_1

    .line 186
    :sswitch_9
    const-string v1, "dragSample"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_0

    .line 190
    :cond_b
    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$getSample$p(Lcom/secrets_of_meditation/app/Main;)Landroid/media/MediaPlayer;

    move-result-object v1

    if-nez v1, :cond_c

    invoke-static {p0, p2, v4}, Lcom/secrets_of_meditation/app/Main;->access$preview(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;Z)V

    .line 201
    :cond_c
    :goto_1
    invoke-static {p0}, Lcom/secrets_of_meditation/app/Main;->access$sync(Lcom/secrets_of_meditation/app/Main;)V

    .line 202
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x54b62802 -> :sswitch_9
        -0x4504d76f -> :sswitch_8
        -0x37b237d3 -> :sswitch_7
        -0x36388a56 -> :sswitch_6
        0x188db -> :sswitch_5
        0x2fb91e -> :sswitch_4
        0x35ce78 -> :sswitch_3
        0x65825f6 -> :sswitch_2
        0x68ac462 -> :sswitch_1
        0x4bd694e8 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final alarm$lambda$9(Lcom/secrets_of_meditation/app/Main;)V
    .locals 2
    .param p0, "this$0"    # Lcom/secrets_of_meditation/app/Main;

    .line 178
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/secrets_of_meditation/app/Main;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private static final save$lambda$4(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V
    .locals 2
    .param p0, "$j"    # Lorg/json/JSONObject;
    .param p1, "this$0"    # Lcom/secrets_of_meditation/app/Main;

    .line 146
    const-string v0, "theme"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/secrets_of_meditation/app/Main;->access$style(Lcom/secrets_of_meditation/app/Main;)V

    .line 147
    :cond_0
    const-string v0, "bg"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "bgParts"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sget-object v0, Lcom/secrets_of_meditation/app/Practice;->Companion:Lcom/secrets_of_meditation/app/Practice$Companion;

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice$Companion;->getLive()Lcom/secrets_of_meditation/app/Practice;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice;->configureBackground()V

    .line 148
    :cond_2
    const-string v0, "volBackground"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "volVoice"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "volChime"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "volAUM"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 149
    :cond_3
    sget-object v0, Lcom/secrets_of_meditation/app/Practice;->Companion:Lcom/secrets_of_meditation/app/Practice$Companion;

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice$Companion;->getLive()Lcom/secrets_of_meditation/app/Practice;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/secrets_of_meditation/app/Practice;->refreshVolume()V

    .line 150
    :cond_4
    invoke-static {p1}, Lcom/secrets_of_meditation/app/Main;->access$previewGain(Lcom/secrets_of_meditation/app/Main;)F

    move-result v0

    .line 151
    .local v0, "v":F
    invoke-static {p1}, Lcom/secrets_of_meditation/app/Main;->access$getSample$p(Lcom/secrets_of_meditation/app/Main;)Landroid/media/MediaPlayer;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0, v0}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 153
    .end local v0    # "v":F
    :cond_5
    return-void
.end method


# virtual methods
.method public final action(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "cmd"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "cmd"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    iget-object v1, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    new-instance v2, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1, p2}, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda1;-><init>(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/secrets_of_meditation/app/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 203
    return-void
.end method

.method public final alarm(Ljava/lang/String;Z)V
    .locals 10
    .param p1, "raw"    # Ljava/lang/String;
    .param p2, "remove"    # Z
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 175
    .local v0, "j":Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Lcom/secrets_of_meditation/app/StorageKt;->reminders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/secrets_of_meditation/app/Reminder;

    .line 221
    .local v2, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v3, 0x0

    .line 175
    .local v3, "$i$a$-maxOfOrNull-Main$Bridge$alarm$r$1":I
    invoke-virtual {v2}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v2

    .end local v2    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v3    # "$i$a$-maxOfOrNull-Main$Bridge$alarm$r$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    check-cast v2, Ljava/lang/Comparable;

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/secrets_of_meditation/app/Reminder;

    .line 221
    .local v3, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v4, 0x0

    .line 175
    .local v4, "$i$a$-maxOfOrNull-Main$Bridge$alarm$r$1":I
    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v3

    .end local v3    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v4    # "$i$a$-maxOfOrNull-Main$Bridge$alarm$r$1":I
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v2, v3}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v4

    if-gez v4, :cond_1

    move-object v2, v3

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_1
    check-cast v1, Ljava/lang/Integer;

    const/16 v2, 0x64

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v1, "days"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v1, "minute"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v1, "lead"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v1, "preset"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v1, "getString(...)"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "enabled"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v9

    new-instance v1, Lcom/secrets_of_meditation/app/Reminder;

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lcom/secrets_of_meditation/app/Reminder;-><init>(IIIILjava/lang/String;Z)V

    .line 176
    .local v1, "r":Lcom/secrets_of_meditation/app/Reminder;
    if-eqz p2, :cond_4

    iget-object v2, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v2, v1}, Lcom/secrets_of_meditation/app/Main;->access$removeAlarm(Lcom/secrets_of_meditation/app/Main;Lcom/secrets_of_meditation/app/Reminder;)V

    goto :goto_3

    :cond_4
    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getDays()I

    move-result v2

    if-lez v2, :cond_5

    .line 177
    iget-object v2, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/secrets_of_meditation/app/StorageKt;->store(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V

    .line 178
    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Main$Bridge;->allowed()Z

    move-result v2

    if-nez v2, :cond_5

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v2, v3, :cond_5

    iget-object v2, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    iget-object v3, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    new-instance v4, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda0;-><init>(Lcom/secrets_of_meditation/app/Main;)V

    invoke-virtual {v2, v4}, Lcom/secrets_of_meditation/app/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 180
    :cond_5
    :goto_3
    return-void
.end method

.method public final allowed()Z
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Lcom/secrets_of_meditation/app/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    return v0
.end method

.method public final parts(ILjava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p1, "m"    # I
    .param p2, "s"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "s"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    sget-object v0, Lcom/secrets_of_meditation/app/Recipe;->Companion:Lcom/secrets_of_meditation/app/Recipe$Companion;

    invoke-virtual {v0, p2}, Lcom/secrets_of_meditation/app/Recipe$Companion;->read(Ljava/lang/String;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/secrets_of_meditation/app/SequenceKt;->divide(ILcom/secrets_of_meditation/app/Recipe;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 217
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 218
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 219
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/secrets_of_meditation/app/Part;

    .local v7, "it":Lcom/secrets_of_meditation/app/Part;
    const/4 v8, 0x0

    .line 135
    .local v8, "$i$a$-map-Main$Bridge$parts$1":I
    new-instance v9, Lorg/json/JSONArray;

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Part;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Part;->getMinimum()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v10, v11, v12}, [Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-direct {v9, v10}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    .line 219
    .end local v7    # "it":Lcom/secrets_of_meditation/app/Part;
    .end local v8    # "$i$a$-map-Main$Bridge$parts$1":I
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 220
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 217
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    check-cast v2, Ljava/util/Collection;

    .line 135
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final preset(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 28
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "s"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "action"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "s"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 156
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .local v3, "j":Lorg/json/JSONObject;
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 157
    .local v4, "id":Ljava/lang/String;
    iget-object v5, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v5, Landroid/content/Context;

    invoke-static {v5}, Lcom/secrets_of_meditation/app/StorageKt;->presets(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lcom/secrets_of_meditation/app/Preset;

    .line 221
    .local v8, "it":Lcom/secrets_of_meditation/app/Preset;
    const/4 v9, 0x0

    .line 157
    .local v9, "$i$a$-find-Main$Bridge$preset$p$1":I
    invoke-virtual {v8}, Lcom/secrets_of_meditation/app/Preset;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .end local v8    # "it":Lcom/secrets_of_meditation/app/Preset;
    .end local v9    # "$i$a$-find-Main$Bridge$preset$p$1":I
    if-eqz v8, :cond_0

    goto :goto_0

    :cond_1
    move-object v6, v7

    :goto_0
    move-object v5, v6

    check-cast v5, Lcom/secrets_of_meditation/app/Preset;

    .line 158
    .local v5, "p":Lcom/secrets_of_meditation/app/Preset;
    const-string v6, "use"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz v5, :cond_a

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/secrets_of_meditation/app/Preset;->use(Landroid/content/Context;)V

    goto/16 :goto_5

    .line 159
    :cond_2
    const-string v6, "save"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const-string v15, ""

    const-string v8, "getString(...)"

    const-string v9, "name"

    const/4 v10, 0x2

    const/4 v11, 0x0

    const-string v12, "custom."

    if-eqz v6, :cond_4

    .line 160
    new-instance v6, Lcom/secrets_of_meditation/app/Preset;

    if-eqz v5, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v12, v11, v10, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move-object/from16 v17, v4

    goto :goto_1

    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v7, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v17, v7

    :goto_1
    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "minutes"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    const-string v8, "guided"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v20

    sget-object v8, Lcom/secrets_of_meditation/app/Recipe;->Companion:Lcom/secrets_of_meditation/app/Recipe$Companion;

    const-string v9, "recipe"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/secrets_of_meditation/app/Recipe$Companion;->read(Ljava/lang/String;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v21

    const-string v8, "opening"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v22

    const-string v8, "interval"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    const-string v8, "bgParts"

    invoke-virtual {v3, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "optString(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v9, Landroid/content/Context;

    invoke-static {v9}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v10, "bg"

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v26

    const/16 v23, 0x1

    move-object/from16 v16, v6

    move-object/from16 v18, v7

    move-object/from16 v25, v8

    invoke-direct/range {v16 .. v26}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;I)V

    .line 161
    .local v6, "saved":Lcom/secrets_of_meditation/app/Preset;
    iget-object v7, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v7, Landroid/content/Context;

    invoke-static {v7}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Preset;->getId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Preset;->json()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v7, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v6, v7}, Lcom/secrets_of_meditation/app/Preset;->use(Landroid/content/Context;)V

    .end local v6    # "saved":Lcom/secrets_of_meditation/app/Preset;
    goto/16 :goto_5

    .line 162
    :cond_4
    if-eqz v5, :cond_a

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v12, v11, v10, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 163
    const-string v6, "rename"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v19, 0x3fd

    const/16 v20, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v8, v5

    move-object/from16 v27, v15

    move v15, v7

    invoke-static/range {v8 .. v20}, Lcom/secrets_of_meditation/app/Preset;->copy$default(Lcom/secrets_of_meditation/app/Preset;Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILjava/lang/Object;)Lcom/secrets_of_meditation/app/Preset;

    move-result-object v7

    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Preset;->json()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    :cond_5
    move-object/from16 v27, v15

    .line 164
    :goto_2
    const-string v6, "delete"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 165
    iget-object v6, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/StorageKt;->reminders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 222
    .local v7, "$i$f$filter":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 223
    .local v10, "$i$f$filterTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_6
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/secrets_of_meditation/app/Reminder;

    .local v13, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v14, 0x0

    .line 165
    .local v14, "$i$a$-filter-Main$Bridge$preset$1":I
    invoke-virtual {v13}, Lcom/secrets_of_meditation/app/Reminder;->getPreset()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    .line 223
    .end local v13    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v14    # "$i$a$-filter-Main$Bridge$preset$1":I
    if-eqz v13, :cond_6

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 224
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo":I
    check-cast v8, Ljava/util/List;

    .line 222
    nop

    .end local v6    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter":I
    check-cast v8, Ljava/lang/Iterable;

    .line 165
    iget-object v6, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    move-object v7, v8

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 225
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/secrets_of_meditation/app/Reminder;

    .local v11, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v12, 0x0

    .line 165
    .local v12, "$i$a$-forEach-Main$Bridge$preset$2":I
    invoke-static {v6, v11}, Lcom/secrets_of_meditation/app/Main;->access$removeAlarm(Lcom/secrets_of_meditation/app/Main;Lcom/secrets_of_meditation/app/Reminder;)V

    .line 225
    .end local v11    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v12    # "$i$a$-forEach-Main$Bridge$preset$2":I
    nop

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 226
    :cond_8
    nop

    .line 166
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v6, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 167
    .local v6, "e":Landroid/content/SharedPreferences$Editor;
    iget-object v7, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v7, Landroid/content/Context;

    invoke-static {v7}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "selected"

    move-object/from16 v9, v27

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 168
    :cond_9
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 171
    .end local v6    # "e":Landroid/content/SharedPreferences$Editor;
    :cond_a
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Main$Bridge;->read()Ljava/lang/String;

    move-result-object v6

    return-object v6
.end method

.method public final read()Ljava/lang/String;
    .locals 16
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 126
    move-object/from16 v0, p0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 127
    .local v1, "obj":Lorg/json/JSONObject;
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-virtual {v2}, Lcom/secrets_of_meditation/app/Main;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-virtual {v3}, Lcom/secrets_of_meditation/app/Main;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v3, "version"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    const-class v3, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v2, v3}, Lcom/secrets_of_meditation/app/Main;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v2

    const-string v3, "exploring"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 129
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    const-string v3, "getAll(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v2, "$this$forEach$iv":Ljava/util/Map;
    const/4 v3, 0x0

    .line 207
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .local v6, "element$iv":Ljava/util/Map$Entry;
    const/4 v7, 0x0

    .line 129
    .local v7, "$i$a$-forEach-Main$Bridge$read$1":I
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .local v8, "k":Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    .local v9, "v":Ljava/lang/Object;
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const/16 v13, 0x2e

    invoke-static {v10, v13, v4, v11, v12}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    .end local v7    # "$i$a$-forEach-Main$Bridge$read$1":I
    .end local v8    # "k":Ljava/lang/String;
    .end local v9    # "v":Ljava/lang/Object;
    :cond_0
    nop

    .end local v6    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_0

    .line 208
    :cond_1
    nop

    .line 130
    .end local v2    # "$this$forEach$iv":Ljava/util/Map;
    .end local v3    # "$i$f$forEach":I
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/PracticeKt;->recipe(Landroid/content/Context;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v2

    invoke-virtual {v2}, Lcom/secrets_of_meditation/app/Recipe;->encode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "recipe"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v3}, Lcom/secrets_of_meditation/app/Main;->access$dark(Lcom/secrets_of_meditation/app/Main;)Z

    move-result v3

    const-string v4, "dark"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 131
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/StorageKt;->presets(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 209
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 210
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "id"

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 211
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Lcom/secrets_of_meditation/app/Preset;

    .local v11, "it":Lcom/secrets_of_meditation/app/Preset;
    const/4 v12, 0x0

    .line 131
    .local v12, "$i$a$-map-Main$Bridge$read$2":I
    new-instance v13, Lorg/json/JSONObject;

    invoke-virtual {v11}, Lcom/secrets_of_meditation/app/Preset;->json()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v13, v14}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/secrets_of_meditation/app/Preset;->getId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    .line 211
    .end local v11    # "it":Lcom/secrets_of_meditation/app/Preset;
    .end local v12    # "$i$a$-map-Main$Bridge$read$2":I
    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 212
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    check-cast v4, Ljava/util/List;

    .line 209
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map":I
    check-cast v4, Ljava/util/Collection;

    .line 131
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v4}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v3, "presets"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 132
    iget-object v2, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/secrets_of_meditation/app/StorageKt;->reminders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .restart local v2    # "$this$map$iv":Ljava/lang/Iterable;
    iget-object v3, v0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    const/4 v4, 0x0

    .line 213
    .local v4, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    move-object v5, v6

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .restart local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 214
    .restart local v7    # "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 215
    .restart local v9    # "item$iv$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Lcom/secrets_of_meditation/app/Reminder;

    .local v11, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v12, 0x0

    .line 132
    .local v12, "$i$a$-map-Main$Bridge$read$3":I
    new-instance v13, Lorg/json/JSONObject;

    move-object v14, v3

    check-cast v14, Landroid/content/Context;

    invoke-static {v14}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "alarm."

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v11}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v15

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v15, "{}"

    invoke-interface {v14, v0, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v13, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v0

    invoke-virtual {v13, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 215
    .end local v11    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v12    # "$i$a$-map-Main$Bridge$read$3":I
    invoke-interface {v5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    goto :goto_2

    .line 216
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 213
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v0, Ljava/util/Collection;

    .line 132
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    const-string v0, "alarms"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "toString(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final save(Ljava/lang/String;)V
    .locals 8
    .param p1, "raw"    # Ljava/lang/String;
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .local v0, "j":Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 138
    .local v1, "e":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    const-string v3, "keys(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .local v3, "k":Ljava/lang/String;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const-string v5, "ask"

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v4, "selected"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :sswitch_1
    const-string v4, "minutes"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_2
    const-string v4, "mindAum"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :sswitch_3
    const-string v4, "volBackground"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_4
    const-string v4, "interval"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_5
    const-string v4, "theme"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_6
    const-string v4, "other"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_7
    const-string v4, "dimTimer"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :sswitch_8
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :sswitch_9
    const-string v4, "bg"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto :goto_0

    :sswitch_a
    const-string v4, "bgParts"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :sswitch_b
    const-string v4, "volAUM"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_c
    const-string v4, "recipe"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_0

    .line 139
    :cond_1
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 138
    :sswitch_d
    const-string v4, "policy"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_e
    const-string v4, "level6"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_f
    const-string v4, "level5"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_10
    const-string v4, "level4"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_11
    const-string v4, "level3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_12
    const-string v4, "level2"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_13
    const-string v4, "level0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_14
    const-string v4, "lastInterval"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_15
    const-string v4, "guided"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_0

    .line 140
    :cond_2
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 138
    :sswitch_16
    const-string v4, "opening"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_17
    const-string v4, "guidance"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto/16 :goto_0

    .line 141
    :cond_3
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iget-object v6, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const/4 v7, 0x2

    invoke-interface {v6, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-eq v4, v6, :cond_4

    const-string v4, "progress"

    const-wide/16 v6, 0x0

    invoke-interface {v1, v4, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_4
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto/16 :goto_0

    .line 138
    :sswitch_18
    const-string v4, "volVoice"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    :sswitch_19
    const-string v4, "volChime"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    goto/16 :goto_0

    .line 142
    :cond_5
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .end local v3    # "k":Ljava/lang/String;
    :goto_1
    goto/16 :goto_0

    .line 144
    :cond_6
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 145
    iget-object v2, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    iget-object v3, p0, Lcom/secrets_of_meditation/app/Main$Bridge;->this$0:Lcom/secrets_of_meditation/app/Main;

    new-instance v4, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0, v3}, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;-><init>(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V

    invoke-virtual {v2, v4}, Lcom/secrets_of_meditation/app/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 154
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x723537d7 -> :sswitch_19
        -0x71264be1 -> :sswitch_18
        -0x4e5214a8 -> :sswitch_17
        -0x4b4aaaa8 -> :sswitch_16
        -0x499adb18 -> :sswitch_15
        -0x448c1a85 -> :sswitch_14
        -0x41ee2ad4 -> :sswitch_13
        -0x41ee2ad2 -> :sswitch_12
        -0x41ee2ad1 -> :sswitch_11
        -0x41ee2ad0 -> :sswitch_10
        -0x41ee2acf -> :sswitch_f
        -0x41ee2ace -> :sswitch_e
        -0x3a925ace -> :sswitch_d
        -0x37b9aa72 -> :sswitch_c
        -0x3055df1a -> :sswitch_b
        -0xb84fe65 -> :sswitch_a
        0xc45 -> :sswitch_9
        0x17a79 -> :sswitch_8
        0x535279d -> :sswitch_7
        0x6527f10 -> :sswitch_6
        0x69375c9 -> :sswitch_5
        0x21ffe4c5 -> :sswitch_4
        0x3e514e61 -> :sswitch_3
        0x3f70a507 -> :sswitch_2
        0x3f791cdf -> :sswitch_1
        0x4705f29b -> :sswitch_0
    .end sparse-switch
.end method
