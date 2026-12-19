.class public final Lcom/secrets_of_meditation/app/Recipe$Companion;
.super Ljava/lang/Object;
.source "Sequence.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/secrets_of_meditation/app/Recipe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Recipe$Companion;",
        "",
        "<init>",
        "()V",
        "read",
        "Lcom/secrets_of_meditation/app/Recipe;",
        "s",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/secrets_of_meditation/app/Recipe$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final read(Ljava/lang/String;)Lcom/secrets_of_meditation/app/Recipe;
    .locals 15
    .param p1, "s"    # Ljava/lang/String;

    .line 13
    if-eqz p1, :cond_3

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    new-array v1, v6, [C

    const/16 v2, 0x7c

    const/4 v7, 0x0

    aput-char v2, v1, v7

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 14
    .local v0, "p":Ljava/util/List;
    :cond_0
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v2, 0x31

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v1, v2, v7, v4, v3}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    .line 15
    .local v1, "old":Z
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 16
    .local v2, "bits":I
    and-int/lit8 v3, v2, 0x7d

    and-int/lit8 v5, v2, 0x2

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    move v6, v7

    :goto_0
    or-int/2addr v3, v6

    .line 17
    .local v3, "mask":I
    new-instance v5, Lcom/secrets_of_meditation/app/Recipe;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/String;

    const/4 v11, 0x4

    const/4 v12, 0x0

    const-string v8, "1"

    const-string v9, ""

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-eqz v1, :cond_2

    const-string v7, ""

    goto :goto_1

    :cond_2
    const/4 v7, 0x3

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    :goto_1
    invoke-direct {v5, v6, v3, v4, v7}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    return-object v5

    .line 13
    .end local v0    # "p":Ljava/util/List;
    .end local v1    # "old":Z
    .end local v2    # "bits":I
    .end local v3    # "mask":I
    :cond_3
    :goto_2
    new-instance v0, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v13, 0xf

    const/4 v14, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
