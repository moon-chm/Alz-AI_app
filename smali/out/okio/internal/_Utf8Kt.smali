.class public final Lokio/internal/_Utf8Kt;
.super Ljava/lang/Object;
.source "-Utf8.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\n-Utf8.kt\nKotlin\n*S Kotlin\n*F\n+ 1 -Utf8.kt\nokio/internal/_Utf8Kt\n+ 2 Utf8.kt\nokio/Utf8\n+ 3 -Util.kt\nokio/-Util\n*L\n1#1,60:1\n256#2,16:61\n273#2:78\n393#2,9:79\n127#2:88\n402#2,18:90\n275#2,3:108\n434#2,4:111\n127#2:115\n440#2,10:116\n127#2:126\n450#2,5:127\n127#2:132\n455#2,22:133\n279#2,3:155\n492#2,3:158\n282#2,12:161\n495#2:173\n127#2:174\n498#2,2:175\n127#2:177\n502#2,10:178\n127#2:188\n512#2,5:189\n127#2:194\n517#2,5:195\n127#2:200\n522#2,26:201\n298#2,6:227\n138#2,64:233\n60#3:77\n66#3:89\n*E\n*S KotlinDebug\n*F\n+ 1 -Utf8.kt\nokio/internal/_Utf8Kt\n*L\n34#1,16:61\n34#1:78\n34#1,9:79\n34#1:88\n34#1,18:90\n34#1,3:108\n34#1,4:111\n34#1:115\n34#1,10:116\n34#1:126\n34#1,5:127\n34#1:132\n34#1,22:133\n34#1,3:155\n34#1,3:158\n34#1,12:161\n34#1:173\n34#1:174\n34#1,2:175\n34#1:177\n34#1,10:178\n34#1:188\n34#1,5:189\n34#1:194\n34#1,5:195\n34#1:200\n34#1,26:201\n34#1,6:227\n50#1,64:233\n34#1:77\n34#1:89\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0012\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u001e\u0010\u0003\u001a\u00020\u0002*\u00020\u00012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u00a8\u0006\u0007"
    }
    d2 = {
        "commonAsUtf8ToByteArray",
        "",
        "",
        "commonToUtf8String",
        "beginIndex",
        "",
        "endIndex",
        "okio"
    }
    k = 0x2
    mv = {
        0x1,
        0x4,
        0x0
    }
.end annotation


