.class public interface abstract Landroidx/constraintlayout/core/motion/utils/TypedValues$TriggerType;
.super Ljava/lang/Object;
.source "TypedValues.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/constraintlayout/core/motion/utils/TypedValues;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "TriggerType"
.end annotation


# static fields
.field public static final CROSS:Ljava/lang/String; = "CROSS"

.field public static final KEY_WORDS:[Ljava/lang/String;

.field public static final NAME:Ljava/lang/String; = "KeyTrigger"

.field public static final NEGATIVE_CROSS:Ljava/lang/String; = "negativeCross"

.field public static final POSITIVE_CROSS:Ljava/lang/String; = "positiveCross"

.field public static final POST_LAYOUT:Ljava/lang/String; = "postLayout"

.field public static final TRIGGER_COLLISION_ID:Ljava/lang/String; = "triggerCollisionId"

.field public static final TRIGGER_COLLISION_VIEW:Ljava/lang/String; = "triggerCollisionView"

.field public static final TRIGGER_ID:Ljava/lang/String; = "triggerID"

.field public static final TRIGGER_RECEIVER:Ljava/lang/String; = "triggerReceiver"

.field public static final TRIGGER_SLACK:Ljava/lang/String; = "triggerSlack"

.field public static final TYPE_CROSS:I = 0x138

.field public static final TYPE_NEGATIVE_CROSS:I = 0x136

.field public static final TYPE_POSITIVE_CROSS:I = 0x135

.field public static final TYPE_POST_LAYOUT:I = 0x130

.field public static final TYPE_TRIGGER_COLLISION_ID:I = 0x133

.field public static final TYPE_TRIGGER_COLLISION_VIEW:I = 0x132

.field public static final TYPE_TRIGGER_ID:I = 0x134

.field public static final TYPE_TRIGGER_RECEIVER:I = 0x137

.field public static final TYPE_TRIGGER_SLACK:I = 0x131

.field public static final TYPE_VIEW_TRANSITION_ON_CROSS:I = 0x12d

.field public static final TYPE_VIEW_TRANSITION_ON_NEGATIVE_CROSS:I = 0x12f

.field public static final TYPE_VIEW_TRANSITION_ON_POSITIVE_CROSS:I = 0x12e

.field public static final VIEW_TRANSITION_ON_CROSS:Ljava/lang/String; = "viewTransitionOnCross"

.field public static final VIEW_TRANSITION_ON_NEGATIVE_CROSS:Ljava/lang/String; = "viewTransitionOnNegativeCross"

.field public static final VIEW_TRANSITION_ON_POSITIVE_CROSS:Ljava/lang/String; = "viewTransitionOnPositiveCross"


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 389
    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "viewTransitionOnCross"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "viewTransitionOnPositiveCross"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "viewTransitionOnNegativeCross"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "postLayout"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "triggerSlack"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string/jumbo v2, "triggerCollisionView"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string/jumbo v2, "triggerCollisionId"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string/jumbo v2, "triggerID"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string/jumbo v2, "positiveCross"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "negativeCross"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string/jumbo v2, "triggerReceiver"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "CROSS"

    aput-object v2, v0, v1

    sput-object v0, Landroidx/constraintlayout/core/motion/utils/TypedValues$TriggerType;->KEY_WORDS:[Ljava/lang/String;

    return-void
.end method

.method public static getId(Ljava/lang/String;)I
    .registers 3
    .param p0, "name"    # Ljava/lang/String;

    .line 424
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_bc

    :cond_8
    goto/16 :goto_92

    :sswitch_a
    const-string/jumbo v0, "triggerReceiver"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xa

    goto/16 :goto_93

    :sswitch_17
    const-string/jumbo v0, "postLayout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x3

    goto/16 :goto_93

    :sswitch_23
    const-string/jumbo v0, "viewTransitionOnCross"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_93

    :sswitch_2e
    const-string/jumbo v0, "triggerSlack"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x4

    goto :goto_93

    :sswitch_39
    const-string v0, "CROSS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xb

    goto :goto_93

    :sswitch_44
    const-string/jumbo v0, "viewTransitionOnNegativeCross"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x2

    goto :goto_93

    :sswitch_4f
    const-string/jumbo v0, "triggerCollisionView"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x5

    goto :goto_93

    :sswitch_5a
    const-string v0, "negativeCross"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x9

    goto :goto_93

    :sswitch_65
    const-string/jumbo v0, "triggerID"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    goto :goto_93

    :sswitch_70
    const-string/jumbo v0, "triggerCollisionId"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x6

    goto :goto_93

    :sswitch_7b
    const-string/jumbo v0, "viewTransitionOnPositiveCross"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_93

    :sswitch_86
    const-string/jumbo v0, "positiveCross"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x8

    goto :goto_93

    :goto_92
    move v0, v1

    :goto_93
    packed-switch v0, :pswitch_data_ee

    .line 450
    return v1

    .line 448
    :pswitch_97
    const/16 v0, 0x138

    return v0

    .line 446
    :pswitch_9a
    const/16 v0, 0x137

    return v0

    .line 444
    :pswitch_9d
    const/16 v0, 0x136

    return v0

    .line 442
    :pswitch_a0
    const/16 v0, 0x135

    return v0

    .line 440
    :pswitch_a3
    const/16 v0, 0x134

    return v0

    .line 438
    :pswitch_a6
    const/16 v0, 0x133

    return v0

    .line 436
    :pswitch_a9
    const/16 v0, 0x132

    return v0

    .line 434
    :pswitch_ac
    const/16 v0, 0x131

    return v0

    .line 432
    :pswitch_af
    const/16 v0, 0x130

    return v0

    .line 430
    :pswitch_b2
    const/16 v0, 0x12f

    return v0

    .line 428
    :pswitch_b5
    const/16 v0, 0x12e

    return v0

    .line 426
    :pswitch_b8
    const/16 v0, 0x12d

    return v0

    nop

    :sswitch_data_bc
    .sparse-switch
        -0x5f0e9e39 -> :sswitch_86
        -0x399a6b12 -> :sswitch_7b
        -0x2ee3a4eb -> :sswitch_70
        -0x26ab2f2d -> :sswitch_65
        -0x26090af5 -> :sswitch_5a
        -0x4880de1 -> :sswitch_4f
        -0x94d7ce -> :sswitch_44
        0x3d6a020 -> :sswitch_39
        0x15b9acb8 -> :sswitch_2e
        0x4d99e267 -> :sswitch_23
        0x538787ea -> :sswitch_17
        0x5b846bc7 -> :sswitch_a
    .end sparse-switch

    :pswitch_data_ee
    .packed-switch 0x0
        :pswitch_b8
        :pswitch_b5
        :pswitch_b2
        :pswitch_af
        :pswitch_ac
        :pswitch_a9
        :pswitch_a6
        :pswitch_a3
        :pswitch_a0
        :pswitch_9d
        :pswitch_9a
        :pswitch_97
    .end packed-switch
.end method
