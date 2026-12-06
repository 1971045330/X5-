.class public final Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;
.super Ljava/lang/Object;
.source "VehicleProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/ybshayu/ns/data/VehicleProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppCtx"
.end annotation


# static fields
.field private static sCtx:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 187
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get()Landroid/content/Context;
    .locals 1

    .line 191
    sget-object v0, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->sCtx:Landroid/content/Context;

    return-object v0
.end method

.method public static set(Landroid/content/Context;)V
    .locals 0

    .line 195
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lio/github/ybshayu/ns/data/VehicleProvider$AppCtx;->sCtx:Landroid/content/Context;

    .line 196
    return-void
.end method
