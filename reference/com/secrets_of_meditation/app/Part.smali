.class public final Lcom/secrets_of_meditation/app/Part;
.super Ljava/lang/Object;
.source "Sequence.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\n\n\u0002\u0010\u000e\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u000f2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001a\u0010\u0004\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\t\"\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\tR\u0011\u0010\u000e\u001a\u00020\u000f8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0011"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Part;",
        "",
        "id",
        "",
        "seconds",
        "minimum",
        "<init>",
        "(III)V",
        "getId",
        "()I",
        "getSeconds",
        "setSeconds",
        "(I)V",
        "getMinimum",
        "flexible",
        "",
        "getFlexible",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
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
.field private final id:I

.field private final minimum:I

.field private seconds:I


# direct methods
.method public constructor <init>(III)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "seconds"    # I
    .param p3, "minimum"    # I

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    iput p2, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    iput p3, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/secrets_of_meditation/app/Part;IIIILjava/lang/Object;)Lcom/secrets_of_meditation/app/Part;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/secrets_of_meditation/app/Part;->copy(III)Lcom/secrets_of_meditation/app/Part;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    return v0
.end method

.method public final copy(III)Lcom/secrets_of_meditation/app/Part;
    .locals 1

    new-instance v0, Lcom/secrets_of_meditation/app/Part;

    invoke-direct {v0, p1, p2, p3}, Lcom/secrets_of_meditation/app/Part;-><init>(III)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/secrets_of_meditation/app/Part;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/secrets_of_meditation/app/Part;

    iget v3, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Part;->id:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    iget v4, v1, Lcom/secrets_of_meditation/app/Part;->seconds:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    iget v1, v1, Lcom/secrets_of_meditation/app/Part;->minimum:I

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFlexible()Z
    .locals 3

    .line 22
    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-gt v1, v0, :cond_0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method public final getId()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    return v0
.end method

.method public final getMinimum()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    return v0
.end method

.method public final getSeconds()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final setSeconds(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 21
    iput p1, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Part(id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Part;->id:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", seconds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Part;->seconds:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minimum="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/secrets_of_meditation/app/Part;->minimum:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
