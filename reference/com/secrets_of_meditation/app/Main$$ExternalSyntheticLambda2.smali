.class public final synthetic Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic f$0:Lcom/secrets_of_meditation/app/Main;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/secrets_of_meditation/app/Main;ZLjava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$0:Lcom/secrets_of_meditation/app/Main;

    iput-boolean p2, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$1:Z

    iput-object p3, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$0:Lcom/secrets_of_meditation/app/Main;

    iget-boolean v1, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$1:Z

    iget-object v2, p0, Lcom/secrets_of_meditation/app/Main$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/secrets_of_meditation/app/Main;->$r8$lambda$URrSPvYCeqzpYWVI3ZtTnbFVoxc(Lcom/secrets_of_meditation/app/Main;ZLjava/lang/String;Landroid/media/MediaPlayer;)V

    return-void
.end method
