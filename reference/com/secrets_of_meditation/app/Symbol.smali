.class public final Lcom/secrets_of_meditation/app/Symbol;
.super Landroid/graphics/drawable/Drawable;
.source "Symbols.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0003H\u0016J\u0012\u0010\u0010\u001a\u00020\u000b2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0016J\u0008\u0010\u0013\u001a\u00020\u0003H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Symbol;",
        "Landroid/graphics/drawable/Drawable;",
        "index",
        "",
        "color",
        "size",
        "<init>",
        "(III)V",
        "pen",
        "Landroid/graphics/Paint;",
        "draw",
        "",
        "c",
        "Landroid/graphics/Canvas;",
        "setAlpha",
        "alpha",
        "setColorFilter",
        "filter",
        "Landroid/graphics/ColorFilter;",
        "getOpacity"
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
.field private final index:I

.field private final pen:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(III)V
    .locals 4
    .param p1, "index"    # I
    .param p2, "color"    # I
    .param p3, "size"    # I

    .line 8
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Lcom/secrets_of_meditation/app/Symbol;->index:I

    .line 9
    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, p3, p3}, Lcom/secrets_of_meditation/app/Symbol;->setBounds(IIII)V

    .line 10
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    move-object v1, v0

    .local v1, "$this$pen_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 11
    .local v2, "$i$a$-apply-Symbol$pen$1":I
    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 12
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 13
    nop

    .line 10
    .end local v1    # "$this$pen_u24lambda_u240":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-Symbol$pen$1":I
    iput-object v0, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    .line 8
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14
    .param p1, "c"    # Landroid/graphics/Canvas;

    const-string v0, "c"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 16
    .local v0, "saved":I
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Symbol;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Symbol;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 17
    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Symbol;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42000000    # 32.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/secrets_of_meditation/app/Symbol;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 18
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 19
    iget v1, p0, Lcom/secrets_of_meditation/app/Symbol;->index:I

    .line 20
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    if-ltz v1, :cond_0

    if-ge v1, v4, :cond_0

    move v2, v3

    :cond_0
    const/high16 v5, 0x41800000    # 16.0f

    if-eqz v2, :cond_1

    .line 21
    const/high16 v1, 0x41600000    # 14.0f

    iget-object v2, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v5, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 22
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 23
    iget v1, p0, Lcom/secrets_of_meditation/app/Symbol;->index:I

    add-int/2addr v1, v3

    int-to-float v1, v1

    const/high16 v2, 0x42b40000    # 90.0f

    mul-float v9, v1, v2

    const/4 v10, 0x1

    iget-object v11, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v6, 0x41f00000    # 30.0f

    const/high16 v7, 0x41f00000    # 30.0f

    const/high16 v8, -0x3d4c0000    # -90.0f

    move-object v3, p1

    invoke-virtual/range {v3 .. v11}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 25
    :cond_1
    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v6, 0x41d00000    # 26.0f

    if-ne v1, v4, :cond_2

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    move-object v4, v1

    .local v4, "$this$draw_u24lambda_u241":Landroid/graphics/Path;
    const/4 v5, 0x0

    .line 26
    .local v5, "$i$a$-apply-Symbol$draw$1":I
    const/high16 v7, 0x40800000    # 4.0f

    const/high16 v8, 0x41e00000    # 28.0f

    invoke-virtual {v4, v7, v8}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v9, 0x40c00000    # 6.0f

    const/high16 v10, 0x41a80000    # 21.0f

    invoke-virtual {v4, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v9, 0x41b80000    # 23.0f

    invoke-virtual {v4, v9, v7}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {v4, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 27
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v4, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x41c80000    # 25.0f

    invoke-virtual {v4, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 28
    nop

    .line 25
    .end local v4    # "$this$draw_u24lambda_u241":Landroid/graphics/Path;
    .end local v5    # "$i$a$-apply-Symbol$draw$1":I
    nop

    .line 28
    iget-object v2, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    .line 25
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 29
    :cond_2
    const/4 v7, 0x5

    if-ne v1, v7, :cond_3

    .line 30
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v5, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 31
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v10, 0x1

    iget-object v11, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v6, 0x41e00000    # 28.0f

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v8, 0x42b40000    # 90.0f

    const/high16 v9, 0x43340000    # 180.0f

    move-object v3, p1

    invoke-virtual/range {v3 .. v11}, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V

    goto/16 :goto_1

    .line 33
    :cond_3
    const/4 v2, 0x6

    if-ne v1, v2, :cond_4

    .line 34
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 35
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    move-object v2, v1

    .local v2, "$this$draw_u24lambda_u242":Landroid/graphics/Path;
    const/4 v3, 0x0

    .line 36
    .local v3, "$i$a$-apply-Symbol$draw$2":I
    const/high16 v4, 0x41700000    # 15.0f

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v2, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v12, 0x41800000    # 16.0f

    const/high16 v13, 0x41e80000    # 29.0f

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v9, 0x40a00000    # 5.0f

    const/4 v10, 0x0

    const/high16 v11, 0x41e00000    # 28.0f

    move-object v7, v2

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 37
    const/high16 v4, 0x41980000    # 19.0f

    const/high16 v5, 0x41e80000    # 29.0f

    invoke-virtual {v2, v6, v5, v5, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v12, 0x41700000    # 15.0f

    const/high16 v13, 0x40400000    # 3.0f

    const/high16 v8, 0x41980000    # 19.0f

    const/high16 v9, 0x41b80000    # 23.0f

    const/high16 v10, 0x41300000    # 11.0f

    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 38
    nop

    .line 35
    .end local v2    # "$this$draw_u24lambda_u242":Landroid/graphics/Path;
    .end local v3    # "$i$a$-apply-Symbol$draw$2":I
    nop

    .line 38
    iget-object v2, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    .line 35
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_1

    .line 40
    :cond_4
    const/4 v2, 0x7

    if-ne v1, v2, :cond_5

    .line 41
    iget-object v1, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v5, v3, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 42
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    const/16 v2, 0x8

    if-ge v1, v2, :cond_5

    .line 43
    int-to-double v2, v1

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v5

    int-to-double v7, v4

    div-double/2addr v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    .local v2, "x":F
    int-to-double v9, v1

    mul-double/2addr v9, v5

    div-double/2addr v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    .line 44
    .local v3, "y":F
    const/16 v5, 0x10

    int-to-float v5, v5

    const/16 v6, 0xb

    int-to-float v6, v6

    mul-float v7, v6, v2

    add-float v9, v5, v7

    mul-float/2addr v6, v3

    add-float v10, v5, v6

    const/16 v6, 0xe

    int-to-float v6, v6

    mul-float v7, v6, v2

    add-float v11, v5, v7

    mul-float/2addr v6, v3

    add-float v12, v5, v6

    iget-object v13, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 42
    .end local v2    # "x":F
    .end local v3    # "y":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 48
    .end local v1    # "i":I
    :cond_5
    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 49
    return-void
.end method

.method public getOpacity()I
    .locals 1

    .line 52
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1
    .param p1, "alpha"    # I

    .line 50
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1
    .param p1, "filter"    # Landroid/graphics/ColorFilter;

    .line 51
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Symbol;->pen:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
