.class public final Lcom/secrets_of_meditation/app/Main$pulse$1;
.super Ljava/lang/Object;
.source "Main.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/secrets_of_meditation/app/Main;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016"
    }
    d2 = {
        "com/secrets_of_meditation/app/Main$pulse$1",
        "Ljava/lang/Runnable;",
        "run",
        ""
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
.field final synthetic this$0:Lcom/secrets_of_meditation/app/Main;


# direct methods
.method constructor <init>(Lcom/secrets_of_meditation/app/Main;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/secrets_of_meditation/app/Main;

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Main$pulse$1;->this$0:Lcom/secrets_of_meditation/app/Main;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 87
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$pulse$1;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v0}, Lcom/secrets_of_meditation/app/Main;->access$sync(Lcom/secrets_of_meditation/app/Main;)V

    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$pulse$1;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v0}, Lcom/secrets_of_meditation/app/Main;->access$getHandler$p(Lcom/secrets_of_meditation/app/Main;)Landroid/os/Handler;

    move-result-object v0

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
