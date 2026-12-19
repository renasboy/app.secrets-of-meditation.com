.class public final Lcom/secrets_of_meditation/app/OptionsKt;
.super Ljava/lang/Object;
.source "Options.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOptions.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Options.kt\ncom/secrets_of_meditation/app/OptionsKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,38:1\n827#2:39\n855#2,2:40\n1755#2,3:43\n1755#2,3:46\n1053#2:56\n1#3:42\n487#4,7:49\n*S KotlinDebug\n*F\n+ 1 Options.kt\ncom/secrets_of_meditation/app/OptionsKt\n*L\n24#1:39\n24#1:40,2\n31#1:43,3\n32#1:46,3\n36#1:56\n33#1:49,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008\u001a\u001a\u0010\r\u001a\u00020\u000e*\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\u0008\"\u0017\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0004\"\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c"
    }
    d2 = {
        "levels",
        "",
        "",
        "getLevels",
        "()Ljava/util/List;",
        "threshold",
        "",
        "level",
        "",
        "intervals",
        "Lkotlin/ranges/IntRange;",
        "getIntervals",
        "()Lkotlin/ranges/IntRange;",
        "withIntervals",
        "Lcom/secrets_of_meditation/app/Plan;",
        "total",
        "minutes"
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
.field private static final intervals:Lkotlin/ranges/IntRange;

.field private static final levels:Ljava/util/List;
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
    .locals 3

    .line 5
    const-string v0, "\u25cf\u25cf\u25cb  Moderate"

    const-string v1, "\u25cf\u25cf\u25cf  Detailed"

    const-string v2, "\u25cf\u25cb\u25cb  Minimal"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/secrets_of_meditation/app/OptionsKt;->levels:Ljava/util/List;

    .line 19
    new-instance v0, Lkotlin/ranges/IntRange;

    const/4 v1, 0x1

    const/16 v2, 0xb4

    invoke-direct {v0, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    sput-object v0, Lcom/secrets_of_meditation/app/OptionsKt;->intervals:Lkotlin/ranges/IntRange;

    return-void
.end method

.method public static final getIntervals()Lkotlin/ranges/IntRange;
    .locals 1

    .line 19
    sget-object v0, Lcom/secrets_of_meditation/app/OptionsKt;->intervals:Lkotlin/ranges/IntRange;

    return-object v0
.end method

.method public static final getLevels()Ljava/util/List;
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
    sget-object v0, Lcom/secrets_of_meditation/app/OptionsKt;->levels:Ljava/util/List;

    return-object v0
.end method

.method public static final threshold(I)J
    .locals 2
    .param p0, "level"    # I

    .line 17
    packed-switch p0, :pswitch_data_0

    const-wide v0, 0x7fffffffffffffffL

    goto :goto_0

    :pswitch_0
    const-wide/32 v0, 0x112a880

    goto :goto_0

    :pswitch_1
    const-wide/32 v0, 0x55d4a80

    :goto_0
    return-wide v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final withIntervals(Lcom/secrets_of_meditation/app/Plan;JI)Lcom/secrets_of_meditation/app/Plan;
    .locals 31
    .param p0, "$this$withIntervals"    # Lcom/secrets_of_meditation/app/Plan;
    .param p1, "total"    # J
    .param p3, "minutes"    # I

    move-object/from16 v0, p0

    move/from16 v1, p3

    const-string v2, "<this>"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    const/4 v2, -0x1

    const-string v3, "rin"

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v2, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getEvents()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 39
    .local v6, "$i$f$filterNot":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v2

    .local v8, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 40
    .local v9, "$i$f$filterNotTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/secrets_of_meditation/app/Cue;

    .local v12, "it":Lcom/secrets_of_meditation/app/Cue;
    const/4 v13, 0x0

    .line 24
    .local v13, "$i$a$-filterNot-OptionsKt$withIntervals$1":I
    invoke-virtual {v12}, Lcom/secrets_of_meditation/app/Cue;->getClip()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    .line 40
    .end local v12    # "it":Lcom/secrets_of_meditation/app/Cue;
    .end local v13    # "$i$a$-filterNot-OptionsKt$withIntervals$1":I
    if-nez v12, :cond_0

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 41
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterNotTo":I
    move-object v3, v7

    check-cast v3, Ljava/util/List;

    .line 39
    nop

    .line 24
    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    invoke-static {v0, v4, v3, v5, v4}, Lcom/secrets_of_meditation/app/Plan;->copy$default(Lcom/secrets_of_meditation/app/Plan;Ljava/util/Map;Ljava/util/List;ILjava/lang/Object;)Lcom/secrets_of_meditation/app/Plan;

    move-result-object v2

    return-object v2

    .line 25
    :cond_2
    sget-object v2, Lcom/secrets_of_meditation/app/OptionsKt;->intervals:Lkotlin/ranges/IntRange;

    invoke-virtual {v2}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v6

    invoke-virtual {v2}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v2

    if-gt v1, v2, :cond_3

    if-gt v6, v1, :cond_3

    move v2, v5

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_4

    return-object v0

    .line 26
    :cond_4
    int-to-long v8, v1

    const-wide/32 v10, 0xea60

    mul-long/2addr v8, v10

    .line 27
    .local v8, "period":J
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getEvents()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    .line 28
    .local v2, "combined":Ljava/util/List;
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v6, v10}, Lkotlin/collections/SetsKt;->plus(Ljava/util/Set;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v6

    .line 29
    .local v6, "boundaries":Ljava/util/Set;
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "Closing"

    if-eqz v11, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Ljava/util/Map$Entry;

    .line 42
    .local v13, "it":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 29
    .local v14, "$i$a$-find-OptionsKt$withIntervals$closing$1":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    .end local v13    # "it":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-find-OptionsKt$withIntervals$closing$1":I
    if-eqz v13, :cond_5

    goto :goto_2

    :cond_6
    move-object v11, v4

    :goto_2
    check-cast v11, Ljava/util/Map$Entry;

    if-eqz v11, :cond_7

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    goto :goto_3

    :cond_7
    move-wide/from16 v10, p1

    .line 30
    .local v10, "closing":J
    :goto_3
    invoke-static {v8, v9, v10, v11}, Lkotlin/ranges/RangesKt;->until(JJ)Lkotlin/ranges/LongRange;

    move-result-object v13

    check-cast v13, Lkotlin/ranges/LongProgression;

    invoke-static {v13, v8, v9}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/LongProgression;J)Lkotlin/ranges/LongProgression;

    move-result-object v13

    invoke-virtual {v13}, Lkotlin/ranges/LongProgression;->getFirst()J

    move-result-wide v14

    .local v14, "at":J
    invoke-virtual {v13}, Lkotlin/ranges/LongProgression;->getLast()J

    move-result-wide v16

    invoke-virtual {v13}, Lkotlin/ranges/LongProgression;->getStep()J

    move-result-wide v18

    const-wide/16 v20, 0x0

    cmp-long v13, v18, v20

    if-lez v13, :cond_8

    cmp-long v20, v14, v16

    if-lez v20, :cond_9

    :cond_8
    if-gez v13, :cond_18

    cmp-long v13, v16, v14

    if-gtz v13, :cond_18

    .line 31
    :cond_9
    :goto_4
    move-object v13, v6

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 43
    .local v20, "$i$f$any":I
    instance-of v7, v13, Ljava/util/Collection;

    if-eqz v7, :cond_a

    move-object v7, v13

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    const/4 v7, 0x0

    goto :goto_6

    .line 44
    :cond_a
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_b
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    check-cast v23, Ljava/lang/Number;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/Number;->longValue()J

    move-result-wide v23

    .local v23, "it":J
    const/16 v25, 0x0

    .line 31
    .local v25, "$i$a$-any-OptionsKt$withIntervals$2":I
    sub-long v26, v23, v14

    invoke-static/range {v26 .. v27}, Ljava/lang/Math;->abs(J)J

    move-result-wide v26

    const-wide/16 v28, 0x7530

    cmp-long v26, v26, v28

    if-gez v26, :cond_c

    move/from16 v23, v5

    goto :goto_5

    :cond_c
    const/16 v23, 0x0

    .line 44
    .end local v23    # "it":J
    .end local v25    # "$i$a$-any-OptionsKt$withIntervals$2":I
    :goto_5
    if-eqz v23, :cond_b

    move v7, v5

    goto :goto_6

    .line 45
    .end local v22    # "element$iv":Ljava/lang/Object;
    :cond_d
    const/4 v7, 0x0

    .line 31
    .end local v13    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$any":I
    :goto_6
    if-nez v7, :cond_16

    .line 32
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getEvents()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 46
    .local v13, "$i$f$any":I
    instance-of v4, v7, Ljava/util/Collection;

    if-eqz v4, :cond_e

    move-object v4, v7

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    const/4 v4, 0x0

    goto :goto_8

    .line 47
    :cond_e
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .restart local v22    # "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    check-cast v23, Lcom/secrets_of_meditation/app/Cue;

    .local v23, "it":Lcom/secrets_of_meditation/app/Cue;
    const/16 v24, 0x0

    .line 32
    .local v24, "$i$a$-any-OptionsKt$withIntervals$3":I
    const-wide/16 v25, 0x61a8

    sub-long v25, v14, v25

    const-wide/16 v27, 0x4650

    add-long v27, v14, v27

    invoke-virtual/range {v23 .. v23}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v29

    cmp-long v25, v25, v29

    if-gtz v25, :cond_10

    cmp-long v25, v29, v27

    if-gtz v25, :cond_10

    move/from16 v23, v5

    goto :goto_7

    :cond_10
    const/16 v23, 0x0

    .line 47
    .end local v23    # "it":Lcom/secrets_of_meditation/app/Cue;
    .end local v24    # "$i$a$-any-OptionsKt$withIntervals$3":I
    :goto_7
    if-eqz v23, :cond_f

    move v4, v5

    goto :goto_8

    .line 48
    .end local v22    # "element$iv":Ljava/lang/Object;
    :cond_11
    const/4 v4, 0x0

    .line 32
    .end local v7    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$any":I
    :goto_8
    if-nez v4, :cond_15

    .line 33
    const-string v4, "Quiet rest"

    const-string v7, "Preparation"

    const-string v13, "AUM"

    filled-new-array {v13, v4, v7, v12}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v7

    .local v7, "$this$filterKeys$iv":Ljava/util/Map;
    const/4 v13, 0x0

    .line 49
    .local v13, "$i$f$filterKeys":I
    new-instance v22, Ljava/util/LinkedHashMap;

    invoke-direct/range {v22 .. v22}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v23, v22

    .line 50
    .local v23, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v22

    invoke-interface/range {v22 .. v22}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_9
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_14

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Ljava/util/Map$Entry;

    .line 51
    .local v24, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface/range {v24 .. v24}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Ljava/lang/Number;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->longValue()J

    move-result-wide v25

    .local v25, "it":J
    const/16 v27, 0x0

    .line 33
    .local v27, "$i$a$-filterKeys-OptionsKt$withIntervals$4":I
    cmp-long v28, v25, v14

    if-gtz v28, :cond_12

    move/from16 v25, v5

    goto :goto_a

    :cond_12
    const/16 v25, 0x0

    .line 51
    .end local v25    # "it":J
    .end local v27    # "$i$a$-filterKeys-OptionsKt$withIntervals$4":I
    :goto_a
    if-eqz v25, :cond_13

    .line 52
    invoke-interface/range {v24 .. v24}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface/range {v24 .. v24}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v26, v6

    move-object/from16 v6, v23

    .end local v23    # "result$iv":Ljava/util/LinkedHashMap;
    .local v6, "result$iv":Ljava/util/LinkedHashMap;
    .local v26, "boundaries":Ljava/util/Set;
    invoke-virtual {v6, v5, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v1, p3

    move-object/from16 v6, v26

    const/4 v5, 0x1

    goto :goto_9

    .line 51
    .end local v26    # "boundaries":Ljava/util/Set;
    .local v6, "boundaries":Ljava/util/Set;
    .restart local v23    # "result$iv":Ljava/util/LinkedHashMap;
    :cond_13
    move-object/from16 v26, v6

    move-object/from16 v6, v23

    .end local v23    # "result$iv":Ljava/util/LinkedHashMap;
    .local v6, "result$iv":Ljava/util/LinkedHashMap;
    .restart local v26    # "boundaries":Ljava/util/Set;
    move/from16 v1, p3

    move-object/from16 v6, v26

    const/4 v5, 0x1

    goto :goto_9

    .line 55
    .end local v24    # "entry$iv":Ljava/util/Map$Entry;
    .end local v26    # "boundaries":Ljava/util/Set;
    .local v6, "boundaries":Ljava/util/Set;
    .restart local v23    # "result$iv":Ljava/util/LinkedHashMap;
    :cond_14
    move-object/from16 v26, v6

    move-object/from16 v6, v23

    .end local v23    # "result$iv":Ljava/util/LinkedHashMap;
    .local v6, "result$iv":Ljava/util/LinkedHashMap;
    .restart local v26    # "boundaries":Ljava/util/Set;
    move-object v1, v6

    check-cast v1, Ljava/util/Map;

    .line 33
    .end local v6    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v7    # "$this$filterKeys$iv":Ljava/util/Map;
    .end local v13    # "$i$f$filterKeys":I
    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v1}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    .line 34
    move-object v1, v2

    check-cast v1, Ljava/util/Collection;

    new-instance v4, Lcom/secrets_of_meditation/app/Cue;

    const v5, 0x3e8a3d71    # 0.27f

    invoke-direct {v4, v14, v15, v3, v5}, Lcom/secrets_of_meditation/app/Cue;-><init>(JLjava/lang/String;F)V

    invoke-interface {v1, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 32
    .end local v26    # "boundaries":Ljava/util/Set;
    .local v6, "boundaries":Ljava/util/Set;
    :cond_15
    move-object/from16 v26, v6

    .end local v6    # "boundaries":Ljava/util/Set;
    .restart local v26    # "boundaries":Ljava/util/Set;
    goto :goto_b

    .line 31
    .end local v26    # "boundaries":Ljava/util/Set;
    .restart local v6    # "boundaries":Ljava/util/Set;
    :cond_16
    move-object/from16 v26, v6

    .line 30
    .end local v6    # "boundaries":Ljava/util/Set;
    .restart local v26    # "boundaries":Ljava/util/Set;
    :cond_17
    :goto_b
    cmp-long v1, v14, v16

    if-eqz v1, :cond_19

    add-long v14, v14, v18

    move/from16 v1, p3

    move-object/from16 v6, v26

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto/16 :goto_4

    .end local v26    # "boundaries":Ljava/util/Set;
    .restart local v6    # "boundaries":Ljava/util/Set;
    :cond_18
    move-object/from16 v26, v6

    .line 36
    .end local v6    # "boundaries":Ljava/util/Set;
    .end local v14    # "at":J
    .restart local v26    # "boundaries":Ljava/util/Set;
    :cond_19
    move-object v1, v2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 56
    .local v3, "$i$f$sortedBy":I
    new-instance v4, Lcom/secrets_of_meditation/app/OptionsKt$withIntervals$$inlined$sortedBy$1;

    invoke-direct {v4}, Lcom/secrets_of_meditation/app/OptionsKt$withIntervals$$inlined$sortedBy$1;-><init>()V

    check-cast v4, Ljava/util/Comparator;

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 36
    .end local v1    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$sortedBy":I
    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v3, v1, v4, v3}, Lcom/secrets_of_meditation/app/Plan;->copy$default(Lcom/secrets_of_meditation/app/Plan;Ljava/util/Map;Ljava/util/List;ILjava/lang/Object;)Lcom/secrets_of_meditation/app/Plan;

    move-result-object v1

    return-object v1
.end method
