.class public final Lcom/secrets_of_meditation/app/Reminder;
.super Ljava/lang/Object;
.source "Options.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u0086\u0008\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0017J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0008H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\nH\u00c6\u0003JE\u0010\u001f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010 \u001a\u00020\n2\u0008\u0010!\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\"\u001a\u00020\u0003H\u00d6\u0001J\t\u0010#\u001a\u00020\u0008H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Reminder;",
        "",
        "id",
        "",
        "days",
        "minute",
        "lead",
        "preset",
        "",
        "enabled",
        "",
        "<init>",
        "(IIIILjava/lang/String;Z)V",
        "getId",
        "()I",
        "getDays",
        "getMinute",
        "getLead",
        "getPreset",
        "()Ljava/lang/String;",
        "getEnabled",
        "()Z",
        "next",
        "Ljava/time/ZonedDateTime;",
        "now",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString"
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
.field private final days:I

.field private final enabled:Z

.field private final id:I

.field private final lead:I

.field private final minute:I

.field private final preset:Ljava/lang/String;


# direct methods
.method public constructor <init>(IIIILjava/lang/String;Z)V
    .locals 1
    .param p1, "id"    # I
    .param p2, "days"    # I
    .param p3, "minute"    # I
    .param p4, "lead"    # I
    .param p5, "preset"    # Ljava/lang/String;
    .param p6, "enabled"    # Z

    const-string v0, "preset"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    iput p2, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    iput p3, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    iput p4, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    iput-object p5, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    return-void
.end method

.method public synthetic constructor <init>(IIIILjava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 6
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    const/4 p6, 0x1

    :cond_0
    move v6, p6

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/secrets_of_meditation/app/Reminder;-><init>(IIIILjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/secrets_of_meditation/app/Reminder;IIIILjava/lang/String;ZILjava/lang/Object;)Lcom/secrets_of_meditation/app/Reminder;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move-object p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/secrets_of_meditation/app/Reminder;->copy(IIIILjava/lang/String;Z)Lcom/secrets_of_meditation/app/Reminder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    return v0
.end method

.method public final copy(IIIILjava/lang/String;Z)Lcom/secrets_of_meditation/app/Reminder;
    .locals 8

    const-string v0, "preset"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/secrets_of_meditation/app/Reminder;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/secrets_of_meditation/app/Reminder;-><init>(IIIILjava/lang/String;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/secrets_of_meditation/app/Reminder;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/secrets_of_meditation/app/Reminder;

    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Reminder;->id:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Reminder;->days:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    iget-object v4, v1, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-boolean v3, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    iget-boolean v1, v1, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getDays()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    return v0
.end method

.method public final getEnabled()Z
    .locals 1

    .line 6
    iget-boolean v0, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    return v0
.end method

.method public final getId()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    return v0
.end method

.method public final getLead()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    return v0
.end method

.method public final getMinute()I
    .locals 1

    .line 6
    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    return v0
.end method

.method public final getPreset()Ljava/lang/String;
    .locals 1

    .line 6
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final next(Ljava/time/ZonedDateTime;)Ljava/time/ZonedDateTime;
    .locals 6
    .param p1, "now"    # Ljava/time/ZonedDateTime;

    const-string v0, "now"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    const-wide/16 v0, 0x0

    .local v0, "n":J
    :goto_0
    const-wide/16 v2, 0x9

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    .line 9
    invoke-virtual {p1}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v2

    .line 10
    .local v2, "date":Ljava/time/LocalDate;
    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    invoke-virtual {v2}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/DayOfWeek;->getValue()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    shl-int v4, v5, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    .line 11
    iget v3, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    div-int/lit8 v3, v3, 0x3c

    iget v4, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    rem-int/lit8 v4, v4, 0x3c

    invoke-virtual {v2, v3, v4}, Ljava/time/LocalDate;->atTime(II)Ljava/time/LocalDateTime;

    move-result-object v3

    invoke-virtual {p1}, Ljava/time/ZonedDateTime;->getZone()Ljava/time/ZoneId;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v3

    iget v4, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Ljava/time/ZonedDateTime;->minusMinutes(J)Ljava/time/ZonedDateTime;

    move-result-object v3

    .line 12
    .local v3, "alarm":Ljava/time/ZonedDateTime;
    move-object v4, p1

    check-cast v4, Ljava/time/chrono/ChronoZonedDateTime;

    invoke-virtual {v3, v4}, Ljava/time/ZonedDateTime;->compareTo(Ljava/time/chrono/ChronoZonedDateTime;)I

    move-result v4

    if-lez v4, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v3

    .line 8
    .end local v2    # "date":Ljava/time/LocalDate;
    .end local v3    # "alarm":Ljava/time/ZonedDateTime;
    :cond_0
    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    .end local v0    # "n":J
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 14
    const-string v1, "Select a day"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Reminder(id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Reminder;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", days="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Reminder;->days:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minute="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Reminder;->minute:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lead="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Reminder;->lead:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", preset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/secrets_of_meditation/app/Reminder;->preset:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/secrets_of_meditation/app/Reminder;->enabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
