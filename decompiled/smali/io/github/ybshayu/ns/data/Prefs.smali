.class public final Lio/github/ybshayu/ns/data/Prefs;
.super Ljava/lang/Object;
.source "Prefs.java"


# static fields
.field private static final DEFAULT_SCENES:[Z

.field private static final FILE:Ljava/lang/String; = "nisa_prefs"

.field private static final K_APP_HIDDEN:Ljava/lang/String; = "appHidden"

.field private static final K_APP_ORDER:Ljava/lang/String; = "appOrder"

.field private static final K_FAV:Ljava/lang/String; = "favApps"

.field private static final K_HOME_PAGE:Ljava/lang/String; = "homePage"

.field private static final K_MINIM_EXPAND:Ljava/lang/String; = "minimExpand"

.field private static final K_MINIM_SLOTS:Ljava/lang/String; = "minimSlots"

.field private static final K_NAVINFO_CARDS:Ljava/lang/String; = "navInfoCards"

.field private static final K_NAVINFO_INFO:Ljava/lang/String; = "navInfoInfo"

.field private static final K_NAV_MODE:Ljava/lang/String; = "navWallpaperMode"

.field private static final K_SCENES:Ljava/lang/String; = "scenes"

.field private static final K_USER_COLOR:Ljava/lang/String; = "userColors"

.field private static final K_WEA_ADCODE:Ljava/lang/String; = "weaAdcode"

.field private static final K_WEA_CACHE:Ljava/lang/String; = "weaCache"

.field private static final K_WEA_CITY:Ljava/lang/String; = "weaCity"

.field private static final K_WEA_MANUAL_ADCODE:Ljava/lang/String; = "weaManualAdcode"

.field private static final K_WEA_MANUAL_NAME:Ljava/lang/String; = "weaManualName"

.field private static final K_WP_DAY:Ljava/lang/String; = "wallpaperDay"

.field private static final K_WP_LIST:Ljava/lang/String; = "wallpaperList"

.field private static final K_WP_MODE:Ljava/lang/String; = "wallpaperMode"

.field private static final K_WP_NIGHT:Ljava/lang/String; = "wallpaperNight"

.field private static final K_WP_PRESET_DAY:Ljava/lang/String; = "wpPresetDay"

.field private static final K_WP_PRESET_NIGHT:Ljava/lang/String; = "wpPresetNight"

.field public static final WP_AUTO:I = 0x0

.field public static final WP_DAY:I = 0x1

.field public static final WP_NIGHT:I = 0x2


# instance fields
.field private final sp:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 115
    const/4 v0, 0x6

    new-array v0, v0, [Z

    fill-array-data v0, :array_0

    sput-object v0, Lio/github/ybshayu/ns/data/Prefs;->DEFAULT_SCENES:[Z

    return-void

    nop

    :array_0
    .array-data 1
        0x1t
        0x0t
        0x1t
        0x0t
        0x1t
        0x1t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    const-string v0, "nisa_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    .line 36
    return-void
.end method

.method private readPkgList(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 190
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 192
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v3, "[]"

    invoke-interface {v2, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 193
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p1, v2, :cond_1

    .line 194
    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    .line 195
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 198
    :cond_1
    goto :goto_1

    .line 197
    :catchall_0
    move-exception p1

    .line 199
    :goto_1
    return-object v0
.end method

.method private writePkgList(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 203
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 204
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 205
    :cond_0
    iget-object p2, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 206
    return-void
.end method


# virtual methods
.method public clearWallpaperImage(Z)V
    .locals 1

    .line 61
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lio/github/ybshayu/ns/data/Prefs;->setWallpaperImage(ZLjava/lang/String;)V

    .line 62
    return-void
.end method

.method public getAppOrder()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 172
    const-string v0, "appOrder"

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/Prefs;->readPkgList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getFavApps()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v3, "favApps"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 126
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 127
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    .line 128
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 131
    :cond_1
    goto :goto_1

    .line 130
    :catchall_0
    move-exception v1

    .line 132
    :goto_1
    return-object v0
.end method

.method public getHiddenApps()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 181
    const-string v0, "appHidden"

    invoke-direct {p0, v0}, Lio/github/ybshayu/ns/data/Prefs;->readPkgList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public getHomePage()I
    .locals 3

    .line 259
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "homePage"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getMinimExpand()I
    .locals 3

    .line 283
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "minimExpand"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getMinimSlots()Ljava/lang/String;
    .locals 3

    .line 274
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "minimSlots"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNavDim()Z
    .locals 3

    .line 232
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "navWallpaperMode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getNavInfoOn(I)Z
    .locals 2

    .line 246
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const-string p1, "navInfoInfo"

    goto :goto_0

    :cond_0
    const-string p1, "navInfoCards"

    :goto_0
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getScenario(I)Z
    .locals 4

    .line 104
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object v1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v2, "scnGoHomeOff"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 105
    iget-object v1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 106
    const-string v1, "scenes1"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 108
    :cond_0
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scenes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lio/github/ybshayu/ns/data/Prefs;->DEFAULT_SCENES:[Z

    aget-boolean p1, v2, p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getUserColors()[I
    .locals 6

    .line 212
    const/16 v0, 0xa

    new-array v1, v0, [I

    .line 214
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    iget-object v3, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v4, "userColors"

    const-string v5, "[]"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 215
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 216
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONArray;->optInt(II)I

    move-result v5

    aput v5, v1, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 215
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 219
    :cond_0
    goto :goto_1

    .line 218
    :catchall_0
    move-exception v0

    .line 220
    :goto_1
    return-object v1
.end method

.method public getWallpaperImage(Z)Ljava/lang/String;
    .locals 2

    .line 53
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    if-eqz p1, :cond_0

    const-string p1, "wallpaperNight"

    goto :goto_0

    :cond_0
    const-string p1, "wallpaperDay"

    :goto_0
    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getWallpaperList()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 76
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v3, "wallpaperList"

    const-string v4, "[]"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 77
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_0
    goto :goto_1

    .line 78
    :catchall_0
    move-exception v1

    .line 80
    :goto_1
    return-object v0
.end method

.method public getWallpaperMode()I
    .locals 3

    .line 66
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "wallpaperMode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getWallpaperPreset(Z)I
    .locals 2

    .line 42
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    if-eqz p1, :cond_0

    const-string v1, "wpPresetNight"

    goto :goto_0

    :cond_0
    const-string v1, "wpPresetDay"

    .line 43
    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x3

    goto :goto_1

    .line 44
    :cond_1
    const/4 p1, 0x0

    .line 42
    :goto_1
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getWeatherAdcode()I
    .locals 3

    .line 313
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "weaAdcode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getWeatherCache()Ljava/lang/String;
    .locals 3

    .line 330
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "weaCache"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWeatherCity()Ljava/lang/String;
    .locals 3

    .line 321
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "weaCity"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWeatherManualAdcode()I
    .locals 3

    .line 299
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "weaManualAdcode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getWeatherManualName()Ljava/lang/String;
    .locals 3

    .line 303
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "weaManualName"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isFav(Ljava/lang/String;)Z
    .locals 1

    .line 157
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/Prefs;->getFavApps()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public setAppOrder(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 176
    const-string v0, "appOrder"

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->writePkgList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 177
    return-void
.end method

.method public setFavApps(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 136
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 137
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 138
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "favApps"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 139
    return-void
.end method

.method public setHiddenApps(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 185
    const-string v0, "appHidden"

    invoke-direct {p0, v0, p1}, Lio/github/ybshayu/ns/data/Prefs;->writePkgList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 186
    return-void
.end method

.method public setHomePage(I)V
    .locals 2

    .line 263
    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-le p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    .line 264
    :cond_1
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "homePage"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 265
    return-void
.end method

.method public setMinimExpand(I)V
    .locals 2

    .line 287
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "minimExpand"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 288
    return-void
.end method

.method public setMinimSlots(Ljava/lang/String;)V
    .locals 2

    .line 278
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "minimSlots"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 279
    return-void
.end method

.method public setNavDim(Z)V
    .locals 2

    .line 236
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "navWallpaperMode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 237
    return-void
.end method

.method public setNavInfoOn(IZ)V
    .locals 2

    .line 250
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const-string p1, "navInfoInfo"

    goto :goto_0

    :cond_0
    const-string p1, "navInfoCards"

    :goto_0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 251
    return-void
.end method

.method public setScenario(IZ)V
    .locals 3

    .line 112
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scenes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    return-void
.end method

.method public setUserColors([I)V
    .locals 4

    .line 224
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 225
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p1, v2

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 226
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "userColors"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 227
    return-void
.end method

.method public setWallpaperImage(ZLjava/lang/String;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string p1, "wallpaperNight"

    goto :goto_0

    :cond_0
    const-string p1, "wallpaperDay"

    :goto_0
    if-nez p2, :cond_1

    const-string p2, ""

    :cond_1
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 58
    return-void
.end method

.method public setWallpaperList(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 84
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 85
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 86
    :cond_0
    iget-object p1, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wallpaperList"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 87
    return-void
.end method

.method public setWallpaperMode(I)V
    .locals 2

    .line 70
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "wallpaperMode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    return-void
.end method

.method public setWallpaperPreset(ZI)V
    .locals 1

    .line 48
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_0

    const-string p1, "wpPresetNight"

    goto :goto_0

    :cond_0
    const-string p1, "wpPresetDay"

    :goto_0
    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 49
    return-void
.end method

.method public setWeatherAdcode(I)V
    .locals 2

    .line 317
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "weaAdcode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 318
    return-void
.end method

.method public setWeatherCache(Ljava/lang/String;)V
    .locals 2

    .line 334
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "weaCache"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 335
    return-void
.end method

.method public setWeatherCity(Ljava/lang/String;)V
    .locals 2

    .line 325
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "weaCity"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 326
    return-void
.end method

.method public setWeatherManual(ILjava/lang/String;)V
    .locals 2

    .line 307
    iget-object v0, p0, Lio/github/ybshayu/ns/data/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "weaManualAdcode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 308
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    const-string v0, "weaManualName"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 309
    return-void
.end method

.method public toggleFav(Ljava/lang/String;)Z
    .locals 2

    .line 143
    invoke-virtual {p0}, Lio/github/ybshayu/ns/data/Prefs;->getFavApps()Ljava/util/ArrayList;

    move-result-object v0

    .line 145
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 146
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 147
    const/4 p1, 0x0

    goto :goto_0

    .line 149
    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 150
    const/4 p1, 0x1

    .line 152
    :goto_0
    invoke-virtual {p0, v0}, Lio/github/ybshayu/ns/data/Prefs;->setFavApps(Ljava/util/ArrayList;)V

    .line 153
    return p1
.end method
