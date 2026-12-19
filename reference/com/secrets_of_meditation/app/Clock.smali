.class public final Lcom/secrets_of_meditation/app/Clock;
.super Ljava/lang/Object;
.source "Clock.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\t\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0010\u0010\u0011\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0002J\u000e\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003J\u000e\u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0016\u001a\u00020\u0003J\u000e\u0010\u0017\u001a\u00020\u00152\u0006\u0010\u0004\u001a\u00020\u0003J\u000e\u0010\u0018\u001a\u00020\u00152\u0006\u0010\u0004\u001a\u00020\u0003R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000c\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Clock;",
        "",
        "total",
        "",
        "now",
        "<init>",
        "(JJ)V",
        "getTotal",
        "()J",
        "since",
        "bank",
        "practiced",
        "value",
        "",
        "paused",
        "getPaused",
        "()Z",
        "interval",
        "elapsed",
        "active",
        "seek",
        "",
        "position",
        "pause",
        "resume"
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
.field private bank:J

.field private paused:Z

.field private practiced:J

.field private since:J

.field private final total:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 0
    .param p1, "total"    # J
    .param p3, "now"    # J

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/secrets_of_meditation/app/Clock;->total:J

    .line 4
    iput-wide p3, p0, Lcom/secrets_of_meditation/app/Clock;->since:J

    .line 3
    return-void
.end method

.method private final interval(J)J
    .locals 8
    .param p1, "now"    # J

    .line 9
    iget-boolean v0, p0, Lcom/secrets_of_meditation/app/Clock;->paused:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->since:J

    sub-long v2, p1, v0

    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->total:J

    iget-wide v4, p0, Lcom/secrets_of_meditation/app/Clock;->bank:J

    sub-long v6, v0, v4

    const-wide/16 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    :goto_0
    return-wide v0
.end method


# virtual methods
.method public final active(J)J
    .locals 4
    .param p1, "now"    # J

    .line 11
    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->practiced:J

    invoke-direct {p0, p1, p2}, Lcom/secrets_of_meditation/app/Clock;->interval(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final elapsed(J)J
    .locals 4
    .param p1, "now"    # J

    .line 10
    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->bank:J

    invoke-direct {p0, p1, p2}, Lcom/secrets_of_meditation/app/Clock;->interval(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final getPaused()Z
    .locals 1

    .line 7
    iget-boolean v0, p0, Lcom/secrets_of_meditation/app/Clock;->paused:Z

    return v0
.end method

.method public final getTotal()J
    .locals 2

    .line 3
    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->total:J

    return-wide v0
.end method

.method public final pause(J)V
    .locals 2
    .param p1, "now"    # J

    .line 18
    invoke-virtual {p0, p1, p2}, Lcom/secrets_of_meditation/app/Clock;->elapsed(J)J

    move-result-wide v0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/secrets_of_meditation/app/Clock;->seek(JJ)V

    .line 19
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/secrets_of_meditation/app/Clock;->paused:Z

    .line 20
    return-void
.end method

.method public final resume(J)V
    .locals 1
    .param p1, "now"    # J

    .line 22
    iget-boolean v0, p0, Lcom/secrets_of_meditation/app/Clock;->paused:Z

    if-eqz v0, :cond_0

    iput-wide p1, p0, Lcom/secrets_of_meditation/app/Clock;->since:J

    .line 23
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/secrets_of_meditation/app/Clock;->paused:Z

    .line 24
    return-void
.end method

.method public final seek(JJ)V
    .locals 8
    .param p1, "now"    # J
    .param p3, "position"    # J

    .line 13
    iget-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->practiced:J

    invoke-direct {p0, p1, p2}, Lcom/secrets_of_meditation/app/Clock;->interval(J)J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->practiced:J

    .line 14
    const-wide/16 v4, 0x0

    iget-wide v6, p0, Lcom/secrets_of_meditation/app/Clock;->total:J

    move-wide v2, p3

    invoke-static/range {v2 .. v7}, Lkotlin/ranges/RangesKt;->coerceIn(JJJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/secrets_of_meditation/app/Clock;->bank:J

    .line 15
    iput-wide p1, p0, Lcom/secrets_of_meditation/app/Clock;->since:J

    .line 16
    return-void
.end method
