.class public final Lokhttp3/HttpUrl$Builder$Companion;
.super Ljava/lang/Object;
.source "HttpUrl.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lokhttp3/HttpUrl$Builder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0002J \u0010\n\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0002J \u0010\u000b\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0002J\u001c\u0010\u000c\u001a\u00020\u0006*\u00020\u00042\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0080T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lokhttp3/HttpUrl$Builder$Companion;",
        "",
        "()V",
        "INVALID_HOST",
        "",
        "parsePort",
        "",
        "input",
        "pos",
        "limit",
        "portColonOffset",
        "schemeDelimiterOffset",
        "slashCount",
        "okhttp"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1482
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2
    .param p1, "$constructor_marker"    # Lkotlin/jvm/internal/DefaultConstructorMarker;

    .line 1482
    invoke-direct {p0}, Lokhttp3/HttpUrl$Builder$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$parsePort(Lokhttp3/HttpUrl$Builder$Companion;Ljava/lang/String;II)I
    .registers 5
    .param p0, "$this"    # Lokhttp3/HttpUrl$Builder$Companion;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1482
    invoke-direct {p0, p1, p2, p3}, Lokhttp3/HttpUrl$Builder$Companion;->parsePort(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$portColonOffset(Lokhttp3/HttpUrl$Builder$Companion;Ljava/lang/String;II)I
    .registers 5
    .param p0, "$this"    # Lokhttp3/HttpUrl$Builder$Companion;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1482
    invoke-direct {p0, p1, p2, p3}, Lokhttp3/HttpUrl$Builder$Companion;->portColonOffset(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$schemeDelimiterOffset(Lokhttp3/HttpUrl$Builder$Companion;Ljava/lang/String;II)I
    .registers 5
    .param p0, "$this"    # Lokhttp3/HttpUrl$Builder$Companion;
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1482
    invoke-direct {p0, p1, p2, p3}, Lokhttp3/HttpUrl$Builder$Companion;->schemeDelimiterOffset(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method public static final synthetic access$slashCount(Lokhttp3/HttpUrl$Builder$Companion;Ljava/lang/String;II)I
    .registers 5
    .param p0, "$this"    # Lokhttp3/HttpUrl$Builder$Companion;
    .param p1, "$this$access_u24slashCount"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1482
    invoke-direct {p0, p1, p2, p3}, Lokhttp3/HttpUrl$Builder$Companion;->slashCount(Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method private final parsePort(Ljava/lang/String;II)I
    .registers 18
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1543
    nop

    .line 1545
    const/4 v1, -0x1

    :try_start_2
    sget-object v2, Lokhttp3/HttpUrl;->Companion:Lokhttp3/HttpUrl$Companion;

    const-string v6, ""

    const/16 v12, 0xf8

    const/4 v13, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    invoke-static/range {v2 .. v13}, Lokhttp3/HttpUrl$Companion;->canonicalize$okhttp$default(Lokhttp3/HttpUrl$Companion;Ljava/lang/String;IILjava/lang/String;ZZZZLjava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1546
    .local v0, "portString":Ljava/lang/String;
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1b
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_1b} :catch_26

    .line 1547
    .local v2, "i":I
    const/4 v3, 0x1

    if-le v3, v2, :cond_1f

    goto :goto_28

    :cond_1f
    const v3, 0xffff

    if-lt v3, v2, :cond_28

    move v1, v2

    goto :goto_28

    .line 1548
    .end local v0    # "portString":Ljava/lang/String;
    .end local v2    # "i":I
    :catch_26
    move-exception v0

    .line 1549
    .local v0, "_":Ljava/lang/NumberFormatException;
    nop

    .line 1543
    .end local v0    # "_":Ljava/lang/NumberFormatException;
    :cond_28
    :goto_28
    return v1
.end method

.method private final portColonOffset(Ljava/lang/String;II)I
    .registers 7
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1527
    move v0, p2

    .line 1528
    .local v0, "i":I
    :goto_1
    if-ge v0, p3, :cond_1e

    .line 1529
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    sparse-switch v1, :sswitch_data_20

    goto :goto_1a

    .line 1531
    :goto_b
    :sswitch_b
    add-int/lit8 v0, v0, 0x1

    if-ge v0, p3, :cond_1a

    .line 1532
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_18

    goto :goto_1a

    .line 1531
    :cond_18
    goto :goto_b

    .line 1535
    :sswitch_19
    return v0

    .line 1536
    :cond_1a
    :goto_1a
    nop

    .line 1537
    add-int/lit8 v0, v0, 0x1

    .line 1528
    goto :goto_1

    .line 1539
    :cond_1e
    return p3

    nop

    :sswitch_data_20
    .sparse-switch
        0x3a -> :sswitch_19
        0x5b -> :sswitch_b
    .end sparse-switch
.end method

.method private final schemeDelimiterOffset(Ljava/lang/String;II)I
    .registers 13
    .param p1, "input"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1490
    sub-int v0, p3, p2

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-ge v0, v1, :cond_7

    return v2

    .line 1492
    :cond_7
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 1493
    .local v0, "c0":C
    const/16 v1, 0x61

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    const/16 v4, 0x5a

    const/16 v5, 0x7a

    const/16 v6, 0x41

    if-ltz v3, :cond_1f

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    if-lez v3, :cond_2c

    :cond_1f
    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    if-ltz v3, :cond_66

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v3

    if-lez v3, :cond_2c

    goto :goto_66

    .line 1495
    :cond_2c
    add-int/lit8 v3, p2, 0x1

    :goto_2e
    if-ge v3, p3, :cond_65

    .line 1496
    .local v3, "i":I
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v7

    .line 1498
    if-le v1, v7, :cond_37

    goto :goto_3a

    :cond_37
    if-lt v5, v7, :cond_3a

    :goto_39
    goto :goto_59

    :cond_3a
    :goto_3a
    if-le v6, v7, :cond_3d

    goto :goto_40

    :cond_3d
    if-lt v4, v7, :cond_40

    goto :goto_39

    :cond_40
    :goto_40
    const/16 v8, 0x30

    if-le v8, v7, :cond_45

    goto :goto_4a

    :cond_45
    const/16 v8, 0x39

    if-lt v8, v7, :cond_4a

    goto :goto_39

    :cond_4a
    :goto_4a
    const/16 v8, 0x2b

    if-ne v7, v8, :cond_4f

    goto :goto_39

    :cond_4f
    const/16 v8, 0x2d

    if-ne v7, v8, :cond_54

    goto :goto_39

    :cond_54
    const/16 v8, 0x2e

    if-ne v7, v8, :cond_5d

    goto :goto_39

    .line 1495
    :goto_59
    nop

    .end local v3    # "i":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    .line 1501
    .restart local v3    # "i":I
    :cond_5d
    const/16 v1, 0x3a

    if-ne v7, v1, :cond_63

    move v2, v3

    goto :goto_64

    .line 1504
    :cond_63
    nop

    .line 1496
    :goto_64
    return v2

    .line 1508
    .end local v3    # "i":I
    :cond_65
    return v2

    .line 1493
    :cond_66
    :goto_66
    return v2
.end method

.method private final slashCount(Ljava/lang/String;II)I
    .registers 8
    .param p1, "$this$slashCount"    # Ljava/lang/String;
    .param p2, "pos"    # I
    .param p3, "limit"    # I

    .line 1513
    const/4 v0, 0x0

    .line 1514
    .local v0, "slashCount":I
    move v1, p2

    :goto_2
    if-ge v1, p3, :cond_19

    .line 1515
    .local v1, "i":I
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1516
    .local v2, "c":C
    const/16 v3, 0x5c

    if-eq v2, v3, :cond_12

    const/16 v3, 0x2f

    if-ne v2, v3, :cond_11

    goto :goto_12

    .line 1519
    :cond_11
    goto :goto_19

    .line 1517
    :cond_12
    :goto_12
    add-int/lit8 v0, v0, 0x1

    .line 1520
    .end local v2    # "c":C
    nop

    .line 1514
    nop

    .end local v1    # "i":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1522
    :cond_19
    :goto_19
    return v0
.end method
