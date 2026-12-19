.class public final Lcom/secrets_of_meditation/app/Practice$Companion;
.super Ljava/lang/Object;
.source "Practice.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/secrets_of_meditation/app/Practice;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\"\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008"
    }
    d2 = {
        "Lcom/secrets_of_meditation/app/Practice$Companion;",
        "",
        "<init>",
        "()V",
        "value",
        "Lcom/secrets_of_meditation/app/Practice;",
        "live",
        "getLive",
        "()Lcom/secrets_of_meditation/app/Practice;"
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

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/secrets_of_meditation/app/Practice$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLive()Lcom/secrets_of_meditation/app/Practice;
    .locals 1

    .line 14
    invoke-static {}, Lcom/secrets_of_meditation/app/Practice;->access$getLive$cp()Lcom/secrets_of_meditation/app/Practice;

    move-result-object v0

    return-object v0
.end method
