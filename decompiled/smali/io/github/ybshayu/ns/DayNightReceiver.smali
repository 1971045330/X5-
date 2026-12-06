.class public Lio/github/ybshayu/ns/DayNightReceiver;
.super Landroid/content/BroadcastReceiver;
.source "DayNightReceiver.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.hsae.auto.ACTION_DAY_NIGHT_MODE"

.field private static final EXTRA_AT_NIGHT:Ljava/lang/String; = "com.hsae.auto.EXTRA_BE_AT_NIGHT"

.field private static final EXTRA_BRIGHTNESS:Ljava/lang/String; = "com.hsae.auto.EXTRA_BRIGHTNESS_VALUE"

.field private static final TAG:Ljava/lang/String; = "DayNightReceiver"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .line 26
    const-string v0, "com.hsae.auto.EXTRA_BRIGHTNESS_VALUE"

    const-string v1, "day_night_mode"

    const-string v2, "com.hsae.auto.EXTRA_BE_AT_NIGHT"

    if-nez p2, :cond_0

    return-void

    .line 28
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 29
    const-string v4, "com.hsae.auto.ACTION_DAY_NIGHT_MODE"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-void

    .line 32
    :cond_1
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x0

    :try_start_0
    invoke-virtual {p2, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 35
    invoke-virtual {p2, v2, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v2

    .line 38
    :cond_2
    goto :goto_0

    .line 37
    :catchall_0
    move-exception v2

    .line 40
    :goto_0
    const/4 v2, 0x1

    if-nez v3, :cond_6

    .line 42
    :try_start_1
    invoke-virtual {p2, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 43
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 44
    instance-of v5, v1, Ljava/lang/Integer;

    if-eqz v5, :cond_4

    .line 45
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v2, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object v3, v1

    goto :goto_2

    .line 46
    :cond_4
    instance-of v5, v1, Ljava/lang/Boolean;

    if-eqz v5, :cond_5

    .line 47
    check-cast v1, Ljava/lang/Boolean;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v3, v1

    .line 51
    :cond_5
    :goto_2
    goto :goto_3

    .line 50
    :catchall_1
    move-exception v1

    .line 54
    :cond_6
    :goto_3
    if-nez v3, :cond_9

    .line 56
    :try_start_2
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 57
    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 58
    if-ltz p2, :cond_8

    const/4 v0, 0x5

    if-gt p2, v0, :cond_7

    const/4 v4, 0x1

    :cond_7
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v3, p2

    .line 61
    :cond_8
    goto :goto_4

    .line 60
    :catchall_2
    move-exception p2

    .line 63
    :cond_9
    :goto_4
    if-nez v3, :cond_a

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 65
    :cond_a
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Day/Night mode changed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "NIGHT"

    goto :goto_5

    :cond_b
    const-string v0, "DAY"

    :goto_5
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "DayNightReceiver"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    invoke-static {p1}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u663c\u591c\u5e7f\u64ad \u2192 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "\u591c\u95f4"

    goto :goto_6

    :cond_c
    const-string v0, "\u65e5\u95f4"

    :goto_6
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 66
    const-string v0, "DN"

    invoke-virtual {p1, v0, p2}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Lio/github/ybshayu/ns/ThemeState;->setNight(Z)V

    .line 69
    return-void
.end method
