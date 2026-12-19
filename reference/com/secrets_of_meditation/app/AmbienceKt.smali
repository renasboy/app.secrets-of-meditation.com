.class public final Lcom/secrets_of_meditation/app/AmbienceKt;
.super Ljava/lang/Object;
.source "Ambience.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAmbience.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Ambience.kt\ncom/secrets_of_meditation/app/AmbienceKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,48:1\n1#2:49\n785#3:50\n796#3:51\n1872#3,2:52\n797#3,2:54\n1874#3:56\n799#3:57\n*S KotlinDebug\n*F\n+ 1 Ambience.kt\ncom/secrets_of_meditation/app/AmbienceKt\n*L\n13#1:50\n13#1:51\n13#1:52,2\n13#1:54,2\n13#1:56\n13#1:57\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0007\u001a8\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00012\u0012\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\u00020\u00082\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0002\u001a\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00022\u0006\u0010\u0011\u001a\u00020\u000c\u001a\u0016\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\t\u001a\u000e\u0010\u0015\u001a\u00020\u000c2\u0006\u0010\u0016\u001a\u00020\u000c\"\u0017\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "nature",
        "",
        "",
        "getNature",
        "()Ljava/util/List;",
        "soundWindows",
        "Lcom/secrets_of_meditation/app/WindowSound;",
        "stages",
        "",
        "",
        "total",
        "defaultMask",
        "",
        "overrides",
        "natureGain",
        "",
        "sound",
        "percent",
        "natureEnvelope",
        "elapsed",
        "remaining",
        "updatedNatureLevel",
        "old"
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
.field private static final nature:Ljava/util/List;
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
    .locals 4

    .line 3
    const-string v0, "Birds"

    const-string v1, "Wind"

    const-string v2, "Rain"

    const-string v3, "Ocean"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/secrets_of_meditation/app/AmbienceKt;->nature:Ljava/util/List;

    return-void
.end method

.method public static final getNature()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3
    sget-object v0, Lcom/secrets_of_meditation/app/AmbienceKt;->nature:Ljava/util/List;

    return-object v0
.end method

.method public static final natureEnvelope(JJ)F
    .locals 4
    .param p0, "elapsed"    # J
    .param p2, "remaining"    # J

    .line 40
    long-to-float v0, p0

    const v1, 0x45dac000    # 7000.0f

    div-float/2addr v0, v1

    long-to-float v1, p2

    const v2, 0x45bb8000    # 6000.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 41
    .local v0, "t":F
    mul-float v1, v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v0

    const/high16 v3, 0x40400000    # 3.0f

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    return v1
.end method

