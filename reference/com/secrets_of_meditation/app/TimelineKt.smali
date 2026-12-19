.class public final Lcom/secrets_of_meditation/app/TimelineKt;
.super Ljava/lang/Object;
.source "Timeline.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTimeline.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Timeline.kt\ncom/secrets_of_meditation/app/TimelineKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,152:1\n1#2:153\n1872#3,3:154\n1872#3,3:157\n1557#3:160\n1628#3,3:161\n*S KotlinDebug\n*F\n+ 1 Timeline.kt\ncom/secrets_of_meditation/app/TimelineKt\n*L\n64#1:154,3\n83#1:157,3\n135#1:160\n135#1:161,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010\t\u001a\u0016\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001\u001a\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u0005\u001a6\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0011\u001a\u0012\u0010\u0012\u001a\u00020\t*\u00020\t2\u0006\u0010\u0013\u001a\u00020\u0014"
    }
    d2 = {
        "dragDelta",
        "",
        "from",
        "to",
        "chantCount",
        "",
        "m",
        "len",
        "program",
        "Lcom/secrets_of_meditation/app/Plan;",
        "chant",
        "",
        "guided",
        "r",
        "Lcom/secrets_of_meditation/app/Recipe;",
        "reverse",
        "rule",
        "",
        "softened",
        "total",
        ""
    }
    k = 0x2
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final chantCount(II)I
    .locals 5
    .param p0, "m"    # I
    .param p1, "len"    # I

    .line 12
    const/16 v0, 0x1e

    const/4 v1, 0x5

    const/4 v2, 0x7

    const/4 v3, 0x3

    if-ge p0, v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    const/16 v0, 0x2d

    if-ge p0, v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    const/16 v4, 0xe4

    if-ge p1, v4, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    const/16 v3, 0x12c

    if-ge p1, v3, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public static final dragDelta(DD)D
    .locals 7
    .param p0, "from"    # D
    .param p2, "to"    # D

    .line 9
    sub-double v0, p2, p0

    .line 10
    .local v0, "d":D
    const-wide v2, 0x400921fb54442d18L    # Math.PI

    cmpl-double v2, v0, v2

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    if-lez v2, :cond_0

    sub-double v2, v0, v3

    goto :goto_0

    :cond_0
    const-wide v5, -0x3ff6de04abbbd2e8L    # -3.141592653589793

    cmpg-double v2, v0, v5

    if-gez v2, :cond_1

    add-double v2, v0, v3

    goto :goto_0

    :cond_1
    move-wide v2, v0

    :goto_0
    return-wide v2
.end method

