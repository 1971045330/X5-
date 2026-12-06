.class public Lio/github/ybshayu/ns/LauncherApp;
.super Landroid/app/Application;
.source "LauncherApp.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private static installCrashHandler(Lio/github/ybshayu/ns/diag/FlightLog;)V
    .locals 2

    .line 54
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 55
    new-instance v1, Lio/github/ybshayu/ns/LauncherApp$1;

    invoke-direct {v1, p0, v0}, Lio/github/ybshayu/ns/LauncherApp$1;-><init>(Lio/github/ybshayu/ns/diag/FlightLog;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    goto :goto_0

    .line 64
    :catchall_0
    move-exception p0

    .line 66
    :goto_0
    return-void
.end method

.method public static versionName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 70
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 71
    :catch_0
    move-exception p0

    .line 72
    const-string p0, "?"

    return-object p0
.end method


# virtual methods
.method public onCreate()V
    .locals 6

    .line 18
    const-string v0, "processRunCount"

    const-string v1, "nisa_prefs"

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 24
    nop

    .line 26
    :try_start_0
    invoke-static {p0}, Lio/github/ybshayu/ns/diag/FlightLog;->get(Landroid/content/Context;)Lio/github/ybshayu/ns/diag/FlightLog;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    goto :goto_0

    .line 27
    :catchall_0
    move-exception v2

    const/4 v2, 0x0

    .line 29
    :goto_0
    nop

    .line 31
    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p0, v1, v3}, Lio/github/ybshayu/ns/LauncherApp;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 32
    invoke-interface {v4, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    add-int/lit8 v5, v5, 0x1

    .line 33
    :try_start_2
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 35
    goto :goto_1

    .line 34
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    const/4 v5, 0x0

    .line 36
    :goto_1
    if-eqz v2, :cond_0

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8fdb\u7a0b\u542f\u52a8 v"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lio/github/ybshayu/ns/LauncherApp;->versionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " (\u7b2c "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u6b21)"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "APP"

    invoke-virtual {v2, v4, v0}, Lio/github/ybshayu/ns/diag/FlightLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    :cond_0
    :try_start_3
    invoke-virtual {p0, v1, v3}, Lio/github/ybshayu/ns/LauncherApp;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "demoData"

    .line 43
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 45
    goto :goto_2

    .line 44
    :catchall_3
    move-exception v0

    .line 47
    :goto_2
    invoke-static {v2}, Lio/github/ybshayu/ns/LauncherApp;->installCrashHandler(Lio/github/ybshayu/ns/diag/FlightLog;)V

    .line 48
    return-void
.end method
