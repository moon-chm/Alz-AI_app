.class public final Lokhttp3/internal/cache2/Relay$RelaySource;
.super Ljava/lang/Object;
.source "Relay.kt"

# interfaces
.implements Lokio/Source;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/internal/cache2/Relay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "RelaySource"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRelay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Relay.kt\nokhttp3/internal/cache2/Relay$RelaySource\n+ 2 Util.kt\nokhttp3/internal/Util\n*L\n1#1,356:1\n563#2:357\n*E\n*S KotlinDebug\n*F\n+ 1 Relay.kt\nokhttp3/internal/cache2/Relay$RelaySource\n*L\n267#1:357\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0080\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lokhttp3/internal/cache2/Relay$RelaySource;",
        "Lokio/Source;",
        "(Lokhttp3/internal/cache2/Relay;)V",
        "fileOperator",
        "Lokhttp3/internal/cache2/FileOperator;",
        "sourcePos",
        "",
        "timeout",
        "Lokio/Timeout;",
        "close",
        "",
        "read",
        "sink",
        "Lokio/Buffer;",
        "byteCount",
        "okhttp"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# instance fields
.field private fileOperator:Lokhttp3/internal/cache2/FileOperator;

.field private sourcePos:J

.field final synthetic this$0:Lokhttp3/internal/cache2/Relay;

.field private final timeout:Lokio/Timeout;


# direct methods
.method public constructor <init>(Lokhttp3/internal/cache2/Relay;)V
    .registers 5
    .param p1, "this$0"    # Lokhttp3/internal/cache2/Relay;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    new-instance v0, Lokio/Timeout;

    invoke-direct {v0}, Lokio/Timeout;-><init>()V

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lokio/Timeout;

    .line 160
    new-instance v0, Lokhttp3/internal/cache2/FileOperator;

    invoke-virtual {p1}, Lokhttp3/internal/cache2/Relay;->getFile()Ljava/io/RandomAccessFile;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    const-string v2, "file!!.channel"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lokhttp3/internal/cache2/FileOperator;-><init>(Ljava/nio/channels/FileChannel;)V

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    return-void
.end method