.method public static final natureGain(Ljava/lang/String;I)F
    .locals 3
    .param p0, "sound"    # Ljava/lang/String;
    .param p1, "percent"    # I

    const-string v0, "sound"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :goto_0
    goto :goto_1

    :sswitch_0
    const-string v0, "Ocean"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    const v0, 0x3def9db2    # 0.117f

    goto :goto_2

    .line 30
    :sswitch_1
    const-string v0, "Birds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :sswitch_2
    const-string v0, "Wind"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    const v0, 0x3e3c6a7f    # 0.184f

    goto :goto_2

    .line 30
    :sswitch_3
    const-string v0, "Rain"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 31
    :cond_2
    const v0, 0x3da3d70a    # 0.08f

    goto :goto_2

    .line 34
    :goto_1
    const/4 v0, 0x0

    .line 30
    :goto_2
    nop

    .line 36
    .local v0, "maximum":F
    const/4 v1, 0x0

    const/16 v2, 0x64

    invoke-static {p1, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    .line 37
    .local v1, "position":F
    mul-float v2, v0, v1

    mul-float/2addr v2, v1

    return v2

    :sswitch_data_0
    .sparse-switch
        0x26bfb4 -> :sswitch_3
        0x292428 -> :sswitch_2
        0x3d382ba -> :sswitch_1
        0x487c8de -> :sswitch_0
    .end sparse-switch
.end method

.method public static final soundWindows(Ljava/util/Map;JILjava/lang/String;)Ljava/util/List;
    .locals 28
    .param p0, "stages"    # Ljava/util/Map;
    .param p1, "total"    # J
    .param p3, "defaultMask"    # I
    .param p4, "overrides"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;JI",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/WindowSound;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p4

    const-string v1, "stages"

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "overrides"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 7
    .local v1, "windows":Ljava/util/List;
    invoke-static/range {p0 .. p0}, Lkotlin/collections/MapsKt;->toSortedMap(Ljava/util/Map;)Ljava/util/SortedMap;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    const-string v4, "<get-entries>(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    .line 8
    .local v3, "changes":Ljava/util/List;
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    const-string v5, ","

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 9
    .local v4, "masks":Ljava/util/List;
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    move v8, v7

    .local v8, "i":I
    const/4 v9, 0x1

    add-int/2addr v7, v9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    const-string v11, "next(...)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v10, Ljava/util/Map$Entry;

    .line 10
    .local v10, "stage":Ljava/util/Map$Entry;
    invoke-static {}, Lcom/secrets_of_meditation/app/SequenceKt;->getTitles()Ljava/util/List;

    move-result-object v11

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v11

    .line 11
    .local v11, "id":I
    if-ltz v11, :cond_0

    const/16 v12, 0x8

    if-ge v11, v12, :cond_0

    move v12, v9

    goto :goto_1

    :cond_0
    const/4 v12, 0x0

    :goto_1
    if-eqz v12, :cond_c

    .line 12
    invoke-static {v4, v11}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_3

    invoke-static {v12}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_3

    move-object v13, v12

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .line 49
    .local v13, "it":I
    const/4 v14, 0x0

    .line 12
    .local v14, "$i$a$-takeIf-AmbienceKt$soundWindows$mask$1":I
    if-ltz v13, :cond_1

    const/16 v15, 0x10

    if-ge v13, v15, :cond_1

    move v13, v9

    goto :goto_2

    :cond_1
    const/4 v13, 0x0

    .end local v13    # "it":I
    .end local v14    # "$i$a$-takeIf-AmbienceKt$soundWindows$mask$1":I
    :goto_2
    if-eqz v13, :cond_2

    goto :goto_3

    :cond_2
    const/4 v12, 0x0

    :goto_3
    if-eqz v12, :cond_3

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_4

    :cond_3
    move/from16 v12, p3

    .line 13
    .local v12, "mask":I
    :goto_4
    sget-object v13, Lcom/secrets_of_meditation/app/AmbienceKt;->nature:Ljava/util/List;

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 50
    .local v14, "$i$f$filterIndexed":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v13

    .local v16, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 51
    .local v17, "$i$f$filterIndexedTo":I
    move-object/from16 v18, v16

    .local v18, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 52
    .local v19, "$i$f$forEachIndexed":I
    const/16 v20, 0x0

    .line 53
    .local v20, "index$iv$iv$iv":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_5
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_7

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v23, v20, 0x1

    .end local v20    # "index$iv$iv$iv":I
    .local v23, "index$iv$iv$iv":I
    if-gez v20, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v20, "index$iv$iv":I
    :cond_4
    move-object/from16 v24, v22

    .local v24, "element$iv$iv":Ljava/lang/Object;
    const/16 v25, 0x0

    .line 54
    .local v25, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v6, v24

    .end local v24    # "element$iv$iv":Ljava/lang/Object;
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v24, v6

    check-cast v24, Ljava/lang/String;

    move/from16 v24, v20

    .local v24, "k":I
    const/16 v26, 0x0

    .line 13
    .local v26, "$i$a$-filterIndexed-AmbienceKt$soundWindows$sounds$1":I
    shl-int v27, v9, v24

    and-int v27, v12, v27

    if-eqz v27, :cond_5

    move/from16 v24, v9

    goto :goto_6

    :cond_5
    const/16 v24, 0x0

    .line 54
    .end local v24    # "k":I
    .end local v26    # "$i$a$-filterIndexed-AmbienceKt$soundWindows$sounds$1":I
    :goto_6
    if-eqz v24, :cond_6

    invoke-interface {v15, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 55
    :cond_6
    nop

    .line 53
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v20    # "index$iv$iv":I
    .end local v25    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move/from16 v20, v23

    .end local v22    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_5

    .line 56
    .end local v23    # "index$iv$iv$iv":I
    .local v20, "index$iv$iv$iv":I
    :cond_7
    nop

    .line 57
    .end local v18    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEachIndexed":I
    .end local v20    # "index$iv$iv$iv":I
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$filterIndexedTo":I
    move-object v6, v15

    check-cast v6, Ljava/util/List;

    .line 50
    nop

    .line 13
    .end local v13    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$filterIndexed":I
    nop

    .line 14
    .local v6, "sounds":Ljava/util/List;
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_b

    .line 15
    add-int/lit8 v9, v8, 0x1

    invoke-static {v3, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    if-eqz v9, :cond_8

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    if-eqz v9, :cond_8

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    goto :goto_7

    :cond_8
    move-wide/from16 v13, p1

    :goto_7
    const/16 v9, 0x1388

    move-object v15, v3

    .end local v3    # "changes":Ljava/util/List;
    .local v15, "changes":Ljava/util/List;
    int-to-long v2, v9

    sub-long/2addr v13, v2

    .line 16
    .local v13, "limit":J
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    const/16 v9, 0x1f40

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    .end local v4    # "masks":Ljava/util/List;
    .local v16, "masks":Ljava/util/List;
    int-to-long v4, v9

    add-long/2addr v2, v4

    .line 17
    .local v2, "start":J
    :goto_8
    const/16 v4, 0x3a98

    int-to-long v4, v4

    add-long/2addr v4, v2

    cmp-long v4, v4, v13

    if-gtz v4, :cond_a

    .line 18
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    rem-int/2addr v4, v5

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 19
    .local v4, "name":Ljava/lang/String;
    const-string v5, "Rain"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    const/16 v5, 0x7d00

    goto :goto_9

    :cond_9
    const v5, 0xbb80

    :goto_9
    move-object v9, v6

    .end local v6    # "sounds":Ljava/util/List;
    .local v9, "sounds":Ljava/util/List;
    int-to-long v5, v5

    add-long/2addr v5, v2

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    .line 20
    .local v5, "end":J
    move-object v0, v1

    check-cast v0, Ljava/util/Collection;

    move/from16 v24, v7

    new-instance v7, Lcom/secrets_of_meditation/app/WindowSound;

    move-object/from16 v18, v7

    move-wide/from16 v19, v2

    move-wide/from16 v21, v5

    move-object/from16 v23, v4

    invoke-direct/range {v18 .. v23}, Lcom/secrets_of_meditation/app/WindowSound;-><init>(JJLjava/lang/String;)V

    invoke-interface {v0, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 21
    const v0, 0x9088

    move-wide/from16 v18, v2

    .end local v2    # "start":J
    .local v18, "start":J
    int-to-long v2, v0

    add-long/2addr v2, v5

    move-object/from16 v0, p4

    move-object v6, v9

    move/from16 v7, v24

    .end local v4    # "name":Ljava/lang/String;
    .end local v5    # "end":J
    .end local v18    # "start":J
    .restart local v2    # "start":J
    goto :goto_8

    .line 17
    .end local v9    # "sounds":Ljava/util/List;
    .restart local v6    # "sounds":Ljava/util/List;
    :cond_a
    move-wide/from16 v18, v2

    move-object v9, v6

    move/from16 v24, v7

    .end local v2    # "start":J
    .end local v6    # "sounds":Ljava/util/List;
    .restart local v9    # "sounds":Ljava/util/List;
    .restart local v18    # "start":J
    goto :goto_a

    .line 14
    .end local v9    # "sounds":Ljava/util/List;
    .end local v13    # "limit":J
    .end local v15    # "changes":Ljava/util/List;
    .end local v16    # "masks":Ljava/util/List;
    .end local v18    # "start":J
    .restart local v3    # "changes":Ljava/util/List;
    .local v4, "masks":Ljava/util/List;
    .restart local v6    # "sounds":Ljava/util/List;
    :cond_b
    move-object v15, v3

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-object v9, v6

    move/from16 v24, v7

    .end local v3    # "changes":Ljava/util/List;
    .end local v4    # "masks":Ljava/util/List;
    .end local v6    # "sounds":Ljava/util/List;
    .restart local v9    # "sounds":Ljava/util/List;
    .restart local v15    # "changes":Ljava/util/List;
    .restart local v16    # "masks":Ljava/util/List;
    goto :goto_a

    .line 11
    .end local v9    # "sounds":Ljava/util/List;
    .end local v12    # "mask":I
    .end local v15    # "changes":Ljava/util/List;
    .end local v16    # "masks":Ljava/util/List;
    .restart local v3    # "changes":Ljava/util/List;
    .restart local v4    # "masks":Ljava/util/List;
    :cond_c
    move-object v15, v3

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move/from16 v24, v7

    .line 9
    .end local v3    # "changes":Ljava/util/List;
    .end local v4    # "masks":Ljava/util/List;
    .end local v8    # "i":I
    .end local v10    # "stage":Ljava/util/Map$Entry;
    .end local v11    # "id":I
    .restart local v15    # "changes":Ljava/util/List;
    .restart local v16    # "masks":Ljava/util/List;
    :goto_a
    move-object/from16 v2, p0

    move-object/from16 v0, p4

    move-object v3, v15

    move-object/from16 v4, v16

    move-object/from16 v5, v17

    move/from16 v7, v24

    goto/16 :goto_0

    .line 24
    .end local v15    # "changes":Ljava/util/List;
    .end local v16    # "masks":Ljava/util/List;
    .restart local v3    # "changes":Ljava/util/List;
    .restart local v4    # "masks":Ljava/util/List;
    :cond_d
    return-object v1
.end method

.method public static final updatedNatureLevel(I)I
    .locals 2
    .param p0, "old"    # I

    .line 43
    packed-switch p0, :pswitch_data_0

    .line 46
    const/16 v0, 0x32

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    goto :goto_0

    .line 45
    :pswitch_0
    const/16 v0, 0x23

    goto :goto_0

    .line 44
    :pswitch_1
    const/4 v0, 0x0

    .line 47
    :goto_0
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
