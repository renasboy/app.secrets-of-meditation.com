.class public final Lcom/secrets_of_meditation/app/ReminderReceiver;
.super Landroid/content/BroadcastReceiver;
.source "Storage.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStorage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Storage.kt\ncom/secrets_of_meditation/app/ReminderReceiver\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,61:1\n1863#2,2:62\n1#3:64\n*S KotlinDebug\n*F\n+ 1 Storage.kt\ncom/secrets_of_meditation/app/ReminderReceiver\n*L\n44#1:62,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/ReminderReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "<init>",
        "()V",
        "onReceive",
        "",
        "c",
        "Landroid/content/Context;",
        "i",
        "Landroid/content/Intent;"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13
    .param p1, "c"    # Landroid/content/Context;
    .param p2, "i"    # Landroid/content/Intent;

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "i"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-static {p1}, Lcom/secrets_of_meditation/app/StorageKt;->reminders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 44
    .local v0, "all":Ljava/util/List;
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "practice.notify"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 62
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/secrets_of_meditation/app/Reminder;

    .local v5, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v6, 0x0

    .line 44
    .local v6, "$i$a$-forEach-ReminderReceiver$onReceive$1":I
    invoke-static {p1, v5}, Lcom/secrets_of_meditation/app/StorageKt;->schedule(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V

    .line 62
    .end local v5    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v6    # "$i$a$-forEach-ReminderReceiver$onReceive$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 63
    :cond_0
    nop

    .line 44
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    return-void

    .line 45
    :cond_1
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const-string v4, "alarmId"

    const/4 v5, 0x0

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/secrets_of_meditation/app/Reminder;

    .line 64
    .local v6, "it":Lcom/secrets_of_meditation/app/Reminder;
    const/4 v7, 0x0

    .line 45
    .local v7, "$i$a$-find-ReminderReceiver$onReceive$r$1":I
    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v8

    const/4 v9, -0x1

    invoke-virtual {p2, v4, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    if-ne v8, v9, :cond_3

    invoke-virtual {v6}, Lcom/secrets_of_meditation/app/Reminder;->getEnabled()Z

    move-result v8

    if-eqz v8, :cond_3

    move v8, v3

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    .end local v6    # "it":Lcom/secrets_of_meditation/app/Reminder;
    .end local v7    # "$i$a$-find-ReminderReceiver$onReceive$r$1":I
    :goto_1
    if-eqz v8, :cond_2

    goto :goto_2

    :cond_4
    move-object v2, v5

    :goto_2
    check-cast v2, Lcom/secrets_of_meditation/app/Reminder;

    if-nez v2, :cond_5

    return-void

    :cond_5
    move-object v1, v2

    .line 46
    .local v1, "r":Lcom/secrets_of_meditation/app/Reminder;
    invoke-static {p1, v1}, Lcom/secrets_of_meditation/app/StorageKt;->schedule(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V

    .line 47
    sget-object v2, Lcom/secrets_of_meditation/app/Practice;->Companion:Lcom/secrets_of_meditation/app/Practice$Companion;

    invoke-virtual {v2}, Lcom/secrets_of_meditation/app/Practice$Companion;->getLive()Lcom/secrets_of_meditation/app/Practice;

    move-result-object v2

    if-eqz v2, :cond_6

    return-void

    .line 48
    :cond_6
    invoke-static {p1}, Lcom/secrets_of_meditation/app/StorageKt;->presets(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/secrets_of_meditation/app/Preset;

    .line 64
    .local v7, "it":Lcom/secrets_of_meditation/app/Preset;
    const/4 v8, 0x0

    .line 48
    .local v8, "$i$a$-find-ReminderReceiver$onReceive$title$1":I
    invoke-virtual {v7}, Lcom/secrets_of_meditation/app/Preset;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getPreset()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .end local v7    # "it":Lcom/secrets_of_meditation/app/Preset;
    .end local v8    # "$i$a$-find-ReminderReceiver$onReceive$title$1":I
    if-eqz v7, :cond_7

    move-object v5, v6

    :cond_8
    check-cast v5, Lcom/secrets_of_meditation/app/Preset;

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Lcom/secrets_of_meditation/app/Preset;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_a

    :cond_9
    const-string v2, "Meditation"

    .line 49
    .local v2, "title":Ljava/lang/String;
    :cond_a
    const-class v5, Landroid/app/NotificationManager;

    invoke-virtual {p1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    .line 50
    .local v5, "nm":Landroid/app/NotificationManager;
    new-instance v6, Landroid/app/NotificationChannel;

    const-string v7, "Reminders"

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v8, 0x3

    const-string v9, "reminders"

    invoke-direct {v6, v9, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5, v6}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 51
    invoke-virtual {v5}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v6

    if-nez v6, :cond_b

    return-void

    .line 52
    :cond_b
    new-instance v6, Landroid/content/Intent;

    const-class v7, Lcom/secrets_of_meditation/app/Main;

    invoke-direct {v6, p1, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v7, "practice.open"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v7

    invoke-virtual {v6, v4, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v4

    .line 53
    const/high16 v6, 0x24000000

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v4

    const-string v6, "addFlags(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    nop

    .line 54
    .local v4, "intent":Landroid/content/Intent;
    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v6

    const/high16 v7, 0xc000000

    invoke-static {p1, v6, v4, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 55
    .local v6, "tap":Landroid/app/PendingIntent;
    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getMinute()I

    move-result v7

    div-int/lit8 v7, v7, 0x3c

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getMinute()I

    move-result v8

    rem-int/lit8 v8, v8, 0x3c

    invoke-static {v7, v8}, Ljava/time/LocalTime;->of(II)Ljava/time/LocalTime;

    move-result-object v7

    const-string v8, "HH:mm"

    invoke-static {v8}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/time/LocalTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v7

    .line 56
    .local v7, "time":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v8

    new-instance v10, Landroid/app/Notification$Builder;

    invoke-direct {v10, p1, v9}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v9, 0x7f020002

    invoke-virtual {v10, v9}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v9

    .line 57
    const-string v10, "Secrets of Meditation"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " \u00b7 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9, v10}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v9

    .line 58
    invoke-virtual {v9, v6}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v9

    invoke-virtual {v9, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/secrets_of_meditation/app/Reminder;->getLead()I

    move-result v9

    add-int/lit8 v9, v9, 0x1e

    int-to-long v9, v9

    const-wide/32 v11, 0xea60

    mul-long/2addr v9, v11

    invoke-virtual {v3, v9, v10}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    .line 56
    invoke-virtual {v5, v8, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 59
    return-void
.end method
