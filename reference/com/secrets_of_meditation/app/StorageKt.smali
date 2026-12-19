.class public final Lcom/secrets_of_meditation/app/StorageKt;
.super Ljava/lang/Object;
.source "Storage.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStorage.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Storage.kt\ncom/secrets_of_meditation/app/StorageKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,61:1\n774#2:62\n865#2,2:63\n1557#2:65\n1628#2,2:66\n1630#2:69\n774#2:70\n865#2,2:71\n1557#2:73\n1628#2,3:74\n1053#2:77\n1#3:68\n*S KotlinDebug\n*F\n+ 1 Storage.kt\ncom/secrets_of_meditation/app/StorageKt\n*L\n21#1:62\n21#1:63,2\n21#1:65\n21#1:66,2\n21#1:69\n25#1:70\n25#1:71,2\n25#1:73\n25#1:74,3\n28#1:77\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u001a\u0010\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0006\u001a\u0010\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0001*\u00020\u0006\u001a\u0012\u0010\t\u001a\u00020\n*\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u0008\u001a\u0012\u0010\u000c\u001a\u00020\n*\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u0008\"\u0017\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "builtIns",
        "",
        "Lcom/secrets_of_meditation/app/Preset;",
        "getBuiltIns",
        "()Ljava/util/List;",
        "presets",
        "Landroid/content/Context;",
        "reminders",
        "Lcom/secrets_of_meditation/app/Reminder;",
        "store",
        "",
        "r",
        "schedule"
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
.field private static final builtIns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Preset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 20
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/secrets_of_meditation/app/Preset;

    new-instance v14, Lcom/secrets_of_meditation/app/Preset;

    new-instance v8, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v6, 0xf

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v12, 0x3c0

    const/4 v13, 0x0

    const-string v2, "full"

    const-string v3, "Complete"

    const/16 v4, 0x1e

    const/4 v5, 0x1

    const/4 v7, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    move-object v1, v14

    move-object v6, v8

    move v8, v9

    move v9, v10

    move-object v10, v11

    move v11, v15

    invoke-direct/range {v1 .. v13}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v1, 0x0

    aput-object v14, v0, v1

    new-instance v1, Lcom/secrets_of_meditation/app/Preset;

    new-instance v20, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v7, 0xd

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x69

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v2, v20

    invoke-direct/range {v2 .. v8}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v26, 0x3c0

    const/16 v27, 0x0

    const-string v16, "short"

    const-string v17, "Breath and stillness"

    const/16 v18, 0xf

    const/16 v19, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v15, v1

    invoke-direct/range {v15 .. v27}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/secrets_of_meditation/app/Preset;

    new-instance v9, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v4, 0x4d

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v14, 0x3e0

    const/4 v15, 0x0

    const-string v4, "body"

    const-string v5, "Body and breath"

    const/16 v6, 0xf

    const/4 v7, 0x1

    const/4 v2, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v3, v1

    move-object v8, v9

    move v9, v2

    invoke-direct/range {v3 .. v15}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/secrets_of_meditation/app/Preset;

    new-instance v9, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v7, 0xd

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/16 v4, 0x69

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v14, 0x3c0

    const-string v4, "mind"

    const-string v5, "Breath and mind"

    const/16 v6, 0x1e

    const/4 v7, 0x1

    const/4 v2, 0x1

    move-object v3, v1

    move-object v8, v9

    move v9, v2

    invoke-direct/range {v3 .. v15}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/secrets_of_meditation/app/Preset;

    new-instance v9, Lcom/secrets_of_meditation/app/Recipe;

    const/16 v7, 0xf

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/secrets_of_meditation/app/Recipe;-><init>(Ljava/lang/String;IILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/16 v14, 0x3e0

    const-string v4, "silent"

    const-string v5, "Quiet hour"

    const/16 v6, 0x3c

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move-object v8, v9

    move v9, v2

    invoke-direct/range {v3 .. v15}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/secrets_of_meditation/app/StorageKt;->builtIns:Ljava/util/List;

    return-void
.end method

.method public static final getBuiltIns()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Preset;",
            ">;"
        }
    .end annotation

    .line 20
    sget-object v0, Lcom/secrets_of_meditation/app/StorageKt;->builtIns:Ljava/util/List;

    return-object v0
.end method

