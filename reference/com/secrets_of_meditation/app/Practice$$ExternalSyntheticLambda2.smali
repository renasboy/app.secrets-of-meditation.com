.class public final synthetic Lcom/secrets_of_meditation/app/Practice$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/secrets_of_meditation/app/Practice;


# direct methods
.method public synthetic constructor <init>(Lcom/secrets_of_meditation/app/Practice;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Practice$$ExternalSyntheticLambda2;->f$0:Lcom/secrets_of_meditation/app/Practice;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Practice$$ExternalSyntheticLambda2;->f$0:Lcom/secrets_of_meditation/app/Practice;

    invoke-static {v0}, Lcom/secrets_of_meditation/app/Practice;->$r8$lambda$DWYGOG19emIDJkcmqPcrVY2OZc4(Lcom/secrets_of_meditation/app/Practice;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    return-object v0
.end method
