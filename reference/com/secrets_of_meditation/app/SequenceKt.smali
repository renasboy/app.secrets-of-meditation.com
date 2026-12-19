.class public final Lcom/secrets_of_meditation/app/SequenceKt;
.super Ljava/lang/Object;
.source "Sequence.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSequence.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Sequence.kt\ncom/secrets_of_meditation/app/SequenceKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,56:1\n774#2:57\n865#2,2:58\n774#2:60\n865#2,2:61\n1557#2:64\n1628#2,3:65\n1#3:63\n*S KotlinDebug\n*F\n+ 1 Sequence.kt\ncom/secrets_of_meditation/app/SequenceKt\n*L\n26#1:57\n26#1:58,2\n27#1:60\n27#1:61,2\n41#1:64\n41#1:65,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\u001a\u001c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00012\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c\u001a\u001e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\n\"\u0017\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0004\"\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0004"
    }
    d2 = {
        "titles",
        "",
        "",
        "getTitles",
        "()Ljava/util/List;",
        "directions",
        "getDirections",
        "divide",
        "Lcom/secrets_of_meditation/app/Part;",
        "m",
        "",
        "r",
        "Lcom/secrets_of_meditation/app/Recipe;",
        "transfer",
        "",
        "a",
        "b",
        "delta"
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final directions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final titles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 4
    const-string v7, "Silence"

    const-string v8, "AUM"

    const-string v0, "Preparation"

    const-string v1, ""

    const-string v2, "Body scan"

    const-string v3, "Breathing"

    const-string v4, "Focus Attention"

    const-string v5, "Mind scan"

    const-string v6, "Closing"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/secrets_of_meditation/app/SequenceKt;->titles:Ljava/util/List;

    .line 5
    const-string v0, "Both directions"

    const-string v1, "Alternate each session"

    const-string v2, "Toes to head"

    const-string v3, "Head to toes"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/secrets_of_meditation/app/SequenceKt;->directions:Ljava/util/List;

    return-void
.end method

.method public static final divide(ILcom/secrets_of_meditation/app/Recipe;)Ljava/util/List;
    .locals 29
    .param p0, "m"    # I
    .param p1, "r"    # Lcom/secrets_of_meditation/app/Recipe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/secrets_of_meditation/app/Recipe;",
            ")",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Part;",
            ">;"
        }
    .end annotation

    move/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "r"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    const/16 v2, 0xf

    const/4 v3, 0x1

    .line 36
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 25
    const/4 v10, 0x0

    .line 28
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 25
    if-gt v2, v0, :cond_0

    const/16 v2, 0x5a1

    if-ge v0, v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v10

    :goto_0
    if-eqz v2, :cond_14

    .line 26
    invoke-virtual/range {p1 .. p1}, Lcom/secrets_of_meditation/app/Recipe;->ids()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 57
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 58
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_1
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "it":I
    const/4 v14, 0x0

    .line 26
    .local v14, "$i$a$-filter-SequenceKt$divide$ids$1":I
    invoke-virtual {v1, v13}, Lcom/secrets_of_meditation/app/Recipe;->enabled(I)Z

    move-result v13

    .line 58
    .end local v13    # "it":I
    .end local v14    # "$i$a$-filter-SequenceKt$divide$ids$1":I
    if-eqz v13, :cond_1

    invoke-interface {v5, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 59
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 57
    nop

    .line 26
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v2, v5

    .line 27
    .local v2, "ids":Ljava/util/List;
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 60
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 61
    .local v11, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v15, 0x6

    const/4 v14, 0x2

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v13

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v3

    .local v3, "it":I
    const/16 v16, 0x0

    .line 27
    .local v16, "$i$a$-filter-SequenceKt$divide$middle$1":I
    if-gt v14, v3, :cond_3

    if-ge v3, v15, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    move v3, v10

    .line 61
    .end local v3    # "it":I
    .end local v16    # "$i$a$-filter-SequenceKt$divide$middle$1":I
    :goto_3
    if-eqz v3, :cond_4

    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_4
    const/4 v3, 0x1

    goto :goto_2

    .line 62
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 60
    nop

    .line 27
    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    nop

    .line 28
    .local v3, "middle":Ljava/util/List;
    invoke-interface {v2, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x4

    const/16 v6, 0xb4

    const/16 v7, 0xf0

    if-eqz v4, :cond_6

    add-int/lit8 v4, v0, -0xf

    mul-int/2addr v4, v5

    add-int/2addr v4, v6

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_4

    :cond_6
    move v4, v10

    .line 29
    .local v4, "prep":I
    :goto_4
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    const/16 v12, 0x78

    if-eqz v11, :cond_7

    move v11, v12

    goto :goto_5

    :cond_7
    move v11, v10

    :goto_5
    move v13, v11

    .line 30
    .local v13, "close":I
    mul-int/lit8 v11, v0, 0x3c

    sub-int/2addr v11, v4

    sub-int/2addr v11, v13

    .line 31
    .local v11, "available":I
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v16

    check-cast v18, Ljava/util/List;

    .line 32
    .local v18, "result":Ljava/util/List;
    if-lez v4, :cond_8

    move-object/from16 v7, v18

    check-cast v7, Ljava/util/Collection;

    new-instance v14, Lcom/secrets_of_meditation/app/Part;

    invoke-direct {v14, v10, v4, v4}, Lcom/secrets_of_meditation/app/Part;-><init>(III)V

    invoke-interface {v7, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 33
    :cond_8
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_9

    move-object/from16 v5, v18

    check-cast v5, Ljava/util/Collection;

    new-instance v6, Lcom/secrets_of_meditation/app/Part;

    const/4 v7, 0x7

    invoke-direct {v6, v7, v11, v11}, Lcom/secrets_of_meditation/app/Part;-><init>(III)V

    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v20, v4

    move/from16 v21, v11

    move/from16 v22, v13

    goto/16 :goto_d

    .line 35
    :cond_9
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move/from16 v21, v11

    .end local v11    # "available":I
    .local v21, "available":I
    move-object v11, v9

    move-object v12, v9

    move/from16 v22, v13

    .end local v13    # "close":I
    .local v22, "close":I
    move-object v13, v7

    const/4 v7, 0x2

    move-object/from16 v15, v20

    move-object/from16 v16, v6

    filled-new-array/range {v11 .. v16}, [Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    .line 36
    .local v15, "low":Ljava/util/List;
    const/16 v11, 0x1e

    if-gt v0, v11, :cond_a

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v5, 0x3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    move/from16 v20, v4

    .end local v4    # "prep":I
    .local v20, "prep":I
    move-object v4, v9

    move-object v5, v9

    move v14, v7

    const/16 v13, 0xf0

    move-object v7, v8

    move-object/from16 v16, v9

    move-object v9, v12

    filled-new-array/range {v4 .. v9}, [Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    goto :goto_6

    .end local v20    # "prep":I
    .restart local v4    # "prep":I
    :cond_a
    move/from16 v20, v4

    move v14, v7

    move-object/from16 v16, v9

    const/16 v13, 0xf0

    .end local v4    # "prep":I
    .restart local v20    # "prep":I
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object/from16 v4, v16

    move-object/from16 v5, v16

    move-object v7, v8

    filled-new-array/range {v4 .. v9}, [Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 37
    .local v4, "weights":Ljava/util/List;
    :goto_6
    if-gt v0, v11, :cond_b

    move v5, v14

    move-object v6, v15

    goto :goto_7

    :cond_b
    const/16 v5, 0x1a4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x21c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    move-object v13, v5

    move v5, v14

    move-object v14, v6

    move-object v6, v15

    .end local v15    # "low":Ljava/util/List;
    .local v6, "low":Ljava/util/List;
    move-object v15, v7

    move-object/from16 v16, v8

    filled-new-array/range {v11 .. v16}, [Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    :goto_7
    move-object v7, v15

    .line 38
    .local v7, "base":Ljava/util/List;
    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v10

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 63
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 38
    .local v12, "$i$a$-sumOfInt-SequenceKt$divide$free$1":I
    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v11

    .end local v11    # "it":I
    .end local v12    # "$i$a$-sumOfInt-SequenceKt$divide$free$1":I
    add-int/2addr v9, v11

    goto :goto_8

    :cond_c
    sub-int v11, v21, v9

    .line 39
    .local v11, "free":I
    move-object v8, v3

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v10

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 63
    nop

    .local v12, "it":I
    const/4 v13, 0x0

    .line 39
    .local v13, "$i$a$-sumOfInt-SequenceKt$divide$weight$1":I
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v12

    .end local v12    # "it":I
    .end local v13    # "$i$a$-sumOfInt-SequenceKt$divide$weight$1":I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    add-int/2addr v9, v12

    goto :goto_9

    :cond_d
    move v8, v9

    .line 40
    .local v8, "weight":I
    invoke-virtual {v1, v0}, Lcom/secrets_of_meditation/app/Recipe;->key(I)Ljava/lang/String;

    move-result-object v9

    .line 41
    .local v9, "key":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/secrets_of_meditation/app/Recipe;->getManual()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    invoke-static {v12, v9, v10, v5, v13}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual/range {p1 .. p1}, Lcom/secrets_of_meditation/app/Recipe;->getManual()Ljava/lang/String;

    move-result-object v5

    move-object v12, v9

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v5, v12}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v23, v5

    check-cast v23, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    new-array v5, v5, [C

    const/16 v12, 0x2c

    aput-char v12, v5, v10

    const/16 v27, 0x6

    const/16 v28, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v24, v5

    invoke-static/range {v23 .. v28}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 64
    .local v10, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v5, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v5

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 65
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_a
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_e

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 66
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Ljava/lang/String;

    .local v17, "it":Ljava/lang/String;
    const/16 v19, 0x0

    .line 41
    .local v19, "$i$a$-map-SequenceKt$divide$saved$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v23

    .end local v17    # "it":Ljava/lang/String;
    .end local v19    # "$i$a$-map-SequenceKt$divide$saved$1":I
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 66
    invoke-interface {v12, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v0, p0

    goto :goto_a

    .line 67
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    :cond_e
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    move-object v13, v12

    check-cast v13, Ljava/util/List;

    .line 64
    nop

    .line 41
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$map":I
    :cond_f
    move-object v0, v13

    .line 42
    .local v0, "saved":Ljava/util/List;
    move/from16 v5, v21

    .line 43
    .local v5, "left":I
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_12

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 44
    .local v12, "id":I
    if-eqz v0, :cond_10

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    goto :goto_c

    :cond_10
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    if-ne v12, v13, :cond_11

    move v13, v5

    goto :goto_c

    :cond_11
    invoke-interface {v7, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    mul-int/2addr v14, v11

    div-int/2addr v14, v8

    add-int/2addr v13, v14

    .line 45
    .local v13, "n":I
    :goto_c
    move-object/from16 v14, v18

    check-cast v14, Ljava/util/Collection;

    new-instance v15, Lcom/secrets_of_meditation/app/Part;

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    move-object/from16 v17, v0

    .end local v0    # "saved":Ljava/util/List;
    .local v17, "saved":Ljava/util/List;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-direct {v15, v12, v13, v0}, Lcom/secrets_of_meditation/app/Part;-><init>(III)V

    invoke-interface {v14, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 46
    sub-int/2addr v5, v13

    move-object/from16 v0, v17

    .end local v12    # "id":I
    .end local v13    # "n":I
    goto :goto_b

    .line 43
    .end local v17    # "saved":Ljava/util/List;
    .restart local v0    # "saved":Ljava/util/List;
    :cond_12
    move-object/from16 v17, v0

    .line 49
    .end local v0    # "saved":Ljava/util/List;
    .end local v4    # "weights":Ljava/util/List;
    .end local v5    # "left":I
    .end local v6    # "low":Ljava/util/List;
    .end local v7    # "base":Ljava/util/List;
    .end local v8    # "weight":I
    .end local v9    # "key":Ljava/lang/String;
    .end local v11    # "free":I
    :goto_d
    move/from16 v0, v22

    .end local v22    # "close":I
    .local v0, "close":I
    if-lez v0, :cond_13

    move-object/from16 v4, v18

    check-cast v4, Ljava/util/Collection;

    new-instance v5, Lcom/secrets_of_meditation/app/Part;

    const/4 v6, 0x6

    invoke-direct {v5, v6, v0, v0}, Lcom/secrets_of_meditation/app/Part;-><init>(III)V

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 50
    :cond_13
    return-object v18

    .line 25
    .end local v0    # "close":I
    .end local v2    # "ids":Ljava/util/List;
    .end local v3    # "middle":Ljava/util/List;
    .end local v18    # "result":Ljava/util/List;
    .end local v20    # "prep":I
    .end local v21    # "available":I
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Failed requirement."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final getDirections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 5
    sget-object v0, Lcom/secrets_of_meditation/app/SequenceKt;->directions:Ljava/util/List;

    return-object v0
.end method

.method public static final getTitles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 4
    sget-object v0, Lcom/secrets_of_meditation/app/SequenceKt;->titles:Ljava/util/List;

    return-object v0
.end method

.method public static final transfer(Lcom/secrets_of_meditation/app/Part;Lcom/secrets_of_meditation/app/Part;I)V
    .locals 3
    .param p0, "a"    # Lcom/secrets_of_meditation/app/Part;
    .param p1, "b"    # Lcom/secrets_of_meditation/app/Part;
    .param p2, "delta"    # I

    const-string v0, "a"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Part;->getMinimum()I

    move-result v0

    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v1

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Part;->getMinimum()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 54
    .local v0, "n":I
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Lcom/secrets_of_meditation/app/Part;->setSeconds(I)V

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Lcom/secrets_of_meditation/app/Part;->setSeconds(I)V

    .line 55
    return-void
.end method