# virtual methods
.method public close()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    iget-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    if-nez v0, :cond_5

    return-void

    .line 277
    :cond_5
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Lokhttp3/internal/cache2/FileOperator;

    iput-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    .line 279
    move-object v1, v0

    check-cast v1, Ljava/io/RandomAccessFile;

    .line 280
    .local v1, "fileToClose":Ljava/lang/Object;
    iget-object v2, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v2

    const/4 v3, 0x0

    .line 281
    .local v3, "$i$a$-synchronized-Relay$RelaySource$close$1":I
    :try_start_12
    iget-object v4, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getSourceCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v4, v5}, Lokhttp3/internal/cache2/Relay;->setSourceCount(I)V

    .line 282
    iget-object v4, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getSourceCount()I

    move-result v4

    if-nez v4, :cond_34

    .line 283
    iget-object v4, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getFile()Ljava/io/RandomAccessFile;

    move-result-object v4

    move-object v1, v4

    .line 284
    iget-object v4, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    move-object v5, v0

    check-cast v5, Ljava/io/RandomAccessFile;

    invoke-virtual {v4, v0}, Lokhttp3/internal/cache2/Relay;->setFile(Ljava/io/RandomAccessFile;)V

    .line 286
    .end local v3    # "$i$a$-synchronized-Relay$RelaySource$close$1":I
    :cond_34
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_36
    .catchall {:try_start_12 .. :try_end_36} :catchall_40

    .line 280
    monitor-exit v2

    .line 288
    if-eqz v1, :cond_3f

    move-object v0, v1

    check-cast v0, Ljava/io/Closeable;

    invoke-static {v0}, Lokhttp3/internal/Util;->closeQuietly(Ljava/io/Closeable;)V

    .line 289
    :cond_3f
    return-void

    .line 280
    :catchall_40
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public read(Lokio/Buffer;J)J
    .registers 28
    .param p1, "sink"    # Lokio/Buffer;
    .param p2, "byteCount"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v2, p2

    const-string/jumbo v0, "sink"

    move-object/from16 v10, p1

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    const/4 v4, 0x1

    if-eqz v0, :cond_13

    move v0, v4

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    if-eqz v0, :cond_1f6

    .line 190
    iget-object v11, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v11

    const/4 v0, 0x0

    .line 192
    .local v0, "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    :goto_1a
    nop

    .line 193
    :try_start_1b
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v5

    .line 194
    .local v5, "upstreamPos":J
    iget-wide v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    cmp-long v7, v7, v5

    const/4 v8, 0x2

    const-wide/16 v12, -0x1

    if-eqz v7, :cond_6a

    .line 210
    .end local v5    # "upstreamPos":J
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    iget-object v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v6}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v6

    invoke-virtual {v6}, Lokio/Buffer;->size()J

    move-result-wide v6

    sub-long v14, v4, v6

    .line 213
    .local v14, "bufferPos":J
    iget-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    cmp-long v4, v4, v14

    if-gez v4, :cond_44

    .line 214
    move v4, v8

    goto :goto_8e

    .line 218
    :cond_44
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    iget-wide v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-wide v12, v4

    .line 219
    .local v12, "bytesToRead":J
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v4

    iget-wide v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long v6, v5, v14

    move-object/from16 v5, p1

    move-wide v8, v12

    invoke-virtual/range {v4 .. v9}, Lokio/Buffer;->copyTo(Lokio/Buffer;JJ)Lokio/Buffer;

    .line 220
    iget-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v4, v12

    iput-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J
    :try_end_67
    .catchall {:try_start_1b .. :try_end_67} :catchall_1f3

    .line 221
    nop

    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    .end local v12    # "bytesToRead":J
    .end local v14    # "bufferPos":J
    monitor-exit v11

    return-wide v12

    .line 197
    .restart local v0    # "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    .restart local v5    # "upstreamPos":J
    :cond_6a
    :try_start_6a
    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getComplete()Z

    move-result v7
    :try_end_70
    .catchall {:try_start_6a .. :try_end_70} :catchall_1f3

    if-eqz v7, :cond_74

    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    .end local v5    # "upstreamPos":J
    monitor-exit v11

    return-wide v12

    .line 200
    .restart local v0    # "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    .restart local v5    # "upstreamPos":J
    :cond_74
    :try_start_74
    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v7}, Lokhttp3/internal/cache2/Relay;->getUpstreamReader()Ljava/lang/Thread;

    move-result-object v7

    if-eqz v7, :cond_84

    .line 201
    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lokio/Timeout;

    iget-object v8, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v7, v8}, Lokio/Timeout;->waitUntilNotified(Ljava/lang/Object;)V

    .line 202
    goto :goto_1a

    .line 206
    :cond_84
    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v7, v9}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V
    :try_end_8d
    .catchall {:try_start_74 .. :try_end_8d} :catchall_1f3

    .line 207
    nop

    .line 190
    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$source$1":I
    .end local v5    # "upstreamPos":J
    :goto_8e
    monitor-exit v11

    move v11, v4

    .line 225
    .local v11, "source":I
    const-wide/16 v14, 0x20

    if-ne v11, v8, :cond_b5

    .line 226
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    iget-wide v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    .line 227
    .restart local v12    # "bytesToRead":J
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-wide v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v5, v14

    move-object/from16 v7, p1

    move-wide v8, v12

    invoke-virtual/range {v4 .. v9}, Lokhttp3/internal/cache2/FileOperator;->read(JLokio/Buffer;J)V

    .line 228
    iget-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v4, v12

    iput-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    .line 229
    return-wide v12

    .line 234
    .end local v12    # "bytesToRead":J
    :cond_b5
    nop

    .line 235
    const/4 v8, 0x0

    :try_start_b7
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstream()Lokio/Source;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lokio/Buffer;

    move-result-object v4

    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v5

    invoke-interface {v0, v4, v5, v6}, Lokio/Source;->read(Lokio/Buffer;J)J

    move-result-wide v4

    move-wide v6, v4

    .line 238
    .local v6, "upstreamBytesRead":J
    cmp-long v0, v6, v12

    if-nez v0, :cond_108

    .line 239
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Lokhttp3/internal/cache2/Relay;->commit(J)V
    :try_end_e0
    .catchall {:try_start_b7 .. :try_end_e0} :catchall_1ca

    .line 240
    nop

    .line 265
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v4

    const/4 v0, 0x0

    .line 266
    .local v0, "$i$a$-synchronized-Relay$RelaySource$read$2":I
    :try_start_e5
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    move-object v9, v8

    check-cast v9, Ljava/lang/Thread;

    invoke-virtual {v5, v8}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    .line 267
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    .local v5, "$this$notifyAll$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 357
    .local v8, "$i$f$notifyAll":I
    if-eqz v5, :cond_fd

    move-object v9, v5

    check-cast v9, Ljava/lang/Object;

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 268
    .end local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .end local v8    # "$i$f$notifyAll":I
    nop

    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_fb
    .catchall {:try_start_e5 .. :try_end_fb} :catchall_105

    .line 265
    monitor-exit v4

    .line 240
    return-wide v12

    .line 357
    .restart local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    .restart local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .restart local v8    # "$i$f$notifyAll":I
    :cond_fd
    :try_start_fd
    new-instance v9, Ljava/lang/NullPointerException;

    const-string v12, "null cannot be cast to non-null type java.lang.Object"

    invoke-direct {v9, v12}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .end local v6    # "upstreamBytesRead":J
    .end local v11    # "source":I
    .end local p1    # "sink":Lokio/Buffer;
    .end local p2    # "byteCount":J
    throw v9
    :try_end_105
    .catchall {:try_start_fd .. :try_end_105} :catchall_105

    .line 265
    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    .end local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .end local v8    # "$i$f$notifyAll":I
    .restart local v6    # "upstreamBytesRead":J
    .restart local v11    # "source":I
    .restart local p1    # "sink":Lokio/Buffer;
    .restart local p2    # "byteCount":J
    :catchall_105
    move-exception v0

    monitor-exit v4

    throw v0

    .line 244
    :cond_108
    :try_start_108
    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-wide v12, v4

    .line 245
    .local v12, "bytesRead":J
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v0}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lokio/Buffer;

    move-result-object v4
    :try_end_113
    .catchall {:try_start_108 .. :try_end_113} :catchall_1ca

    const-wide/16 v16, 0x0

    move-object/from16 v5, p1

    move-wide/from16 v22, v6

    .end local v6    # "upstreamBytesRead":J
    .local v22, "upstreamBytesRead":J
    move-wide/from16 v6, v16

    move-wide v8, v12

    :try_start_11c
    invoke-virtual/range {v4 .. v9}, Lokio/Buffer;->copyTo(Lokio/Buffer;JJ)Lokio/Buffer;

    .line 246
    iget-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    add-long/2addr v4, v12

    iput-wide v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->sourcePos:J

    .line 249
    iget-object v0, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->fileOperator:Lokhttp3/internal/cache2/FileOperator;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 250
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v4

    add-long v17, v4, v14

    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v4}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lokio/Buffer;

    move-result-object v4

    invoke-virtual {v4}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object v19

    .line 249
    move-object/from16 v16, v0

    move-wide/from16 v20, v22

    invoke-virtual/range {v16 .. v21}, Lokhttp3/internal/cache2/FileOperator;->write(JLokio/Buffer;J)V

    .line 252
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v4
    :try_end_145
    .catchall {:try_start_11c .. :try_end_145} :catchall_1c7

    const/4 v0, 0x0

    .line 254
    .local v0, "$i$a$-synchronized-Relay$RelaySource$read$1":I
    :try_start_146
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v5

    iget-object v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v6}, Lokhttp3/internal/cache2/Relay;->getUpstreamBuffer()Lokio/Buffer;

    move-result-object v6
    :try_end_152
    .catchall {:try_start_146 .. :try_end_152} :catchall_1bf

    move-wide/from16 v7, v22

    .end local v22    # "upstreamBytesRead":J
    .local v7, "upstreamBytesRead":J
    :try_start_154
    invoke-virtual {v5, v6, v7, v8}, Lokio/Buffer;->write(Lokio/Buffer;J)V

    .line 255
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v5

    invoke-virtual {v5}, Lokio/Buffer;->size()J

    move-result-wide v5

    iget-object v9, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v9}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v14

    cmp-long v5, v5, v14

    if-lez v5, :cond_186

    .line 256
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v5

    iget-object v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v6}, Lokhttp3/internal/cache2/Relay;->getBuffer()Lokio/Buffer;

    move-result-object v6

    invoke-virtual {v6}, Lokio/Buffer;->size()J

    move-result-wide v14

    iget-object v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v6}, Lokhttp3/internal/cache2/Relay;->getBufferMaxSize()J

    move-result-wide v16

    sub-long v14, v14, v16

    invoke-virtual {v5, v14, v15}, Lokio/Buffer;->skip(J)V

    .line 260
    :cond_186
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    invoke-virtual {v5}, Lokhttp3/internal/cache2/Relay;->getUpstreamPos()J

    move-result-wide v14

    add-long/2addr v14, v7

    invoke-virtual {v5, v14, v15}, Lokhttp3/internal/cache2/Relay;->setUpstreamPos(J)V

    .line 261
    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_192
    .catchall {:try_start_154 .. :try_end_192} :catchall_1bc

    .line 252
    :try_start_192
    monitor-exit v4
    :try_end_193
    .catchall {:try_start_192 .. :try_end_193} :catchall_1c7

    .line 263
    nop

    .line 265
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v4

    const/4 v0, 0x0

    .line 266
    .local v0, "$i$a$-synchronized-Relay$RelaySource$read$2":I
    :try_start_198
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    const/4 v6, 0x0

    move-object v9, v6

    check-cast v9, Ljava/lang/Thread;

    invoke-virtual {v5, v6}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    .line 267
    iget-object v5, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    .restart local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 357
    .local v6, "$i$f$notifyAll":I
    if-eqz v5, :cond_1b1

    move-object v9, v5

    check-cast v9, Ljava/lang/Object;

    invoke-virtual {v9}, Ljava/lang/Object;->notifyAll()V

    .line 268
    .end local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .end local v6    # "$i$f$notifyAll":I
    nop

    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1af
    .catchall {:try_start_198 .. :try_end_1af} :catchall_1b9

    .line 265
    monitor-exit v4

    .line 263
    return-wide v12

    .line 357
    .restart local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    .restart local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .restart local v6    # "$i$f$notifyAll":I
    :cond_1b1
    :try_start_1b1
    new-instance v9, Ljava/lang/NullPointerException;

    const-string v14, "null cannot be cast to non-null type java.lang.Object"

    invoke-direct {v9, v14}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .end local v7    # "upstreamBytesRead":J
    .end local v11    # "source":I
    .end local v12    # "bytesRead":J
    .end local p1    # "sink":Lokio/Buffer;
    .end local p2    # "byteCount":J
    throw v9
    :try_end_1b9
    .catchall {:try_start_1b1 .. :try_end_1b9} :catchall_1b9

    .line 265
    .end local v0    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    .end local v5    # "$this$notifyAll$iv":Ljava/lang/Object;
    .end local v6    # "$i$f$notifyAll":I
    .restart local v7    # "upstreamBytesRead":J
    .restart local v11    # "source":I
    .restart local v12    # "bytesRead":J
    .restart local p1    # "sink":Lokio/Buffer;
    .restart local p2    # "byteCount":J
    :catchall_1b9
    move-exception v0

    monitor-exit v4

    throw v0

    .line 252
    :catchall_1bc
    move-exception v0

    const/4 v6, 0x0

    goto :goto_1c3

    .end local v7    # "upstreamBytesRead":J
    .restart local v22    # "upstreamBytesRead":J
    :catchall_1bf
    move-exception v0

    move-wide/from16 v7, v22

    const/4 v6, 0x0

    .end local v22    # "upstreamBytesRead":J
    .restart local v7    # "upstreamBytesRead":J
    :goto_1c3
    :try_start_1c3
    monitor-exit v4

    .end local v11    # "source":I
    .end local p1    # "sink":Lokio/Buffer;
    .end local p2    # "byteCount":J
    throw v0
    :try_end_1c5
    .catchall {:try_start_1c3 .. :try_end_1c5} :catchall_1c5

    .line 269
    .end local v7    # "upstreamBytesRead":J
    .end local v12    # "bytesRead":J
    .restart local v11    # "source":I
    .restart local p1    # "sink":Lokio/Buffer;
    .restart local p2    # "byteCount":J
    :catchall_1c5
    move-exception v0

    goto :goto_1cc

    :catchall_1c7
    move-exception v0

    const/4 v6, 0x0

    goto :goto_1cc

    :catchall_1ca
    move-exception v0

    move-object v6, v8

    .line 265
    :goto_1cc
    iget-object v4, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    monitor-enter v4

    const/4 v5, 0x0

    .line 266
    .local v5, "$i$a$-synchronized-Relay$RelaySource$read$2":I
    :try_start_1d0
    iget-object v7, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    move-object v8, v6

    check-cast v8, Ljava/lang/Thread;

    invoke-virtual {v7, v6}, Lokhttp3/internal/cache2/Relay;->setUpstreamReader(Ljava/lang/Thread;)V

    .line 267
    iget-object v6, v1, Lokhttp3/internal/cache2/Relay$RelaySource;->this$0:Lokhttp3/internal/cache2/Relay;

    .local v6, "$this$notifyAll$iv":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 357
    .local v7, "$i$f$notifyAll":I
    if-nez v6, :cond_1e5

    new-instance v0, Ljava/lang/NullPointerException;

    const-string v8, "null cannot be cast to non-null type java.lang.Object"

    invoke-direct {v0, v8}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .end local v11    # "source":I
    .end local p1    # "sink":Lokio/Buffer;
    .end local p2    # "byteCount":J
    throw v0

    .restart local v11    # "source":I
    .restart local p1    # "sink":Lokio/Buffer;
    .restart local p2    # "byteCount":J
    :cond_1e5
    move-object v8, v6

    check-cast v8, Ljava/lang/Object;

    invoke-virtual {v8}, Ljava/lang/Object;->notifyAll()V

    .line 268
    .end local v6    # "$this$notifyAll$iv":Ljava/lang/Object;
    .end local v7    # "$i$f$notifyAll":I
    nop

    .end local v5    # "$i$a$-synchronized-Relay$RelaySource$read$2":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1ee
    .catchall {:try_start_1d0 .. :try_end_1ee} :catchall_1f0

    .line 265
    monitor-exit v4

    throw v0

    :catchall_1f0
    move-exception v0

    monitor-exit v4

    throw v0

    .line 190
    .end local v11    # "source":I
    :catchall_1f3
    move-exception v0

    monitor-exit v11

    throw v0

    .line 188
    :cond_1f6
    const-string v0, "Check failed."

    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Throwable;

    throw v4
.end method

.method public timeout()Lokio/Timeout;
    .registers 2

    .line 272
    iget-object v0, p0, Lokhttp3/internal/cache2/Relay$RelaySource;->timeout:Lokio/Timeout;

    return-object v0
.end method