.method public static final program(IZZLcom/secrets_of_meditation/app/Recipe;Z[I)Lcom/secrets_of_meditation/app/Plan;
    .locals 33
    .param p0, "m"    # I
    .param p1, "chant"    # Z
    .param p2, "guided"    # Z
    .param p3, "r"    # Lcom/secrets_of_meditation/app/Recipe;
    .param p4, "reverse"    # Z
    .param p5, "rule"    # [I

    move/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    const-string v3, "r"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "rule"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    new-array v4, v3, [Lkotlin/Pair;

    .line 15
    invoke-static {v4}, Lkotlin/collections/MapsKt;->sortedMapOf([Lkotlin/Pair;)Ljava/util/SortedMap;

    move-result-object v4

    .line 16
    .local v4, "stages":Ljava/util/SortedMap;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    .line 17
    .local v5, "events":Ljava/util/List;
    const v13, 0x3ef5c28f    # 0.48f

    const-string v14, "rin"

    if-nez p2, :cond_0

    new-instance v3, Lcom/secrets_of_meditation/app/Plan;

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v7, "Silence"

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    new-instance v7, Lcom/secrets_of_meditation/app/Cue;

    int-to-long v8, v0

    const-wide/32 v10, 0xea60

    mul-long/2addr v8, v10

    invoke-direct {v7, v8, v9, v14, v13}, Lcom/secrets_of_meditation/app/Cue;-><init>(JLjava/lang/String;F)V

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v3, v6, v7}, Lcom/secrets_of_meditation/app/Plan;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v3

    .line 18
    :cond_0
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v15, v6

    .line 23
    .local v15, "start":Lkotlin/jvm/internal/Ref$IntRef;
    invoke-static {v0, v1}, Lcom/secrets_of_meditation/app/SequenceKt;->divide(ILcom/secrets_of_meditation/app/Recipe;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x6

    if-eqz v6, :cond_29

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v17, v6

    check-cast v17, Lcom/secrets_of_meditation/app/Part;

    .line 24
    .local v17, "part":Lcom/secrets_of_meditation/app/Part;
    invoke-virtual/range {v17 .. v17}, Lcom/secrets_of_meditation/app/Part;->getId()I

    move-result v12

    .line 25
    .local v12, "id":I
    invoke-virtual/range {v17 .. v17}, Lcom/secrets_of_meditation/app/Part;->getSeconds()I

    move-result v11

    .line 26
    .local v11, "len":I
    if-ltz v12, :cond_1

    array-length v6, v2

    if-ge v12, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    move v6, v3

    :goto_1
    if-eqz v6, :cond_2

    aget v6, v2, v12

    goto :goto_2

    :cond_2
    move v6, v12

    .line 153
    .local v6, "it":I
    const/4 v8, 0x0

    .line 26
    .local v8, "$i$a$-getOrElse-TimelineKt$program$level$1":I
    move v6, v3

    .end local v6    # "it":I
    .end local v8    # "$i$a$-getOrElse-TimelineKt$program$level$1":I
    :goto_2
    move v9, v6

    .line 27
    .local v9, "level":I
    move-object v6, v4

    check-cast v6, Ljava/util/Map;

    iget v8, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    move/from16 v18, v11

    .end local v11    # "len":I
    .local v18, "len":I
    int-to-long v10, v8

    const-wide/16 v20, 0x3e8

    mul-long v10, v10, v20

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {}, Lcom/secrets_of_meditation/app/SequenceKt;->getTitles()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v6, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    iget v6, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-lez v6, :cond_4

    if-ne v12, v7, :cond_3

    const v6, 0x3ee66666    # 0.45f

    goto :goto_3

    :cond_3
    const/high16 v6, 0x3f000000    # 0.5f

    :goto_3
    invoke-static {v5, v15, v3, v14, v6}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 29
    :cond_4
    const-string v22, " "

    const v11, 0x3f28f5c3    # 0.66f

    const v8, 0x3f266666    # 0.65f

    const v13, 0x3f2e147b    # 0.68f

    const/4 v6, 0x2

    packed-switch v12, :pswitch_data_0

    :pswitch_0
    move v0, v9

    move/from16 v3, v18

    move/from16 v18, v12

    .end local v9    # "level":I
    .end local v12    # "id":I
    .local v0, "level":I
    .local v3, "len":I
    .local v18, "id":I
    goto/16 :goto_17

    .line 114
    .end local v0    # "level":I
    .end local v3    # "len":I
    .restart local v9    # "level":I
    .restart local v12    # "id":I
    .local v18, "len":I
    :pswitch_1
    const-string v10, "body"

    const v3, 0x3f2147ae    # 0.63f

    const/16 v7, 0xe

    invoke-static {v5, v15, v7, v10, v3}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 115
    if-lez v9, :cond_5

    const/16 v3, 0x17

    const-string v7, "support"

    invoke-static {v5, v15, v3, v7, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 116
    :cond_5
    const-string v3, "prepare_hands"

    const/16 v7, 0x24

    invoke-static {v5, v15, v7, v3, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    const/16 v3, 0x2d

    const-string v7, "lift_heart"

    invoke-static {v5, v15, v3, v7, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 117
    if-lez v9, :cond_6

    const/16 v3, 0x36

    const-string v7, "gratitude"

    invoke-static {v5, v15, v3, v7, v11}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 118
    :cond_6
    if-ne v9, v6, :cond_7

    const-string v3, "63 bow_intro 74 upright 81 bow_two 88 upright 95 bow_three 101 upright"

    invoke-static {v5, v15, v3, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    goto :goto_5

    .line 119
    :cond_7
    const/4 v3, 0x1

    if-ne v9, v3, :cond_8

    const-string v3, "bow_mid"

    goto :goto_4

    :cond_8
    const-string v3, "bow_brief"

    :goto_4
    const/16 v6, 0x40

    invoke-static {v5, v15, v6, v3, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 120
    :goto_5
    const/16 v3, 0x6c

    const-string v6, "open"

    const v7, 0x3f333333    # 0.7f

    invoke-static {v5, v15, v3, v6, v7}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    const/16 v3, 0x75

    const-string v6, "thanks"

    invoke-static {v5, v15, v3, v6, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    move v0, v9

    move/from16 v3, v18

    move/from16 v18, v12

    goto/16 :goto_17

    .line 86
    :pswitch_2
    if-eqz p1, :cond_9

    move/from16 v3, v18

    .end local v18    # "len":I
    .restart local v3    # "len":I
    invoke-static {v0, v3}, Lcom/secrets_of_meditation/app/TimelineKt;->chantCount(II)I

    move-result v7

    goto :goto_6

    .end local v3    # "len":I
    .restart local v18    # "len":I
    :cond_9
    move/from16 v3, v18

    .end local v18    # "len":I
    .restart local v3    # "len":I
    const/4 v7, 0x0

    .line 87
    .local v7, "n":I
    :goto_6
    if-nez v7, :cond_a

    const/4 v11, 0x0

    goto :goto_7

    :cond_a
    mul-int/lit8 v11, v7, 0x18

    add-int/lit8 v11, v11, -0x4

    .line 88
    .local v11, "span":I
    :goto_7
    sub-int v13, v3, v11

    .line 89
    .local v13, "free":I
    const-string v10, "15 natural_flow 29 locate"

    invoke-static {v5, v15, v10, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    .line 90
    const v8, 0x3f1eb852    # 0.62f

    if-ne v9, v6, :cond_b

    const/16 v10, 0x172

    if-lt v13, v10, :cond_b

    .line 91
    const-string v10, "47 belly_chest 60 nose_tip 78 choose 100 appear 111 past 124 future 145 wandering 161 empty 182 acknowledge 204 allow 224 present 256 noticed 287 paper 305 resume 339 quietly"

    invoke-static {v5, v15, v10, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    goto :goto_8

    .line 92
    :cond_b
    if-lez v9, :cond_c

    const/16 v10, 0xaf

    if-lt v13, v10, :cond_c

    .line 93
    const-string v10, "52 wandering 76 acknowledge 94 allow 115 present 138 quietly"

    invoke-static {v5, v15, v10, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    goto :goto_8

    .line 95
    :cond_c
    if-lez v9, :cond_d

    const/16 v10, 0x2f

    const-string v6, "wandering"

    invoke-static {v5, v15, v10, v6, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 96
    :cond_d
    const/16 v6, 0x41

    const-string v10, "present"

    invoke-static {v5, v15, v6, v10, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 98
    :goto_8
    if-lez v7, :cond_12

    .line 99
    nop

    .line 100
    const/4 v6, 0x2

    if-ne v9, v6, :cond_e

    const/16 v6, 0x172

    if-lt v13, v6, :cond_e

    const/16 v6, 0x166

    goto :goto_9

    .line 101
    :cond_e
    if-lez v9, :cond_f

    const/16 v6, 0xaf

    if-lt v13, v6, :cond_f

    const/16 v6, 0x9b

    goto :goto_9

    .line 102
    :cond_f
    const/16 v6, 0x55

    .line 99
    :goto_9
    nop

    .line 104
    .local v6, "offset":I
    add-int/lit8 v8, v13, -0x14

    sub-int v10, v13, v6

    add-int/lit8 v10, v10, -0x23

    const/4 v0, 0x0

    invoke-static {v0, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v0, 0x3

    div-int/2addr v10, v0

    add-int/2addr v10, v6

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 105
    .local v0, "at":I
    move-object v8, v4

    check-cast v8, Ljava/util/Map;

    iget v10, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v10, v0

    move/from16 v26, v12

    move/from16 v19, v13

    .end local v12    # "id":I
    .end local v13    # "free":I
    .local v19, "free":I
    .local v26, "id":I
    int-to-long v12, v10

    mul-long v12, v12, v20

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-string v12, "AUM"

    invoke-interface {v8, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_a
    if-ge v8, v7, :cond_11

    .line 107
    add-int/lit8 v10, v7, -0x1

    sub-int/2addr v10, v8

    invoke-static {v8, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    packed-switch v10, :pswitch_data_1

    const/4 v10, 0x3

    :goto_b
    const/high16 v12, 0x3f800000    # 1.0f

    goto :goto_c

    :pswitch_3
    const/4 v10, 0x3

    if-ne v7, v10, :cond_10

    goto :goto_b

    :cond_10
    const/high16 v12, 0x3f000000    # 0.5f

    goto :goto_c

    :pswitch_4
    const/4 v10, 0x3

    const/high16 v12, 0x3e800000    # 0.25f

    .line 108
    .local v12, "gain":F
    :goto_c
    mul-int/lit8 v13, v8, 0x18

    add-int/2addr v13, v0

    const-string v10, "aum"

    invoke-static {v5, v15, v13, v10, v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 106
    .end local v12    # "gain":F
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 110
    .end local v8    # "i":I
    :cond_11
    move-object v8, v4

    check-cast v8, Ljava/util/Map;

    iget v10, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v10, v0

    add-int/2addr v10, v11

    int-to-long v12, v10

    mul-long v12, v12, v20

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-string v12, "Quiet rest"

    invoke-interface {v8, v10, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v0, v9

    move/from16 v18, v26

    goto/16 :goto_17

    .line 98
    .end local v0    # "at":I
    .end local v6    # "offset":I
    .end local v19    # "free":I
    .end local v26    # "id":I
    .local v12, "id":I
    .restart local v13    # "free":I
    :cond_12
    move/from16 v26, v12

    move/from16 v19, v13

    .end local v12    # "id":I
    .end local v13    # "free":I
    .restart local v19    # "free":I
    .restart local v26    # "id":I
    move v0, v9

    move/from16 v18, v26

    goto/16 :goto_17

    .line 78
    .end local v3    # "len":I
    .end local v7    # "n":I
    .end local v11    # "span":I
    .end local v19    # "free":I
    .end local v26    # "id":I
    .restart local v12    # "id":I
    .restart local v18    # "len":I
    :pswitch_5
    move/from16 v26, v12

    move/from16 v3, v18

    .line 79
    .end local v12    # "id":I
    .end local v18    # "len":I
    .restart local v3    # "len":I
    .restart local v26    # "id":I
    const/4 v0, 0x2

    if-ne v9, v0, :cond_13

    const/16 v0, 0xe1

    if-lt v3, v0, :cond_13

    const-string v0, "glow rise clear below solar chest_light neck_light eyebrows top column"

    goto :goto_d

    .line 80
    :cond_13
    const/4 v0, 0x1

    if-lt v9, v0, :cond_14

    const-string v0, "glow solar chest_light eyebrows top column"

    goto :goto_d

    .line 81
    :cond_14
    const-string v0, "glow chest_light top column"

    :goto_d
    move-object/from16 v27, v0

    check-cast v27, Ljava/lang/CharSequence;

    .line 82
    filled-new-array/range {v22 .. v22}, [Ljava/lang/String;

    move-result-object v28

    const/16 v31, 0x6

    const/16 v32, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-static/range {v27 .. v32}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 78
    nop

    .line 83
    .local v0, "path":Ljava/util/List;
    move-object v6, v0

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 157
    .local v7, "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .line 158
    .local v8, "index$iv":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "item$iv":Ljava/lang/Object;
    add-int/lit8 v12, v8, 0x1

    .end local v8    # "index$iv":I
    .local v12, "index$iv":I
    if-gez v8, :cond_15

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_15
    move-object v13, v11

    check-cast v13, Ljava/lang/String;

    .local v8, "i":I
    .local v13, "name":Ljava/lang/String;
    const/16 v18, 0x0

    .line 83
    .local v18, "$i$a$-forEachIndexed-TimelineKt$program$2":I
    add-int/lit8 v19, v3, -0xf

    mul-int v19, v19, v8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v20

    div-int v19, v19, v20

    move-object/from16 v20, v0

    .end local v0    # "path":Ljava/util/List;
    .local v20, "path":Ljava/util/List;
    add-int/lit8 v0, v19, 0xf

    const v2, 0x3f2b851f    # 0.67f

    invoke-static {v5, v15, v0, v13, v2}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 158
    .end local v8    # "i":I
    .end local v13    # "name":Ljava/lang/String;
    .end local v18    # "$i$a$-forEachIndexed-TimelineKt$program$2":I
    move-object/from16 v2, p5

    move v8, v12

    move-object/from16 v0, v20

    .end local v11    # "item$iv":Ljava/lang/Object;
    goto :goto_e

    .line 159
    .end local v12    # "index$iv":I
    .end local v20    # "path":Ljava/util/List;
    .restart local v0    # "path":Ljava/util/List;
    .local v8, "index$iv":I
    :cond_16
    move-object/from16 v20, v0

    .end local v0    # "path":Ljava/util/List;
    .restart local v20    # "path":Ljava/util/List;
    move v0, v9

    move/from16 v18, v26

    .end local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "index$iv":I
    .end local v20    # "path":Ljava/util/List;
    goto/16 :goto_17

    .line 70
    .end local v3    # "len":I
    .end local v26    # "id":I
    .local v12, "id":I
    .local v18, "len":I
    :pswitch_6
    move/from16 v26, v12

    move/from16 v3, v18

    .end local v12    # "id":I
    .end local v18    # "len":I
    .restart local v3    # "len":I
    .restart local v26    # "id":I
    const/4 v2, 0x2

    if-ne v9, v2, :cond_17

    const/16 v0, 0xd2

    if-lt v3, v0, :cond_17

    const-string v0, "16 breathe 29 gentle_control 43 pace 65 invitation 75 and_out 106 longer 140 next 150 release 186 steady"

    const v7, 0x3f333333    # 0.7f

    invoke-static {v5, v15, v0, v7}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    move v0, v9

    move/from16 v18, v26

    goto/16 :goto_17

    .line 72
    :cond_17
    const-string v0, "15 gentle_control 29 pace 48 invitation 58 and_out"

    invoke-static {v5, v15, v0, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    .line 73
    if-lez v9, :cond_18

    const/16 v0, 0x59

    const-string v2, "longer"

    invoke-static {v5, v15, v0, v2, v13}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 74
    :cond_18
    if-lez v9, :cond_19

    const/16 v0, 0xa0

    if-lt v3, v0, :cond_19

    const/16 v0, 0x85

    const-string v2, "steady"

    invoke-static {v5, v15, v0, v2, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    :cond_19
    move v0, v9

    move/from16 v18, v26

    goto/16 :goto_17

    .line 48
    .end local v3    # "len":I
    .end local v26    # "id":I
    .restart local v12    # "id":I
    .restart local v18    # "len":I
    :pswitch_7
    move v2, v6

    move/from16 v26, v12

    move/from16 v3, v18

    const/4 v0, 0x1

    const v7, 0x3f333333    # 0.7f

    .end local v12    # "id":I
    .end local v18    # "len":I
    .restart local v3    # "len":I
    .restart local v26    # "id":I
    const/16 v12, 0x10

    const/4 v13, 0x0

    const/16 v8, 0xe

    const-string v10, "first_scan"

    const/16 v19, 0x0

    move-object v6, v5

    move v0, v7

    move-object v7, v15

    move v0, v9

    .end local v9    # "level":I
    .local v0, "level":I
    move-object v9, v10

    move/from16 v10, v19

    move v11, v12

    move/from16 v18, v26

    .end local v26    # "id":I
    .local v18, "id":I
    move-object v12, v13

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 49
    invoke-virtual/range {p3 .. p3}, Lcom/secrets_of_meditation/app/Recipe;->getDirection()I

    move-result v6

    if-ne v6, v2, :cond_1a

    const/4 v10, 0x1

    goto :goto_f

    :cond_1a
    const/4 v10, 0x0

    :goto_f
    move v13, v10

    .line 50
    .local v13, "both":Z
    const-string v19, "feet legs abdomen chest arms hands head crown"

    .line 51
    .local v19, "short":Ljava/lang/String;
    const-string v20, "feet lower thighs hips abdomen back chest shoulders arms hands neck face crown"

    .line 52
    .local v20, "medium":Ljava/lang/String;
    const-string v21, "toes soles heels ankles calves knees thighs hips abdomen navel back blades chest shoulders upper elbows forearms wrists palms fingers fingertips neck jaw cheeks brow forehead crown"

    .line 53
    .local v21, "detailed":Ljava/lang/String;
    add-int/lit8 v11, v3, -0x38

    if-eqz v13, :cond_1b

    move v10, v2

    goto :goto_10

    :cond_1b
    const/4 v10, 0x1

    :goto_10
    div-int v12, v11, v10

    .line 54
    .local v12, "budget":I
    nop

    .line 55
    if-ne v0, v2, :cond_1c

    const/16 v6, 0x10e

    if-lt v12, v6, :cond_1c

    move-object/from16 v6, v21

    goto :goto_11

    .line 56
    :cond_1c
    if-lez v0, :cond_1d

    const/16 v6, 0x75

    if-lt v12, v6, :cond_1d

    move-object/from16 v6, v20

    goto :goto_11

    .line 57
    :cond_1d
    move-object/from16 v6, v19

    :goto_11
    move-object/from16 v25, v6

    check-cast v25, Ljava/lang/CharSequence;

    .line 58
    filled-new-array/range {v22 .. v22}, [Ljava/lang/String;

    move-result-object v26

    const/16 v29, 0x6

    const/16 v30, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-static/range {v25 .. v30}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 54
    move-object/from16 v22, v6

    .line 59
    .local v22, "route":Ljava/util/List;
    nop

    .line 60
    if-eqz v13, :cond_1e

    move-object/from16 v6, v22

    check-cast v6, Ljava/util/Collection;

    move-object/from16 v7, v22

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v6, v7}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    goto :goto_13

    .line 61
    :cond_1e
    const/4 v8, 0x1

    invoke-virtual/range {p3 .. p3}, Lcom/secrets_of_meditation/app/Recipe;->getDirection()I

    move-result v6

    if-eq v6, v8, :cond_20

    invoke-virtual/range {p3 .. p3}, Lcom/secrets_of_meditation/app/Recipe;->getDirection()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1f

    if-eqz p4, :cond_1f

    goto :goto_12

    .line 62
    :cond_1f
    move-object/from16 v6, v22

    goto :goto_13

    .line 61
    :cond_20
    :goto_12
    move-object/from16 v6, v22

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->reversed(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    .line 59
    :goto_13
    move-object/from16 v23, v6

    .line 64
    .local v23, "path":Ljava/util/List;
    move-object/from16 v6, v23

    check-cast v6, Ljava/lang/Iterable;

    .restart local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 154
    .restart local v7    # "$i$f$forEachIndexed":I
    const/4 v8, 0x0

    .line 155
    .restart local v8    # "index$iv":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_14
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_22

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "item$iv":Ljava/lang/Object;
    add-int/lit8 v11, v8, 0x1

    .end local v8    # "index$iv":I
    .local v11, "index$iv":I
    if-gez v8, :cond_21

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_21
    move-object v2, v10

    check-cast v2, Ljava/lang/String;

    .local v2, "name":Ljava/lang/String;
    .local v8, "i":I
    const/16 v24, 0x0

    .line 64
    .local v24, "$i$a$-forEachIndexed-TimelineKt$program$1":I
    add-int/lit8 v26, v3, -0x37

    mul-int v26, v26, v8

    invoke-interface/range {v23 .. v23}, Ljava/util/List;->size()I

    move-result v27

    div-int v26, v26, v27

    move-object/from16 v27, v6

    .end local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v27, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    add-int/lit8 v6, v26, 0x1b

    move/from16 v26, v7

    .end local v7    # "$i$f$forEachIndexed":I
    .local v26, "$i$f$forEachIndexed":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v28, v8

    .end local v8    # "i":I
    .local v28, "i":I
    const-string v8, "part_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v8, 0x3f333333    # 0.7f

    invoke-static {v5, v15, v6, v7, v8}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 155
    .end local v2    # "name":Ljava/lang/String;
    .end local v24    # "$i$a$-forEachIndexed-TimelineKt$program$1":I
    .end local v28    # "i":I
    move v8, v11

    move/from16 v7, v26

    move-object/from16 v6, v27

    const/4 v2, 0x2

    .end local v10    # "item$iv":Ljava/lang/Object;
    goto :goto_14

    .line 156
    .end local v11    # "index$iv":I
    .end local v26    # "$i$f$forEachIndexed":I
    .end local v27    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v7    # "$i$f$forEachIndexed":I
    .local v8, "index$iv":I
    :cond_22
    move-object/from16 v27, v6

    move/from16 v26, v7

    .line 65
    .end local v6    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEachIndexed":I
    .end local v8    # "index$iv":I
    if-lez v0, :cond_23

    add-int/lit8 v8, v3, -0x1a

    const/16 v11, 0x10

    const/4 v2, 0x0

    const-string v9, "whole_body"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    move/from16 v24, v12

    .end local v12    # "budget":I
    .local v24, "budget":I
    move-object v12, v2

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    goto :goto_15

    .end local v24    # "budget":I
    .restart local v12    # "budget":I
    :cond_23
    move/from16 v24, v12

    .line 66
    .end local v12    # "budget":I
    .restart local v24    # "budget":I
    :goto_15
    add-int/lit8 v8, v3, -0x12

    const/16 v11, 0x10

    const/4 v12, 0x0

    const-string v9, "rest"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 67
    const/4 v2, 0x2

    if-ne v0, v2, :cond_28

    add-int/lit8 v11, v3, -0xc

    const-string v2, "warmth"

    const v6, 0x3f28f5c3    # 0.66f

    invoke-static {v5, v15, v11, v2, v6}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .end local v13    # "both":Z
    .end local v19    # "short":Ljava/lang/String;
    .end local v20    # "medium":Ljava/lang/String;
    .end local v21    # "detailed":Ljava/lang/String;
    .end local v22    # "route":Ljava/util/List;
    .end local v23    # "path":Ljava/util/List;
    .end local v24    # "budget":I
    goto/16 :goto_17

    .line 31
    .end local v0    # "level":I
    .end local v3    # "len":I
    .restart local v9    # "level":I
    .local v12, "id":I
    .local v18, "len":I
    :pswitch_8
    move v0, v9

    move/from16 v3, v18

    move/from16 v18, v12

    .end local v9    # "level":I
    .end local v12    # "id":I
    .restart local v0    # "level":I
    .restart local v3    # "len":I
    .local v18, "id":I
    add-int/lit8 v2, v3, -0x6f

    .line 32
    .local v2, "warm":I
    const/16 v6, 0xe1

    if-lt v3, v6, :cond_24

    const/4 v6, 0x2

    if-ne v0, v6, :cond_24

    .line 33
    const/16 v10, 0x8

    const/4 v11, 0x0

    const-string v8, "2 quiet 16 pen 30 seat 45 posture 57 relax 71 eyes 81 leave 96 hurry 109 time"

    const/4 v9, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v11}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;FILjava/lang/Object;)V

    goto :goto_16

    .line 35
    :cond_24
    if-lez v0, :cond_25

    const/16 v11, 0x10

    const/4 v12, 0x0

    const/4 v8, 0x2

    const-string v9, "quiet"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 36
    :cond_25
    const/16 v11, 0x10

    const/4 v12, 0x0

    const/16 v8, 0x10

    const-string v9, "seat"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 37
    if-lez v0, :cond_26

    const/16 v11, 0x10

    const/4 v12, 0x0

    const/16 v8, 0x20

    const-string v9, "relax"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 38
    :cond_26
    const/16 v11, 0x10

    const/4 v12, 0x0

    const/16 v8, 0x2d

    const-string v9, "eyes"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, -0xe

    const-string v9, "time"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 40
    :goto_16
    const/16 v11, 0x10

    const/4 v12, 0x0

    const-string v9, "palms"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    move v8, v2

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x7

    const-string v9, "rub"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x14

    const-string v9, "rub_face"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 41
    const/4 v6, 0x2

    if-ne v0, v6, :cond_27

    add-int/lit8 v8, v2, 0x1b

    const/16 v11, 0x10

    const/4 v12, 0x0

    const-string v9, "head"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 42
    :cond_27
    add-int/lit8 v8, v2, 0x24

    const/16 v11, 0x10

    const/4 v12, 0x0

    const-string v9, "rub_arms"

    const/4 v10, 0x0

    move-object v6, v5

    move-object v7, v15

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x2c

    const-string v9, "rub_body"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 43
    add-int/lit8 v8, v2, 0x38

    const-string v9, "prepare_hands"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x42

    const-string v9, "lift_heart"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 44
    add-int/lit8 v8, v2, 0x4b

    const-string v9, "throat_lift"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x53

    const-string v9, "eye_lift"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 45
    add-int/lit8 v8, v2, 0x5b

    const-string v9, "crown_lift"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    add-int/lit8 v8, v2, 0x63

    const-string v9, "lower"

    invoke-static/range {v6 .. v12}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V

    .line 123
    .end local v2    # "warm":I
    :cond_28
    :goto_17
    iget v2, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v2, v3

    iput v2, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v3, 0x0

    const v13, 0x3ef5c28f    # 0.48f

    move/from16 v0, p0

    move-object/from16 v2, p5

    .end local v0    # "level":I
    .end local v3    # "len":I
    .end local v17    # "part":Lcom/secrets_of_meditation/app/Part;
    .end local v18    # "id":I
    goto/16 :goto_0

    .line 125
    :cond_29
    invoke-virtual {v1, v7}, Lcom/secrets_of_meditation/app/Recipe;->enabled(I)Z

    move-result v0

    if-nez v0, :cond_2a

    const v0, 0x3ef5c28f    # 0.48f

    const/4 v2, 0x0

    invoke-static {v5, v15, v2, v14, v0}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .line 126
    :cond_2a
    new-instance v0, Lcom/secrets_of_meditation/app/Plan;

    move-object v2, v4

    check-cast v2, Ljava/util/Map;

    invoke-direct {v0, v2, v5}, Lcom/secrets_of_meditation/app/Plan;-><init>(Ljava/util/Map;Ljava/util/List;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method private static final program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V
    .locals 6
    .param p0, "events"    # Ljava/util/List;
    .param p1, "start"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p2, "at"    # I
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "gain"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Cue;",
            ">;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "I",
            "Ljava/lang/String;",
            "F)V"
        }
    .end annotation

    .line 19
    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    new-instance v1, Lcom/secrets_of_meditation/app/Cue;

    iget v2, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v2, p2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3, p3, p4}, Lcom/secrets_of_meditation/app/Cue;-><init>(JLjava/lang/String;F)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static synthetic program$say$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;FILjava/lang/Object;)V
    .locals 0

    .line 19
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_0

    const p4, 0x3f47ae14    # 0.78f

    :cond_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    return-void
.end method

.method private static final program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V
    .locals 8
    .param p0, "events"    # Ljava/util/List;
    .param p1, "start"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p2, "s"    # Ljava/lang/String;
    .param p3, "gain"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Cue;",
            ">;",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Ljava/lang/String;",
            "F)V"
        }
    .end annotation

    .line 21
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    new-array v1, v6, [C

    const/4 v7, 0x0

    const/16 v2, 0x20

    aput-char v2, v1, v7

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->chunked(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .local v1, "pair":Ljava/util/List;
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {p0, p1, v2, v3, p3}, Lcom/secrets_of_meditation/app/TimelineKt;->program$say(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;ILjava/lang/String;F)V

    .end local v1    # "pair":Ljava/util/List;
    goto :goto_0

    .line 22
    :cond_0
    return-void
.end method

.method static synthetic program$script$default(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;FILjava/lang/Object;)V
    .locals 0

    .line 20
    and-int/lit8 p4, p4, 0x8

    if-eqz p4, :cond_0

    const p3, 0x3f47ae14    # 0.78f

    :cond_0
    invoke-static {p0, p1, p2, p3}, Lcom/secrets_of_meditation/app/TimelineKt;->program$script(Ljava/util/List;Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;F)V

    return-void
.end method

.method public static final softened(Lcom/secrets_of_meditation/app/Plan;J)Lcom/secrets_of_meditation/app/Plan;
    .locals 30
    .param p0, "$this$softened"    # Lcom/secrets_of_meditation/app/Plan;
    .param p1, "total"    # J

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-string v3, "<this>"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Silence"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    if-ne v3, v4, :cond_0

    return-object v0

    .line 133
    :cond_0
    const/4 v3, 0x0

    .line 134
    .local v3, "previous":Ljava/lang/Object;
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getStages()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Ljava/util/Map$Entry;

    .line 153
    .local v8, "it":Ljava/util/Map$Entry;
    const/4 v9, 0x0

    .line 134
    .local v9, "$i$a$-find-TimelineKt$softened$closing$1":I
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    const-string v11, "Closing"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .end local v8    # "it":Ljava/util/Map$Entry;
    .end local v9    # "$i$a$-find-TimelineKt$softened$closing$1":I
    if-eqz v8, :cond_1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    check-cast v6, Ljava/util/Map$Entry;

    if-eqz v6, :cond_3

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    goto :goto_1

    :cond_3
    move-wide v5, v1

    .line 135
    .local v5, "closing":J
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/secrets_of_meditation/app/Plan;->getEvents()Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 160
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v8, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 161
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 162
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v14

    check-cast v22, Lcom/secrets_of_meditation/app/Cue;

    .local v22, "cue":Lcom/secrets_of_meditation/app/Cue;
    const/16 v23, 0x0

    .line 136
    .local v23, "$i$a$-map-TimelineKt$softened$1":I
    if-eqz v3, :cond_4

    move-object v15, v3

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 153
    .local v15, "it":J
    const/16 v17, 0x0

    .line 136
    .local v17, "$i$a$-let-TimelineKt$softened$1$gap$1":I
    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v18

    sub-long v18, v18, v15

    .end local v15    # "it":J
    .end local v17    # "$i$a$-let-TimelineKt$softened$1$gap$1":I
    goto :goto_3

    :cond_4
    const-wide/16 v18, 0x0

    :goto_3
    move-wide/from16 v24, v18

    .line 137
    .local v24, "gap":J
    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 138
    const-wide/16 v15, 0x7530

    move-object/from16 v26, v8

    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .local v26, "$this$map$iv":Ljava/lang/Iterable;
    sub-long v7, v24, v15

    long-to-float v7, v7

    const v8, 0x47afc800    # 90000.0f

    div-float/2addr v7, v8

    const/4 v8, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    .line 139
    .local v7, "quiet":F
    move-wide/from16 v27, v5

    .end local v5    # "closing":J
    .local v27, "closing":J
    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v4

    long-to-float v4, v4

    long-to-float v5, v1

    div-float/2addr v4, v5

    invoke-static {v4, v8, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    .line 140
    .local v4, "fraction":F
    mul-float v5, v4, v4

    const/4 v6, 0x3

    int-to-float v6, v6

    const/4 v8, 0x2

    int-to-float v8, v8

    mul-float/2addr v8, v4

    sub-float/2addr v6, v8

    mul-float/2addr v5, v6

    .line 141
    .local v5, "progress":F
    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getClip()Ljava/lang/String;

    move-result-object v6

    .line 142
    const-string v8, "aum"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move-object v6, v3

    move/from16 v29, v4

    move v4, v9

    goto :goto_5

    .line 143
    :cond_5
    const-string v8, "rin"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v5

    sub-float/2addr v15, v6

    const v6, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v7

    sub-float/2addr v15, v6

    move-object v6, v3

    move/from16 v29, v4

    move v4, v9

    goto :goto_5

    .line 145
    :cond_6
    cmp-long v6, v27, v1

    if-gez v6, :cond_7

    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getAt()J

    move-result-wide v17

    move-object v6, v3

    move v8, v4

    .end local v3    # "previous":Ljava/lang/Object;
    .end local v4    # "fraction":F
    .local v6, "previous":Ljava/lang/Object;
    .local v8, "fraction":F
    sub-long v3, v17, v27

    long-to-float v3, v3

    move/from16 v29, v8

    move v4, v9

    .end local v8    # "fraction":F
    .end local v9    # "$i$f$map":I
    .local v4, "$i$f$map":I
    .local v29, "fraction":F
    sub-long v8, v1, v27

    long-to-float v8, v8

    div-float/2addr v3, v8

    const/4 v8, 0x0

    invoke-static {v3, v8, v15}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    goto :goto_4

    .end local v6    # "previous":Ljava/lang/Object;
    .end local v29    # "fraction":F
    .restart local v3    # "previous":Ljava/lang/Object;
    .local v4, "fraction":F
    .restart local v9    # "$i$f$map":I
    :cond_7
    move-object v6, v3

    move/from16 v29, v4

    move v4, v9

    const/4 v8, 0x0

    .end local v3    # "previous":Ljava/lang/Object;
    .end local v9    # "$i$f$map":I
    .local v4, "$i$f$map":I
    .restart local v6    # "previous":Ljava/lang/Object;
    .restart local v29    # "fraction":F
    :goto_4
    move v3, v8

    .line 146
    .local v3, "recovery":F
    const v8, 0x3e23d70a    # 0.16f

    mul-float/2addr v8, v5

    sub-float v8, v15, v8

    const v9, 0x3dcccccd    # 0.1f

    mul-float/2addr v9, v3

    add-float/2addr v8, v9

    const v9, 0x3e3851ec    # 0.18f

    mul-float/2addr v9, v7

    sub-float/2addr v15, v9

    mul-float/2addr v15, v8

    .line 141
    .end local v3    # "recovery":F
    :goto_5
    move v3, v15

    .line 149
    .local v3, "gain":F
    invoke-virtual/range {v22 .. v22}, Lcom/secrets_of_meditation/app/Cue;->getVolume()F

    move-result v8

    mul-float v19, v8, v3

    const/16 v20, 0x3

    const/16 v21, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    move-object/from16 v15, v22

    invoke-static/range {v15 .. v21}, Lcom/secrets_of_meditation/app/Cue;->copy$default(Lcom/secrets_of_meditation/app/Cue;JLjava/lang/String;FILjava/lang/Object;)Lcom/secrets_of_meditation/app/Cue;

    move-result-object v3

    .line 162
    .end local v3    # "gain":F
    .end local v5    # "progress":F
    .end local v7    # "quiet":F
    .end local v22    # "cue":Lcom/secrets_of_meditation/app/Cue;
    .end local v23    # "$i$a$-map-TimelineKt$softened$1":I
    .end local v24    # "gap":J
    .end local v29    # "fraction":F
    invoke-interface {v10, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v9, v4

    move-object v3, v6

    move-object/from16 v8, v26

    move-wide/from16 v5, v27

    const/4 v4, 0x1

    goto/16 :goto_2

    .line 163
    .end local v4    # "$i$f$map":I
    .end local v6    # "previous":Ljava/lang/Object;
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    .end local v26    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v27    # "closing":J
    .local v3, "previous":Ljava/lang/Object;
    .local v5, "closing":J
    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v9    # "$i$f$map":I
    :cond_8
    move-wide/from16 v27, v5

    .end local v5    # "closing":J
    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    .restart local v27    # "closing":J
    move-object v5, v10

    check-cast v5, Ljava/util/List;

    .line 160
    nop

    .line 135
    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    const/4 v4, 0x1

    const/4 v6, 0x0

    invoke-static {v0, v6, v5, v4, v6}, Lcom/secrets_of_meditation/app/Plan;->copy$default(Lcom/secrets_of_meditation/app/Plan;Ljava/util/Map;Ljava/util/List;ILjava/lang/Object;)Lcom/secrets_of_meditation/app/Plan;

    move-result-object v4

    return-object v4
.end method
