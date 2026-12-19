.class public final synthetic Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Lcom/secrets_of_meditation/app/Main;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;->f$1:Lcom/secrets_of_meditation/app/Main;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/secrets_of_meditation/app/Main$Bridge$$ExternalSyntheticLambda2;->f$1:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v0, v1}, Lcom/secrets_of_meditation/app/Main$Bridge;->$r8$lambda$Z5MnxyoAsDvPrPVLCo77S45a-uM(Lorg/json/JSONObject;Lcom/secrets_of_meditation/app/Main;)V

    return-void
.end method