# direct methods
.method public static final commonAsUtf8ToByteArray(Ljava/lang/String;)[B
    .registers 16
    .param p0, "$this$commonAsUtf8ToByteArray"    # Ljava/lang/String;

    const-string v0, "$this$commonAsUtf8ToByteArray"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    .line 46
    .local v0, "bytes":[B
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_12
    const-string v3, "java.util.Arrays.copyOf(this, newSize)"

    if-ge v2, v1, :cond_12e

    .line 47
    .local v2, "index":I
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 48
    .local v4, "b0":C
    const/16 v5, 0x80

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v6

    if-ltz v6, :cond_126

    .line 49
    move v1, v2

    .line 50
    .local v1, "size":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    .local v6, "endIndex$iv":I
    move-object v7, p0

    .local v7, "$this$processUtf8Bytes$iv":Ljava/lang/String;
    const/4 v8, 0x0

    .line 233
    .local v8, "$i$f$processUtf8Bytes":I
    move v9, v2

    .line 234
    .local v9, "index$iv":I
    :goto_2a
    if-ge v9, v6, :cond_11d

    .line 235
    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    .line 237
    .local v10, "c$iv":C
    nop

    .line 238
    invoke-static {v10, v5}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v11

    if-gez v11, :cond_5f

    .line 240
    int-to-byte v11, v10

    .local v11, "c":B
    const/4 v12, 0x0

    .line 51
    .local v12, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v1, 0x1

    .end local v1    # "size":I
    .local v13, "size":I
    aput-byte v11, v0, v1

    .line 52
    nop

    .line 241
    .end local v11    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v9, v9, 0x1

    .line 244
    :goto_40
    if-ge v9, v6, :cond_5c

    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v1

    if-gez v1, :cond_5c

    .line 245
    add-int/lit8 v1, v9, 0x1

    .end local v9    # "index$iv":I
    .local v1, "index$iv":I
    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    int-to-byte v9, v9

    .local v9, "c":B
    const/4 v11, 0x0

    .line 51
    .local v11, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "size":I
    .local v12, "size":I
    aput-byte v9, v0, v13

    .line 52
    nop

    .line 244
    .end local v9    # "c":B
    .end local v11    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    move v9, v1

    move v13, v12

    goto :goto_40

    .line 292
    .end local v1    # "index$iv":I
    .end local v10    # "c$iv":C
    .end local v12    # "size":I
    .local v9, "index$iv":I
    .restart local v13    # "size":I
    :cond_5c
    move v1, v13

    goto/16 :goto_119

    .line 249
    .end local v13    # "size":I
    .local v1, "size":I
    .restart local v10    # "c$iv":C
    :cond_5f
    const/16 v11, 0x800

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v11

    if-gez v11, :cond_81

    .line 252
    shr-int/lit8 v11, v10, 0x6

    or-int/lit16 v11, v11, 0xc0

    int-to-byte v11, v11

    .local v11, "c":B
    const/4 v12, 0x0

    .line 51
    .local v12, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v1, 0x1

    .end local v1    # "size":I
    .restart local v13    # "size":I
    aput-byte v11, v0, v1

    .line 52
    nop

    .line 253
    .end local v11    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    and-int/lit8 v1, v10, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .local v1, "c":B
    const/4 v11, 0x0

    .line 51
    .local v11, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "size":I
    .local v12, "size":I
    aput-byte v1, v0, v13

    .line 52
    nop

    .line 255
    .end local v1    # "c":B
    .end local v11    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v9, v9, 0x1

    move v1, v12

    goto/16 :goto_119

    .line 258
    .end local v12    # "size":I
    .local v1, "size":I
    :cond_81
    const v11, 0xd800

    if-gt v11, v10, :cond_f5

    const v11, 0xdfff

    if-ge v11, v10, :cond_8c

    goto :goto_f5

    .line 272
    :cond_8c
    nop

    .line 273
    nop

    .line 274
    nop

    .line 272
    const v12, 0xdbff

    invoke-static {v10, v12}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v12

    if-gtz v12, :cond_e9

    .line 273
    add-int/lit8 v12, v9, 0x1

    if-le v6, v12, :cond_e9

    .line 274
    add-int/lit8 v12, v9, 0x1

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const v13, 0xdc00

    if-gt v13, v12, :cond_e9

    if-ge v11, v12, :cond_aa

    goto :goto_e9

    .line 281
    :cond_aa
    shl-int/lit8 v11, v10, 0xa

    add-int/lit8 v12, v9, 0x1

    invoke-virtual {v7, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    add-int/2addr v11, v12

    .line 282
    nop

    .line 281
    const v12, -0x35fdc00

    add-int/2addr v11, v12

    .line 286
    .local v11, "codePoint$iv":I
    shr-int/lit8 v12, v11, 0x12

    or-int/lit16 v12, v12, 0xf0

    int-to-byte v12, v12

    .local v12, "c":B
    const/4 v13, 0x0

    .line 51
    .local v13, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v14, v1, 0x1

    .end local v1    # "size":I
    .local v14, "size":I
    aput-byte v12, v0, v1

    .line 52
    nop

    .line 287
    .end local v12    # "c":B
    .end local v13    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    shr-int/lit8 v1, v11, 0xc

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .local v1, "c":B
    const/4 v12, 0x0

    .line 51
    .local v12, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v14, 0x1

    .end local v14    # "size":I
    .local v13, "size":I
    aput-byte v1, v0, v14

    .line 52
    nop

    .line 288
    .end local v1    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    shr-int/lit8 v1, v11, 0x6

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .restart local v1    # "c":B
    const/4 v12, 0x0

    .line 51
    .restart local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v14, v13, 0x1

    .end local v13    # "size":I
    .restart local v14    # "size":I
    aput-byte v1, v0, v13

    .line 52
    nop

    .line 289
    .end local v1    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    and-int/lit8 v1, v11, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .restart local v1    # "c":B
    const/4 v12, 0x0

    .line 51
    .restart local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v14, 0x1

    .end local v14    # "size":I
    .restart local v13    # "size":I
    aput-byte v1, v0, v14

    .line 52
    nop

    .line 291
    .end local v1    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v9, v9, 0x2

    move v1, v13

    goto :goto_119

    .line 275
    .end local v11    # "codePoint$iv":I
    .end local v13    # "size":I
    .local v1, "size":I
    :cond_e9
    :goto_e9
    const/16 v11, 0x3f

    .local v11, "c":B
    const/4 v12, 0x0

    .line 51
    .restart local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v1, 0x1

    .end local v1    # "size":I
    .restart local v13    # "size":I
    aput-byte v11, v0, v1

    .line 52
    nop

    .line 276
    .end local v11    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v9, v9, 0x1

    move v1, v13

    goto :goto_119

    .line 261
    .end local v13    # "size":I
    .restart local v1    # "size":I
    :cond_f5
    :goto_f5
    shr-int/lit8 v11, v10, 0xc

    or-int/lit16 v11, v11, 0xe0

    int-to-byte v11, v11

    .restart local v11    # "c":B
    const/4 v12, 0x0

    .line 51
    .restart local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v1, 0x1

    .end local v1    # "size":I
    .restart local v13    # "size":I
    aput-byte v11, v0, v1

    .line 52
    nop

    .line 262
    .end local v11    # "c":B
    .end local v12    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    shr-int/lit8 v1, v10, 0x6

    and-int/lit8 v1, v1, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .local v1, "c":B
    const/4 v11, 0x0

    .line 51
    .local v11, "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v12, v13, 0x1

    .end local v13    # "size":I
    .local v12, "size":I
    aput-byte v1, v0, v13

    .line 52
    nop

    .line 263
    .end local v1    # "c":B
    .end local v11    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    and-int/lit8 v1, v10, 0x3f

    or-int/2addr v1, v5

    int-to-byte v1, v1

    .restart local v1    # "c":B
    const/4 v11, 0x0

    .line 51
    .restart local v11    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v13, v12, 0x1

    .end local v12    # "size":I
    .restart local v13    # "size":I
    aput-byte v1, v0, v12

    .line 52
    nop

    .line 265
    .end local v1    # "c":B
    .end local v11    # "$i$a$-processUtf8Bytes-_Utf8Kt$commonAsUtf8ToByteArray$1":I
    add-int/lit8 v9, v9, 0x1

    move v1, v13

    .line 292
    .end local v10    # "c$iv":C
    .end local v13    # "size":I
    .local v1, "size":I
    :goto_119
    nop

    .line 294
    nop

    .line 234
    goto/16 :goto_2a

    .line 296
    :cond_11d
    nop

    .line 53
    .end local v6    # "endIndex$iv":I
    .end local v7    # "$this$processUtf8Bytes$iv":Ljava/lang/String;
    .end local v8    # "$i$f$processUtf8Bytes":I
    .end local v9    # "index$iv":I
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v5

    .line 55
    .end local v1    # "size":I
    :cond_126
    int-to-byte v3, v4

    aput-byte v3, v0, v2

    .line 46
    .end local v4    # "b0":C
    nop

    .end local v2    # "index":I
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_12

    .line 58
    :cond_12e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method public static final commonToUtf8String([BII)Ljava/lang/String;
    .registers 28
    .param p0, "$this$commonToUtf8String"    # [B
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "$this$commonToUtf8String"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    if-ltz v1, :cond_3df

    array-length v3, v0

    if-gt v2, v3, :cond_3df

    if-gt v1, v2, :cond_3df

    .line 31
    sub-int v3, v2, v1

    new-array v3, v3, [C

    .line 33
    .local v3, "chars":[C
    const/4 v4, 0x0

    .line 34
    .local v4, "length":I
    move-object/from16 v5, p0

    .local v5, "$this$processUtf16Chars$iv":[B
    const/4 v6, 0x0

    .line 61
    .local v6, "$i$f$processUtf16Chars":I
    move/from16 v7, p1

    .line 62
    .local v7, "index$iv":I
    :goto_1c
    if-ge v7, v2, :cond_3d6

    .line 63
    aget-byte v9, v5, v7

    .line 64
    .local v9, "b0$iv":B
    nop

    .line 65
    if-ltz v9, :cond_45

    .line 67
    int-to-char v8, v9

    .local v8, "c":C
    const/4 v10, 0x0

    .line 35
    .local v10, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v11, v4, 0x1

    .end local v4    # "length":I
    .local v11, "length":I
    aput-char v8, v3, v4

    .line 36
    nop

    .line 68
    .end local v8    # "c":C
    .end local v10    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v7, v7, 0x1

    .line 72
    :goto_2c
    if-ge v7, v2, :cond_40

    aget-byte v4, v5, v7

    if-ltz v4, :cond_40

    .line 73
    add-int/lit8 v4, v7, 0x1

    .end local v7    # "index$iv":I
    .local v4, "index$iv":I
    aget-byte v7, v5, v7

    int-to-char v7, v7

    .local v7, "c":C
    const/4 v8, 0x0

    .line 35
    .local v8, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v10, v11, 0x1

    .end local v11    # "length":I
    .local v10, "length":I
    aput-char v7, v3, v11

    .line 36
    nop

    .line 72
    .end local v7    # "c":C
    .end local v8    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    move v7, v4

    move v11, v10

    goto :goto_2c

    .line 230
    .end local v4    # "index$iv":I
    .end local v9    # "b0$iv":B
    .end local v10    # "length":I
    .local v7, "index$iv":I
    .restart local v11    # "length":I
    :cond_40
    move/from16 v16, v6

    move v4, v11

    goto/16 :goto_3d1

    .line 76
    .end local v11    # "length":I
    .local v4, "length":I
    .restart local v9    # "b0$iv":B
    :cond_45
    const/4 v10, 0x5

    .local v10, "other$iv$iv":I
    move v11, v9

    .local v11, "$this$shr$iv$iv":B
    const/4 v12, 0x0

    .line 77
    .local v12, "$i$f$shr":I
    shr-int v10, v11, v10

    .end local v10    # "other$iv$iv":I
    .end local v11    # "$this$shr$iv$iv":B
    .end local v12    # "$i$f$shr":I
    const/4 v11, -0x2

    const/16 v12, 0x80

    if-ne v10, v11, :cond_c3

    .line 78
    move-object v10, v5

    .local v10, "$this$process2Utf8Bytes$iv$iv":[B
    const/4 v11, 0x0

    .line 79
    .local v11, "$i$f$process2Utf8Bytes":I
    add-int/lit8 v15, v7, 0x1

    if-gt v2, v15, :cond_68

    .line 80
    const v8, 0xfffd

    .local v8, "it$iv":I
    const/4 v12, 0x0

    .line 78
    .local v12, "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    int-to-char v13, v8

    .local v13, "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v16, v4, 0x1

    .end local v4    # "length":I
    .local v16, "length":I
    aput-char v13, v3, v4

    .line 36
    .end local v13    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v8    # "it$iv":I
    .end local v12    # "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    move/from16 v17, v16

    const/4 v13, 0x1

    move/from16 v16, v6

    goto :goto_be

    .line 85
    .end local v16    # "length":I
    .restart local v4    # "length":I
    :cond_68
    aget-byte v15, v10, v7

    .line 86
    .local v15, "b0$iv$iv":B
    add-int/lit8 v16, v7, 0x1

    aget-byte v13, v10, v16

    .line 87
    .local v13, "b1$iv$iv":B
    const/16 v16, 0x0

    .line 88
    .local v16, "$i$f$isUtf8Continuation":I
    const/16 v18, 0xc0

    .local v18, "other$iv$iv$iv$iv":I
    move/from16 v19, v13

    .local v19, "$this$and$iv$iv$iv$iv":B
    const/16 v20, 0x0

    .line 89
    .local v20, "$i$f$and":I
    and-int v14, v19, v18

    .end local v18    # "other$iv$iv$iv$iv":I
    .end local v19    # "$this$and$iv$iv$iv$iv":B
    .end local v20    # "$i$f$and":I
    if-ne v14, v12, :cond_7c

    const/4 v8, 0x1

    goto :goto_7d

    :cond_7c
    const/4 v8, 0x0

    .line 88
    :goto_7d
    nop

    .line 87
    .end local v16    # "$i$f$isUtf8Continuation":I
    if-nez v8, :cond_92

    .line 90
    const v8, 0xfffd

    .restart local v8    # "it$iv":I
    const/4 v12, 0x0

    .line 78
    .restart local v12    # "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    int-to-char v14, v8

    .local v14, "c":C
    const/16 v16, 0x0

    .line 35
    .local v16, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v17, v4, 0x1

    .end local v4    # "length":I
    .local v17, "length":I
    aput-char v14, v3, v4

    .line 36
    .end local v14    # "c":C
    .end local v16    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v8    # "it$iv":I
    .end local v12    # "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 91
    move/from16 v16, v6

    const/4 v13, 0x1

    goto :goto_be

    .line 94
    .end local v17    # "length":I
    .restart local v4    # "length":I
    :cond_92
    nop

    .line 95
    nop

    .line 96
    xor-int/lit16 v8, v13, 0xf80

    .line 97
    shl-int/lit8 v14, v15, 0x6

    xor-int/2addr v8, v14

    .line 94
    nop

    .line 99
    .local v8, "codePoint$iv$iv":I
    nop

    .line 100
    if-ge v8, v12, :cond_ac

    .line 101
    const v12, 0xfffd

    .local v12, "it$iv":I
    const/4 v14, 0x0

    .line 78
    .local v14, "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    move/from16 v16, v6

    .end local v6    # "$i$f$processUtf16Chars":I
    .local v16, "$i$f$processUtf16Chars":I
    int-to-char v6, v12

    .local v6, "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .local v19, "length":I
    aput-char v6, v3, v4

    .line 36
    .end local v6    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v12    # "it$iv":I
    .end local v14    # "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    goto :goto_b8

    .line 104
    .end local v16    # "$i$f$processUtf16Chars":I
    .end local v19    # "length":I
    .restart local v4    # "length":I
    .local v6, "$i$f$processUtf16Chars":I
    :cond_ac
    move/from16 v16, v6

    .end local v6    # "$i$f$processUtf16Chars":I
    .restart local v16    # "$i$f$processUtf16Chars":I
    move v6, v8

    .local v6, "it$iv":I
    const/4 v12, 0x0

    .line 78
    .local v12, "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    int-to-char v14, v6

    .local v14, "c":C
    const/16 v18, 0x0

    .line 35
    .restart local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .restart local v19    # "length":I
    aput-char v14, v3, v4

    .line 36
    .end local v14    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v6    # "it$iv":I
    .end local v12    # "$i$a$-process2Utf8Bytes-Utf8$processUtf16Chars$1$iv":I
    :goto_b8
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 106
    nop

    .line 107
    move/from16 v17, v19

    const/4 v13, 0x2

    .line 78
    .end local v8    # "codePoint$iv$iv":I
    .end local v10    # "$this$process2Utf8Bytes$iv$iv":[B
    .end local v11    # "$i$f$process2Utf8Bytes":I
    .end local v13    # "b1$iv$iv":B
    .end local v15    # "b0$iv$iv":B
    .end local v19    # "length":I
    .restart local v17    # "length":I
    :goto_be
    add-int/2addr v7, v13

    move/from16 v4, v17

    goto/16 :goto_3d1

    .line 108
    .end local v16    # "$i$f$processUtf16Chars":I
    .end local v17    # "length":I
    .restart local v4    # "length":I
    .local v6, "$i$f$processUtf16Chars":I
    :cond_c3
    move/from16 v16, v6

    .end local v6    # "$i$f$processUtf16Chars":I
    .restart local v16    # "$i$f$processUtf16Chars":I
    const/4 v6, 0x4

    .local v6, "other$iv$iv":I
    move v10, v9

    .local v10, "$this$shr$iv$iv":B
    const/4 v13, 0x0

    .line 77
    .local v13, "$i$f$shr":I
    shr-int v6, v10, v6

    .end local v6    # "other$iv$iv":I
    .end local v10    # "$this$shr$iv$iv":B
    .end local v13    # "$i$f$shr":I
    const v10, 0xd800

    const v13, 0xdfff

    if-ne v6, v11, :cond_198

    .line 110
    move-object v6, v5

    .local v6, "$this$process3Utf8Bytes$iv$iv":[B
    const/4 v11, 0x0

    .line 111
    .local v11, "$i$f$process3Utf8Bytes":I
    add-int/lit8 v15, v7, 0x2

    if-gt v2, v15, :cond_102

    .line 113
    const v10, 0xfffd

    .local v10, "it$iv":I
    const/4 v13, 0x0

    .line 110
    .local v13, "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v14, v10

    .restart local v14    # "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .local v18, "length":I
    aput-char v14, v3, v4

    .line 36
    .end local v14    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v10    # "it$iv":I
    .end local v13    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 114
    add-int/lit8 v4, v7, 0x1

    if-le v2, v4, :cond_ff

    add-int/lit8 v4, v7, 0x1

    aget-byte v4, v6, v4

    .local v4, "byte$iv$iv$iv":B
    const/4 v10, 0x0

    .line 115
    .local v10, "$i$f$isUtf8Continuation":I
    const/16 v13, 0xc0

    .local v13, "other$iv$iv$iv$iv":I
    move v14, v4

    .local v14, "$this$and$iv$iv$iv$iv":B
    const/4 v15, 0x0

    .line 89
    .local v15, "$i$f$and":I
    and-int/2addr v13, v14

    .end local v13    # "other$iv$iv$iv$iv":I
    .end local v14    # "$this$and$iv$iv$iv$iv":B
    .end local v15    # "$i$f$and":I
    if-ne v13, v12, :cond_f7

    const/4 v8, 0x1

    goto :goto_f8

    :cond_f7
    const/4 v8, 0x0

    .line 115
    :goto_f8
    nop

    .line 114
    .end local v4    # "byte$iv$iv$iv":B
    .end local v10    # "$i$f$isUtf8Continuation":I
    if-nez v8, :cond_fc

    goto :goto_ff

    .line 119
    :cond_fc
    const/4 v13, 0x2

    goto/16 :goto_193

    .line 116
    :cond_ff
    :goto_ff
    const/4 v13, 0x1

    goto/16 :goto_193

    .line 123
    .end local v18    # "length":I
    .local v4, "length":I
    :cond_102
    aget-byte v15, v6, v7

    .line 124
    .local v15, "b0$iv$iv":B
    add-int/lit8 v18, v7, 0x1

    aget-byte v18, v6, v18

    .line 125
    .local v18, "b1$iv$iv":B
    const/16 v19, 0x0

    .line 126
    .local v19, "$i$f$isUtf8Continuation":I
    const/16 v20, 0xc0

    .local v20, "other$iv$iv$iv$iv":I
    move/from16 v22, v18

    .local v22, "$this$and$iv$iv$iv$iv":B
    const/16 v23, 0x0

    .line 89
    .local v23, "$i$f$and":I
    and-int v14, v22, v20

    .end local v20    # "other$iv$iv$iv$iv":I
    .end local v22    # "$this$and$iv$iv$iv$iv":B
    .end local v23    # "$i$f$and":I
    if-ne v14, v12, :cond_116

    const/4 v14, 0x1

    goto :goto_117

    :cond_116
    const/4 v14, 0x0

    .line 126
    :goto_117
    nop

    .line 125
    .end local v19    # "$i$f$isUtf8Continuation":I
    if-nez v14, :cond_12c

    .line 127
    const v8, 0xfffd

    .local v8, "it$iv":I
    const/4 v10, 0x0

    .line 110
    .local v10, "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v12, v8

    .local v12, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v14, v4, 0x1

    .end local v4    # "length":I
    .local v14, "length":I
    aput-char v12, v3, v4

    .line 36
    .end local v12    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v8    # "it$iv":I
    .end local v10    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 128
    move/from16 v18, v14

    const/4 v13, 0x1

    goto/16 :goto_193

    .line 130
    .end local v14    # "length":I
    .restart local v4    # "length":I
    :cond_12c
    add-int/lit8 v14, v7, 0x2

    aget-byte v14, v6, v14

    .line 131
    .local v14, "b2$iv$iv":B
    const/16 v19, 0x0

    .line 132
    .restart local v19    # "$i$f$isUtf8Continuation":I
    const/16 v20, 0xc0

    .restart local v20    # "other$iv$iv$iv$iv":I
    move/from16 v22, v14

    .restart local v22    # "$this$and$iv$iv$iv$iv":B
    const/16 v23, 0x0

    .line 89
    .restart local v23    # "$i$f$and":I
    and-int v8, v22, v20

    .end local v20    # "other$iv$iv$iv$iv":I
    .end local v22    # "$this$and$iv$iv$iv$iv":B
    .end local v23    # "$i$f$and":I
    if-ne v8, v12, :cond_13e

    const/4 v8, 0x1

    goto :goto_13f

    :cond_13e
    const/4 v8, 0x0

    .line 132
    :goto_13f
    nop

    .line 131
    .end local v19    # "$i$f$isUtf8Continuation":I
    if-nez v8, :cond_153

    .line 133
    const v8, 0xfffd

    .restart local v8    # "it$iv":I
    const/4 v10, 0x0

    .line 110
    .restart local v10    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v12, v8

    .restart local v12    # "c":C
    const/4 v13, 0x0

    .line 35
    .restart local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .local v19, "length":I
    aput-char v12, v3, v4

    .line 36
    .end local v12    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    nop

    .end local v8    # "it$iv":I
    .end local v10    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 134
    move/from16 v18, v19

    const/4 v13, 0x2

    goto :goto_193

    .line 137
    .end local v19    # "length":I
    .restart local v4    # "length":I
    :cond_153
    nop

    .line 138
    nop

    .line 139
    const v8, -0x1e080

    xor-int/2addr v8, v14

    .line 140
    shl-int/lit8 v12, v18, 0x6

    xor-int/2addr v8, v12

    .line 141
    shl-int/lit8 v12, v15, 0xc

    xor-int/2addr v8, v12

    .line 137
    nop

    .line 143
    .local v8, "codePoint$iv$iv":I
    nop

    .line 144
    const/16 v12, 0x800

    if-ge v8, v12, :cond_174

    .line 145
    const v10, 0xfffd

    .local v10, "it$iv":I
    const/4 v12, 0x0

    .line 110
    .local v12, "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v13, v10

    .local v13, "c":C
    const/16 v17, 0x0

    .line 35
    .local v17, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .restart local v19    # "length":I
    aput-char v13, v3, v4

    .line 36
    .end local v13    # "c":C
    .end local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    :goto_170
    nop

    .end local v10    # "it$iv":I
    .end local v12    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_18f

    .line 147
    .end local v19    # "length":I
    .restart local v4    # "length":I
    :cond_174
    if-le v10, v8, :cond_177

    goto :goto_185

    :cond_177
    if-lt v13, v8, :cond_185

    .line 148
    const v10, 0xfffd

    .restart local v10    # "it$iv":I
    const/4 v12, 0x0

    .line 110
    .restart local v12    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v13, v10

    .restart local v13    # "c":C
    const/16 v17, 0x0

    .line 35
    .restart local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .restart local v19    # "length":I
    aput-char v13, v3, v4

    goto :goto_170

    .line 151
    .end local v10    # "it$iv":I
    .end local v12    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    .end local v13    # "c":C
    .end local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v19    # "length":I
    .restart local v4    # "length":I
    :cond_185
    :goto_185
    move v10, v8

    .restart local v10    # "it$iv":I
    const/4 v12, 0x0

    .line 110
    .restart local v12    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    int-to-char v13, v10

    .restart local v13    # "c":C
    const/16 v17, 0x0

    .line 35
    .restart local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v19, v4, 0x1

    .end local v4    # "length":I
    .restart local v19    # "length":I
    aput-char v13, v3, v4

    goto :goto_170

    .line 153
    .end local v10    # "it$iv":I
    .end local v12    # "$i$a$-process3Utf8Bytes-Utf8$processUtf16Chars$2$iv":I
    .end local v13    # "c":C
    .end local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    :goto_18f
    nop

    .line 154
    move/from16 v18, v19

    const/4 v13, 0x3

    .line 110
    .end local v6    # "$this$process3Utf8Bytes$iv$iv":[B
    .end local v8    # "codePoint$iv$iv":I
    .end local v11    # "$i$f$process3Utf8Bytes":I
    .end local v14    # "b2$iv$iv":B
    .end local v15    # "b0$iv$iv":B
    .end local v19    # "length":I
    .local v18, "length":I
    :goto_193
    add-int/2addr v7, v13

    move/from16 v4, v18

    goto/16 :goto_3d1

    .line 155
    .end local v18    # "length":I
    .restart local v4    # "length":I
    :cond_198
    const/4 v6, 0x3

    .local v6, "other$iv$iv":I
    move v8, v9

    .local v8, "$this$shr$iv$iv":B
    const/4 v14, 0x0

    .line 77
    .local v14, "$i$f$shr":I
    shr-int v6, v8, v6

    .end local v6    # "other$iv$iv":I
    .end local v8    # "$this$shr$iv$iv":B
    .end local v14    # "$i$f$shr":I
    if-ne v6, v11, :cond_3c5

    .line 157
    move-object v6, v5

    .local v6, "$this$process4Utf8Bytes$iv$iv":[B
    const/4 v8, 0x0

    .line 158
    .local v8, "$i$f$process4Utf8Bytes":I
    add-int/lit8 v11, v7, 0x3

    const v14, 0xdc00

    const v15, 0xd7c0

    const v13, 0xfffd

    if-gt v2, v11, :cond_20d

    .line 160
    const v10, 0xfffd

    .local v10, "codePoint$iv":I
    const/4 v11, 0x0

    .line 161
    .local v11, "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v10, v13, :cond_1c8

    .line 166
    ushr-int/lit8 v13, v10, 0xa

    add-int/2addr v13, v15

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .restart local v18    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v10, 0x3ff

    add-int/2addr v4, v14

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v14, v18, 0x1

    .end local v18    # "length":I
    .local v14, "length":I
    aput-char v4, v3, v18

    .line 36
    .end local v4    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    goto :goto_1d1

    .line 170
    .end local v14    # "length":I
    .local v4, "length":I
    :cond_1c8
    const v13, 0xfffd

    .local v13, "c":C
    const/4 v14, 0x0

    .line 35
    .local v14, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v15, v4, 0x1

    .end local v4    # "length":I
    .local v15, "length":I
    aput-char v13, v3, v4

    .line 36
    move v14, v15

    .line 171
    .end local v10    # "codePoint$iv":I
    .end local v11    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v13    # "c":C
    .end local v15    # "length":I
    .local v14, "length":I
    :goto_1d1
    nop

    .line 172
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 173
    add-int/lit8 v4, v7, 0x1

    if-le v2, v4, :cond_20a

    add-int/lit8 v4, v7, 0x1

    aget-byte v4, v6, v4

    .local v4, "byte$iv$iv$iv":B
    const/4 v10, 0x0

    .line 174
    .local v10, "$i$f$isUtf8Continuation":I
    const/16 v11, 0xc0

    .local v11, "other$iv$iv$iv$iv":I
    move v13, v4

    .local v13, "$this$and$iv$iv$iv$iv":B
    const/4 v15, 0x0

    .line 89
    .local v15, "$i$f$and":I
    and-int/2addr v11, v13

    .end local v11    # "other$iv$iv$iv$iv":I
    .end local v13    # "$this$and$iv$iv$iv$iv":B
    .end local v15    # "$i$f$and":I
    if-ne v11, v12, :cond_1e6

    const/4 v11, 0x1

    goto :goto_1e7

    :cond_1e6
    const/4 v11, 0x0

    .line 174
    :goto_1e7
    nop

    .line 173
    .end local v4    # "byte$iv$iv$iv":B
    .end local v10    # "$i$f$isUtf8Continuation":I
    if-nez v11, :cond_1eb

    goto :goto_20a

    .line 176
    :cond_1eb
    add-int/lit8 v4, v7, 0x2

    if-le v2, v4, :cond_207

    add-int/lit8 v4, v7, 0x2

    aget-byte v4, v6, v4

    .restart local v4    # "byte$iv$iv$iv":B
    const/4 v10, 0x0

    .line 177
    .restart local v10    # "$i$f$isUtf8Continuation":I
    const/16 v11, 0xc0

    .restart local v11    # "other$iv$iv$iv$iv":I
    move v13, v4

    .restart local v13    # "$this$and$iv$iv$iv$iv":B
    const/4 v15, 0x0

    .line 89
    .restart local v15    # "$i$f$and":I
    and-int/2addr v11, v13

    .end local v11    # "other$iv$iv$iv$iv":I
    .end local v13    # "$this$and$iv$iv$iv$iv":B
    .end local v15    # "$i$f$and":I
    if-ne v11, v12, :cond_1fe

    const/16 v21, 0x1

    goto :goto_200

    :cond_1fe
    const/16 v21, 0x0

    .line 177
    :goto_200
    nop

    .line 176
    .end local v4    # "byte$iv$iv$iv":B
    .end local v10    # "$i$f$isUtf8Continuation":I
    if-nez v21, :cond_204

    goto :goto_207

    .line 181
    :cond_204
    const/4 v13, 0x3

    goto/16 :goto_3c2

    .line 178
    :cond_207
    :goto_207
    const/4 v13, 0x2

    goto/16 :goto_3c2

    .line 175
    :cond_20a
    :goto_20a
    const/4 v13, 0x1

    goto/16 :goto_3c2

    .line 185
    .end local v14    # "length":I
    .local v4, "length":I
    :cond_20d
    aget-byte v11, v6, v7

    .line 186
    .local v11, "b0$iv$iv":B
    add-int/lit8 v19, v7, 0x1

    aget-byte v19, v6, v19

    .line 187
    .local v19, "b1$iv$iv":B
    const/16 v20, 0x0

    .line 188
    .local v20, "$i$f$isUtf8Continuation":I
    const/16 v22, 0xc0

    .local v22, "other$iv$iv$iv$iv":I
    move/from16 v23, v19

    .local v23, "$this$and$iv$iv$iv$iv":B
    const/16 v24, 0x0

    .line 89
    .local v24, "$i$f$and":I
    and-int v10, v23, v22

    .end local v22    # "other$iv$iv$iv$iv":I
    .end local v23    # "$this$and$iv$iv$iv$iv":B
    .end local v24    # "$i$f$and":I
    if-ne v10, v12, :cond_221

    const/4 v10, 0x1

    goto :goto_222

    :cond_221
    const/4 v10, 0x0

    .line 188
    :goto_222
    nop

    .line 187
    .end local v20    # "$i$f$isUtf8Continuation":I
    if-nez v10, :cond_24e

    .line 189
    const v10, 0xfffd

    .local v10, "codePoint$iv":I
    const/4 v12, 0x0

    .line 161
    .local v12, "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v10, v13, :cond_23f

    .line 166
    ushr-int/lit8 v13, v10, 0xa

    add-int/2addr v13, v15

    int-to-char v13, v13

    .local v13, "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v17, v4, 0x1

    .end local v4    # "length":I
    .local v17, "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v10, 0x3ff

    add-int/2addr v4, v14

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v14, v17, 0x1

    .end local v17    # "length":I
    .restart local v14    # "length":I
    aput-char v4, v3, v17

    .line 36
    .end local v4    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    goto :goto_248

    .line 170
    .end local v14    # "length":I
    .local v4, "length":I
    :cond_23f
    const v13, 0xfffd

    .local v13, "c":C
    const/4 v14, 0x0

    .line 35
    .local v14, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v15, v4, 0x1

    .end local v4    # "length":I
    .local v15, "length":I
    aput-char v13, v3, v4

    .line 36
    move v14, v15

    .line 171
    .end local v10    # "codePoint$iv":I
    .end local v12    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v13    # "c":C
    .end local v15    # "length":I
    .local v14, "length":I
    :goto_248
    nop

    .line 172
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 190
    const/4 v13, 0x1

    goto/16 :goto_3c2

    .line 192
    .end local v14    # "length":I
    .restart local v4    # "length":I
    :cond_24e
    add-int/lit8 v10, v7, 0x2

    aget-byte v10, v6, v10

    .line 193
    .local v10, "b2$iv$iv":B
    const/16 v20, 0x0

    .line 194
    .restart local v20    # "$i$f$isUtf8Continuation":I
    const/16 v22, 0xc0

    .restart local v22    # "other$iv$iv$iv$iv":I
    move/from16 v23, v10

    .restart local v23    # "$this$and$iv$iv$iv$iv":B
    const/16 v24, 0x0

    .line 89
    .restart local v24    # "$i$f$and":I
    and-int v14, v23, v22

    .end local v22    # "other$iv$iv$iv$iv":I
    .end local v23    # "$this$and$iv$iv$iv$iv":B
    .end local v24    # "$i$f$and":I
    if-ne v14, v12, :cond_260

    const/4 v14, 0x1

    goto :goto_261

    :cond_260
    const/4 v14, 0x0

    .line 194
    :goto_261
    nop

    .line 193
    .end local v20    # "$i$f$isUtf8Continuation":I
    if-nez v14, :cond_292

    .line 195
    const v12, 0xfffd

    .local v12, "codePoint$iv":I
    const/4 v14, 0x0

    .line 161
    .local v14, "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v12, v13, :cond_282

    .line 166
    ushr-int/lit8 v13, v12, 0xa

    add-int/2addr v13, v15

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .restart local v18    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v12, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v15, v18, 0x1

    .end local v18    # "length":I
    .local v15, "length":I
    aput-char v4, v3, v18

    .line 36
    .end local v4    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    move v14, v15

    goto :goto_28c

    .line 170
    .end local v15    # "length":I
    .local v4, "length":I
    :cond_282
    const v13, 0xfffd

    .local v13, "c":C
    const/4 v15, 0x0

    .line 35
    .local v15, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .restart local v18    # "length":I
    aput-char v13, v3, v4

    .line 36
    move/from16 v14, v18

    .line 171
    .end local v12    # "codePoint$iv":I
    .end local v13    # "c":C
    .end local v15    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v18    # "length":I
    .local v14, "length":I
    :goto_28c
    nop

    .line 172
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 196
    const/4 v13, 0x2

    goto/16 :goto_3c2

    .line 198
    .end local v14    # "length":I
    .restart local v4    # "length":I
    :cond_292
    add-int/lit8 v14, v7, 0x3

    aget-byte v14, v6, v14

    .line 199
    .local v14, "b3$iv$iv":B
    const/16 v17, 0x0

    .line 200
    .local v17, "$i$f$isUtf8Continuation":I
    const/16 v20, 0xc0

    .local v20, "other$iv$iv$iv$iv":I
    move/from16 v22, v14

    .local v22, "$this$and$iv$iv$iv$iv":B
    const/16 v23, 0x0

    .line 89
    .local v23, "$i$f$and":I
    and-int v15, v22, v20

    .end local v20    # "other$iv$iv$iv$iv":I
    .end local v22    # "$this$and$iv$iv$iv$iv":B
    .end local v23    # "$i$f$and":I
    if-ne v15, v12, :cond_2a5

    const/16 v21, 0x1

    goto :goto_2a7

    :cond_2a5
    const/16 v21, 0x0

    .line 200
    :goto_2a7
    nop

    .line 199
    .end local v17    # "$i$f$isUtf8Continuation":I
    if-nez v21, :cond_2df

    .line 201
    const v12, 0xfffd

    .restart local v12    # "codePoint$iv":I
    const/4 v15, 0x0

    .line 161
    .local v15, "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v12, v13, :cond_2cc

    .line 166
    ushr-int/lit8 v13, v12, 0xa

    const v17, 0xd7c0

    add-int v13, v13, v17

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/16 v17, 0x0

    .line 35
    .local v17, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .restart local v18    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v17    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v12, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v17, v18, 0x1

    .end local v18    # "length":I
    .local v17, "length":I
    aput-char v4, v3, v18

    .line 36
    .end local v4    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    goto :goto_2d7

    .line 170
    .end local v17    # "length":I
    .local v4, "length":I
    :cond_2cc
    const v13, 0xfffd

    .local v13, "c":C
    const/16 v17, 0x0

    .line 35
    .local v17, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v4, 0x1

    .end local v4    # "length":I
    .restart local v18    # "length":I
    aput-char v13, v3, v4

    .line 36
    move/from16 v17, v18

    .line 171
    .end local v12    # "codePoint$iv":I
    .end local v13    # "c":C
    .end local v15    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v18    # "length":I
    .local v17, "length":I
    :goto_2d7
    nop

    .line 172
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 202
    move/from16 v14, v17

    const/4 v13, 0x3

    goto/16 :goto_3c2

    .line 205
    .end local v17    # "length":I
    .restart local v4    # "length":I
    :cond_2df
    nop

    .line 206
    nop

    .line 207
    const v12, 0x381f80

    xor-int/2addr v12, v14

    .line 208
    shl-int/lit8 v15, v10, 0x6

    xor-int/2addr v12, v15

    .line 209
    shl-int/lit8 v15, v19, 0xc

    xor-int/2addr v12, v15

    .line 210
    shl-int/lit8 v15, v11, 0x12

    xor-int/2addr v12, v15

    .line 205
    nop

    .line 212
    .local v12, "codePoint$iv$iv":I
    nop

    .line 213
    const v15, 0x10ffff

    if-le v12, v15, :cond_328

    .line 214
    const v15, 0xfffd

    .local v15, "codePoint$iv":I
    const/16 v17, 0x0

    .line 161
    .local v17, "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v15, v13, :cond_318

    .line 166
    ushr-int/lit8 v13, v15, 0xa

    const v18, 0xd7c0

    add-int v13, v13, v18

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .local v20, "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v15, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v20, 0x1

    .end local v20    # "length":I
    .local v18, "length":I
    aput-char v4, v3, v20

    .line 36
    .end local v4    # "c":C
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    :goto_317
    goto :goto_323

    .line 170
    .end local v18    # "length":I
    .local v4, "length":I
    :cond_318
    const v13, 0xfffd

    .local v13, "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    .line 36
    :goto_321
    move/from16 v18, v20

    .line 171
    .end local v13    # "c":C
    .end local v15    # "codePoint$iv":I
    .end local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v20    # "length":I
    .local v18, "length":I
    :goto_323
    nop

    .line 172
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_3be

    .line 216
    .end local v18    # "length":I
    .restart local v4    # "length":I
    :cond_328
    const v15, 0xd800

    if-le v15, v12, :cond_32e

    goto :goto_360

    :cond_32e
    const v15, 0xdfff

    if-lt v15, v12, :cond_360

    .line 217
    const v15, 0xfffd

    .restart local v15    # "codePoint$iv":I
    const/16 v17, 0x0

    .line 161
    .restart local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v15, v13, :cond_356

    .line 166
    ushr-int/lit8 v13, v15, 0xa

    const v18, 0xd7c0

    add-int v13, v13, v18

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v15, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v20, 0x1

    .end local v20    # "length":I
    .local v18, "length":I
    aput-char v4, v3, v20

    goto :goto_317

    .line 170
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v18    # "length":I
    .local v4, "length":I
    :cond_356
    const v13, 0xfffd

    .local v13, "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    goto :goto_321

    .line 219
    .end local v13    # "c":C
    .end local v15    # "codePoint$iv":I
    .end local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v20    # "length":I
    .restart local v4    # "length":I
    :cond_360
    :goto_360
    const/high16 v15, 0x10000

    if-ge v12, v15, :cond_391

    .line 220
    const v15, 0xfffd

    .restart local v15    # "codePoint$iv":I
    const/16 v17, 0x0

    .line 161
    .restart local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v15, v13, :cond_387

    .line 166
    ushr-int/lit8 v13, v15, 0xa

    const v18, 0xd7c0

    add-int v13, v13, v18

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/16 v18, 0x0

    .line 35
    .restart local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v15, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v20, 0x1

    .end local v20    # "length":I
    .local v18, "length":I
    aput-char v4, v3, v20

    goto :goto_317

    .line 170
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v18    # "length":I
    .local v4, "length":I
    :cond_387
    const v13, 0xfffd

    .local v13, "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    goto :goto_321

    .line 223
    .end local v13    # "c":C
    .end local v15    # "codePoint$iv":I
    .end local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v20    # "length":I
    .restart local v4    # "length":I
    :cond_391
    move v15, v12

    .restart local v15    # "codePoint$iv":I
    const/16 v17, 0x0

    .line 161
    .restart local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    if-eq v15, v13, :cond_3b3

    .line 166
    ushr-int/lit8 v13, v15, 0xa

    const v18, 0xd7c0

    add-int v13, v13, v18

    int-to-char v13, v13

    .restart local v13    # "c":C
    const/16 v18, 0x0

    .line 35
    .restart local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    .line 36
    nop

    .line 168
    .end local v13    # "c":C
    .end local v18    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    and-int/lit16 v4, v15, 0x3ff

    const v13, 0xdc00

    add-int/2addr v4, v13

    int-to-char v4, v4

    .local v4, "c":C
    const/4 v13, 0x0

    .line 35
    .local v13, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v18, v20, 0x1

    .end local v20    # "length":I
    .local v18, "length":I
    aput-char v4, v3, v20

    goto/16 :goto_317

    .line 170
    .end local v13    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    .end local v18    # "length":I
    .local v4, "length":I
    :cond_3b3
    const v13, 0xfffd

    .local v13, "c":C
    const/16 v18, 0x0

    .line 35
    .local v18, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v20, v4, 0x1

    .end local v4    # "length":I
    .restart local v20    # "length":I
    aput-char v13, v3, v4

    goto/16 :goto_321

    .line 225
    .end local v13    # "c":C
    .end local v15    # "codePoint$iv":I
    .end local v17    # "$i$a$-process4Utf8Bytes-Utf8$processUtf16Chars$3$iv":I
    .end local v20    # "length":I
    .local v18, "length":I
    :goto_3be
    nop

    .line 226
    const/4 v13, 0x4

    move/from16 v14, v18

    .line 157
    .end local v6    # "$this$process4Utf8Bytes$iv$iv":[B
    .end local v8    # "$i$f$process4Utf8Bytes":I
    .end local v10    # "b2$iv$iv":B
    .end local v11    # "b0$iv$iv":B
    .end local v12    # "codePoint$iv$iv":I
    .end local v18    # "length":I
    .end local v19    # "b1$iv$iv":B
    .local v14, "length":I
    :goto_3c2
    add-int/2addr v7, v13

    move v4, v14

    goto :goto_3d1

    .line 227
    .end local v14    # "length":I
    .restart local v4    # "length":I
    :cond_3c5
    const v6, 0xfffd

    .local v6, "c":C
    const/4 v8, 0x0

    .line 35
    .local v8, "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v10, v4, 0x1

    .end local v4    # "length":I
    .local v10, "length":I
    aput-char v6, v3, v4

    .line 36
    nop

    .line 228
    .end local v6    # "c":C
    .end local v8    # "$i$a$-processUtf16Chars-_Utf8Kt$commonToUtf8String$1":I
    add-int/lit8 v7, v7, 0x1

    move v4, v10

    .line 230
    .end local v9    # "b0$iv":B
    .end local v10    # "length":I
    .restart local v4    # "length":I
    :goto_3d1
    nop

    .line 62
    move/from16 v6, v16

    goto/16 :goto_1c

    .line 232
    .end local v16    # "$i$f$processUtf16Chars":I
    .local v6, "$i$f$processUtf16Chars":I
    :cond_3d6
    move/from16 v16, v6

    .line 38
    .end local v5    # "$this$processUtf16Chars$iv":[B
    .end local v6    # "$i$f$processUtf16Chars":I
    .end local v7    # "index$iv":I
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v6, v4}, Ljava/lang/String;-><init>([CII)V

    return-object v5

    .line 29
    .end local v3    # "chars":[C
    .end local v4    # "length":I
    :cond_3df
    new-instance v3, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "size="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    array-length v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " beginIndex="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " endIndex="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    check-cast v3, Ljava/lang/Throwable;

    throw v3
.end method

.method public static synthetic commonToUtf8String$default([BIIILjava/lang/Object;)Ljava/lang/String;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_5

    .line 27
    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_a

    array-length p2, p0

    :cond_a
    invoke-static {p0, p1, p2}, Lokio/internal/_Utf8Kt;->commonToUtf8String([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