.method public static final presets(Landroid/content/Context;)Ljava/util/List;
    .locals 24
    .param p0, "$this$presets"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Preset;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-static/range {p0 .. p0}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 62
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 63
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Ljava/lang/String;

    .local v9, "it":Ljava/lang/String;
    const/4 v10, 0x0

    .line 21
    .local v10, "$i$a$-filter-StorageKt$presets$1":I
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v11, 0x2

    const/4 v12, 0x0

    const-string v13, "custom."

    invoke-static {v9, v13, v8, v11, v12}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    .line 63
    .end local v9    # "it":Ljava/lang/String;
    .end local v10    # "$i$a$-filter-StorageKt$presets$1":I
    if-eqz v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 64
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 62
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 21
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->sortedDescending(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 65
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 66
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 67
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v7

    check-cast v15, Ljava/lang/String;

    .local v15, "k":Ljava/lang/String;
    const/16 v20, 0x0

    .line 22
    .local v20, "$i$a$-map-StorageKt$presets$2":I
    new-instance v9, Lorg/json/JSONObject;

    invoke-static/range {p0 .. p0}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v10

    const-string v11, "{}"

    invoke-interface {v10, v15, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v14, v9

    .line 23
    .local v14, "j":Lorg/json/JSONObject;
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v9, "name"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v9, "getString(...)"

    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "duration"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const/16 v10, 0xf

    const/16 v12, 0xb4

    invoke-static {v9, v10, v12}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v12

    const-string v9, "guided"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    sget-object v9, Lcom/secrets_of_meditation/app/Recipe;->Companion:Lcom/secrets_of_meditation/app/Recipe$Companion;

    const-string v10, "recipe"

    invoke-virtual {v14, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/secrets_of_meditation/app/Recipe$Companion;->read(Ljava/lang/String;)Lcom/secrets_of_meditation/app/Recipe;

    move-result-object v16

    const-string v9, "chant"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    const-string v9, "mind"

    invoke-virtual {v14, v9}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v18

    const-string v9, "interval"

    invoke-virtual {v14, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 68
    nop

    .local v9, "it":I
    const/4 v10, 0x0

    .line 23
    .local v10, "$i$a$-let-StorageKt$presets$2$1":I
    if-lez v9, :cond_2

    const/4 v8, 0x5

    move-object/from16 v21, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .local v21, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v0, 0x3c

    invoke-static {v9, v8, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    goto :goto_2

    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_2
    move-object/from16 v21, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v21    # "$this$map$iv":Ljava/lang/Iterable;
    move v0, v9

    .end local v9    # "it":I
    .end local v10    # "$i$a$-let-StorageKt$presets$2$1":I
    :goto_2
    const-string v8, "bgParts"

    const-string v9, ""

    invoke-virtual {v14, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "optString(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "bg"

    const/4 v10, -0x1

    invoke-virtual {v14, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v19

    new-instance v10, Lcom/secrets_of_meditation/app/Preset;

    move-object v9, v10

    move-object v1, v10

    move-object v10, v15

    move-object/from16 v22, v14

    .end local v14    # "j":Lorg/json/JSONObject;
    .local v22, "j":Lorg/json/JSONObject;
    move-object/from16 v14, v16

    move-object/from16 v23, v15

    .end local v15    # "k":Ljava/lang/String;
    .local v23, "k":Ljava/lang/String;
    move/from16 v15, v17

    move/from16 v16, v18

    move/from16 v17, v0

    move-object/from16 v18, v8

    invoke-direct/range {v9 .. v19}, Lcom/secrets_of_meditation/app/Preset;-><init>(Ljava/lang/String;Ljava/lang/String;IZLcom/secrets_of_meditation/app/Recipe;IZILjava/lang/String;I)V

    .line 67
    .end local v20    # "$i$a$-map-StorageKt$presets$2":I
    .end local v22    # "j":Lorg/json/JSONObject;
    .end local v23    # "k":Ljava/lang/String;
    invoke-interface {v3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x0

    move-object/from16 v1, p0

    move-object/from16 v0, v21

    goto/16 :goto_1

    .line 69
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v21, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    .restart local v21    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 65
    nop

    .end local v2    # "$i$f$map":I
    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/util/Collection;

    .line 24
    sget-object v1, Lcom/secrets_of_meditation/app/StorageKt;->builtIns:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .line 21
    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 24
    return-object v0
.end method

.method public static final reminders(Landroid/content/Context;)Ljava/util/List;
    .locals 20
    .param p0, "$this$reminders"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/secrets_of_meditation/app/Reminder;",
            ">;"
        }
    .end annotation

    const-string v0, "<this>"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-static/range {p0 .. p0}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 70
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 71
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x2

    const/4 v9, 0x0

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v7

    check-cast v10, Ljava/lang/String;

    .local v10, "it":Ljava/lang/String;
    const/4 v11, 0x0

    .line 25
    .local v11, "$i$a$-filter-StorageKt$reminders$1":I
    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v12, "alarm."

    const/4 v13, 0x0

    invoke-static {v10, v12, v13, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    .line 71
    .end local v10    # "it":Ljava/lang/String;
    .end local v11    # "$i$a$-filter-StorageKt$reminders$1":I
    if-eqz v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 72
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 70
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 25
    move-object v0, v3

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 73
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 74
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 75
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v10, v7

    check-cast v10, Ljava/lang/String;

    .local v10, "k":Ljava/lang/String;
    const/4 v11, 0x0

    .line 26
    .local v11, "$i$a$-map-StorageKt$reminders$2":I
    new-instance v12, Lorg/json/JSONObject;

    invoke-static/range {p0 .. p0}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v13

    const-string v14, "{}"

    invoke-interface {v13, v10, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 27
    .local v12, "j":Lorg/json/JSONObject;
    new-instance v15, Lcom/secrets_of_meditation/app/Reminder;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v13, 0x2e

    invoke-static {v10, v13, v9, v8, v9}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    const-string v13, "days"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v13, "minute"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    const-string v13, "lead"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    const-string v13, "preset"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v8, "getString(...)"

    invoke-static {v13, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "enabled"

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v19

    move-object v8, v13

    move-object v13, v15

    move-object v9, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v8

    invoke-direct/range {v13 .. v19}, Lcom/secrets_of_meditation/app/Reminder;-><init>(IIIILjava/lang/String;Z)V

    .line 75
    .end local v10    # "k":Ljava/lang/String;
    .end local v11    # "$i$a$-map-StorageKt$reminders$2":I
    .end local v12    # "j":Lorg/json/JSONObject;
    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x2

    const/4 v9, 0x0

    goto :goto_1

    .line 76
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 73
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    check-cast v3, Ljava/lang/Iterable;

    .line 28
    move-object v0, v3

    .local v0, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 77
    .local v2, "$i$f$sortedBy":I
    new-instance v3, Lcom/secrets_of_meditation/app/StorageKt$reminders$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/secrets_of_meditation/app/StorageKt$reminders$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 28
    .end local v0    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedBy":I
    return-object v0
.end method

.method public static final schedule(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V
    .locals 6
    .param p0, "$this$schedule"    # Landroid/content/Context;
    .param p1, "r"    # Lcom/secrets_of_meditation/app/Reminder;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "r"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    const-class v0, Landroid/app/AlarmManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 36
    .local v0, "am":Landroid/app/AlarmManager;
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/secrets_of_meditation/app/ReminderReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "practice.notify"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "alarmId"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "putExtra(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v2

    const/high16 v3, 0xc000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 38
    .local v2, "pending":Landroid/app/PendingIntent;
    invoke-virtual {v0, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 39
    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Ljava/time/ZonedDateTime;->now()Ljava/time/ZonedDateTime;

    move-result-object v3

    const-string v4, "now(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/secrets_of_meditation/app/Reminder;->next(Ljava/time/ZonedDateTime;)Ljava/time/ZonedDateTime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v3

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 40
    :cond_0
    return-void
.end method

.method public static final store(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V
    .locals 5
    .param p0, "$this$store"    # Landroid/content/Context;
    .param p1, "r"    # Lcom/secrets_of_meditation/app/Reminder;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "r"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-static {p0}, Lcom/secrets_of_meditation/app/PracticeKt;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "alarm."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "days"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getDays()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "minute"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getMinute()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    .line 31
    const-string v3, "lead"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getLead()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "preset"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getPreset()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "enabled"

    invoke-virtual {p1}, Lcom/secrets_of_meditation/app/Reminder;->getEnabled()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    .line 30
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 31
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 32
    invoke-static {p0, p1}, Lcom/secrets_of_meditation/app/StorageKt;->schedule(Landroid/content/Context;Lcom/secrets_of_meditation/app/Reminder;)V

    .line 33
    return-void
.end method
