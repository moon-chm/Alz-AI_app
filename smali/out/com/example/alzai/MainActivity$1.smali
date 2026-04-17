.class Lcom/example/alzai/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/alzai/MainActivity;->uploadImage(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/alzai/MainActivity;


# direct methods
.method constructor <init>(Lcom/example/alzai/MainActivity;)V
    .registers 2
    .param p1, "this$0"    # Lcom/example/alzai/MainActivity;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onFailure$0$com-example-alzai-MainActivity$1()V
    .registers 4

    .line 180
    iget-object v0, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    const-string v1, "Upload Failed"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onResponse$1$com-example-alzai-MainActivity$1()V
    .registers 4

    .line 187
    iget-object v0, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    const-string v1, "Upload Successful"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 188
    iget-object v0, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    invoke-static {v0}, Lcom/example/alzai/MainActivity;->-$$Nest$mresetFields(Lcom/example/alzai/MainActivity;)V

    .line 189
    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 5
    .param p1, "call"    # Lokhttp3/Call;
    .param p2, "e"    # Ljava/io/IOException;

    .line 180
    iget-object v0, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    new-instance v1, Lcom/example/alzai/MainActivity$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/example/alzai/MainActivity$1$$ExternalSyntheticLambda0;-><init>(Lcom/example/alzai/MainActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/example/alzai/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 181
    const-string v0, "Upload"

    const-string v1, "Upload failed"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 5
    .param p1, "call"    # Lokhttp3/Call;
    .param p2, "response"    # Lokhttp3/Response;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/example/alzai/MainActivity$1;->this$0:Lcom/example/alzai/MainActivity;

    new-instance v1, Lcom/example/alzai/MainActivity$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/example/alzai/MainActivity$1$$ExternalSyntheticLambda1;-><init>(Lcom/example/alzai/MainActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/example/alzai/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Response: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Upload"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    return-void
.end method
