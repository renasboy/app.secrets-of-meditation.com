.class public final Lcom/secrets_of_meditation/app/Main$onCreate$3;
.super Landroid/webkit/WebViewClient;
.source "Main.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/secrets_of_meditation/app/Main;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\n\u001a\u00020\u000bH\u0016"
    }
    d2 = {
        "com/secrets_of_meditation/app/Main$onCreate$3",
        "Landroid/webkit/WebViewClient;",
        "shouldOverrideUrlLoading",
        "",
        "v",
        "Landroid/webkit/WebView;",
        "r",
        "Landroid/webkit/WebResourceRequest;",
        "onPageFinished",
        "",
        "url",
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

    iput-object p1, p0, Lcom/secrets_of_meditation/app/Main$onCreate$3;->this$0:Lcom/secrets_of_meditation/app/Main;

    .line 66
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "url"    # Ljava/lang/String;

    const-string v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "url"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$onCreate$3;->this$0:Lcom/secrets_of_meditation/app/Main;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/secrets_of_meditation/app/Main;->access$setLast$p(Lcom/secrets_of_meditation/app/Main;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/secrets_of_meditation/app/Main$onCreate$3;->this$0:Lcom/secrets_of_meditation/app/Main;

    invoke-static {v0}, Lcom/secrets_of_meditation/app/Main;->access$sync(Lcom/secrets_of_meditation/app/Main;)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1
    .param p1, "v"    # Landroid/webkit/WebView;
    .param p2, "r"    # Landroid/webkit/WebResourceRequest;

    const-string v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "r"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    const/4 v0, 0x1

    return v0
.end method
