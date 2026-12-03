.class public final Lcom/droidhang/promo/PromoRedeemer;
.super Ljava/lang/Object;
.source "PromoRedeemer.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private act:Landroid/app/Activity;

.field private gl:Landroid/opengl/GLSurfaceView;

.field private input:Landroid/widget/EditText;

.field private mode:I

.field private str:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILandroid/app/Activity;Landroid/opengl/GLSurfaceView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/droidhang/promo/PromoRedeemer;->mode:I

    iput-object p2, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Landroid/widget/EditText;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/droidhang/promo/PromoRedeemer;->mode:I

    iput-object p1, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    iput-object p3, p0, Lcom/droidhang/promo/PromoRedeemer;->input:Landroid/widget/EditText;

    return-void
.end method

.method public static applyPending(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;)V
    .locals 5

    const-string v0, "ph_promo"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "pc"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "pk"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "pg"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-gtz v2, :cond_go

    if-gtz v3, :cond_go

    if-gtz v4, :cond_go

    return-void

    :cond_go
    new-instance v0, Lcom/droidhang/promo/PromoRedeemer;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0, p1}, Lcom/droidhang/promo/PromoRedeemer;-><init>(ILandroid/app/Activity;Landroid/opengl/GLSurfaceView;)V

    invoke-virtual {p1, v0}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static isPromoTitle(Ljava/lang/String;)Z
    .locals 2

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "promo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "\u043f\u0440\u043e\u043c\u043e"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "\u514c\u63db"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "gift"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "kode"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const-string v1, "code"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_yes

    const/4 v0, 0x0

    return v0

    :cond_yes
    const/4 v0, 0x1

    return v0
.end method

.method public static redeem(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Ljava/lang/String;)V
    .locals 2

    const-string v0, "Memeriksa kode promo..."

    invoke-static {p0, v0}, Lcom/droidhang/promo/PromoRedeemer;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    new-instance v0, Lcom/droidhang/promo/PromoRedeemer;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lcom/droidhang/promo/PromoRedeemer;-><init>(ILandroid/app/Activity;Landroid/opengl/GLSurfaceView;)V

    iput-object p2, v0, Lcom/droidhang/promo/PromoRedeemer;->str:Ljava/lang/String;

    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    new-instance v0, Lcom/droidhang/promo/PromoRedeemer;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/droidhang/promo/PromoRedeemer;-><init>(ILandroid/app/Activity;Landroid/opengl/GLSurfaceView;)V

    iput-object p1, v0, Lcom/droidhang/promo/PromoRedeemer;->str:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method private grant()V
    .locals 7

    iget-object v0, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    const-string v1, "ph_promo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pc"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v1, "pk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v1, "pg"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pc"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "pk"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "pg"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    if-lez v4, :cond_nok

    invoke-static {v4}, Lcom/hz/game/be/sns/DHFacebook;->nOnGetMyInfoSucceed(I)V

    :cond_nok
    if-lez v5, :cond_nog

    invoke-static {v5}, Lcom/hz/game/be/sns/DHFacebook;->nOnGetFriendsInfoSucceed(I)V

    :cond_nog
    iget-object v6, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    invoke-static {v3, v6}, Lcom/hz/game/be/util/BEUtil;->addCoins(ILandroid/opengl/GLSurfaceView;)V

    return-void
.end method

.method private work()V
    .locals 12

    const-string v9, "Tidak bisa terhubung ke server. Periksa internet lalu coba lagi."

    :try_start_0
    iget-object v0, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    const-string v1, "ph_promo"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "did"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_have_did

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "did"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_have_did
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "p_code"

    iget-object v4, p0, Lcom/droidhang/promo/PromoRedeemer;->str:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "p_device"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/net/URL;

    const-string v4, "https://xuugqcvifslxaikszjfi.supabase.co/rest/v1/rpc/redeem_promo_code_device"

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    const-string v4, "POST"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v4, 0x3a98

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x4e20

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v4, "apikey"

    const-string v5, "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh1dWdxY3ZpZnNseGFpa3N6amZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYyMTUyMjEsImV4cCI6MjExMTc5MTIyMX0.95F-7YumEm0dRqmGreIL-X9CKNwS11a3WWQ_jY4JCBo"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Authorization"

    const-string v5, "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh1dWdxY3ZpZnNseGFpa3N6amZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTYyMTUyMjEsImV4cCI6MjExMTc5MTIyMX0.95F-7YumEm0dRqmGreIL-X9CKNwS11a3WWQ_jY4JCBo"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "Content-Type"

    const-string v5, "application/json"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    const-string v5, "UTF-8"

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0x190

    if-lt v4, v5, :cond_ok_stream

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    goto :cond_have_stream

    :cond_ok_stream
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    :cond_have_stream
    const-string v5, ""

    if-eqz v4, :cond_no_body

    new-instance v6, Ljava/util/Scanner;

    const-string v7, "UTF-8"

    invoke-direct {v6, v4, v7}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const-string v7, "\\A"

    invoke-virtual {v6, v7}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Scanner;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_no_body

    invoke-virtual {v6}, Ljava/util/Scanner;->next()Ljava/lang/String;

    move-result-object v5

    :cond_no_body
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v7, "ok"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_fail

    const-string v7, "reward"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const/4 v6, 0x0

    const-string v8, "coins"

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const-string v10, "crystals"

    invoke-virtual {v7, v10, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const-string v11, "goblin_coins"

    invoke-virtual {v7, v11, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Berhasil! Crystal +"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", Coins +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", Coins Goblin +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v2, "pc"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    add-int/2addr v3, v8

    const-string v2, "pk"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v10

    const-string v2, "pg"

    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    add-int/2addr v5, v7

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "pc"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "pk"

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "pg"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    new-instance v2, Lcom/droidhang/promo/PromoRedeemer;

    const/4 v3, 0x2

    iget-object v4, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    iget-object v5, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    invoke-direct {v2, v3, v4, v5}, Lcom/droidhang/promo/PromoRedeemer;-><init>(ILandroid/app/Activity;Landroid/opengl/GLSurfaceView;)V

    iget-object v3, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    invoke-virtual {v3, v2}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    goto :cond_done

    :cond_fail
    const-string v2, "ok"

    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_has_ok

    const-string v9, "Layanan kode promo belum siap. Hubungi admin."

    goto :cond_done

    :cond_has_ok
    const-string v2, "message"

    const-string v3, "Token tidak valid."

    invoke-virtual {v6, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_done
    iget-object v0, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    invoke-static {v0, v9}, Lcom/droidhang/promo/PromoRedeemer;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    goto :cond_done
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/droidhang/promo/PromoRedeemer;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/droidhang/promo/PromoRedeemer;->gl:Landroid/opengl/GLSurfaceView;

    invoke-static {v1, v2, v0}, Lcom/droidhang/promo/PromoRedeemer;->redeem(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 3

    iget v0, p0, Lcom/droidhang/promo/PromoRedeemer;->mode:I

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/droidhang/promo/PromoRedeemer;->work()V

    return-void

    :cond_1
    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    iget-object v1, p0, Lcom/droidhang/promo/PromoRedeemer;->act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/droidhang/promo/PromoRedeemer;->str:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-static {v1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/droidhang/promo/PromoRedeemer;->grant()V

    return-void
.end method


.method public static interceptDialog(Lorg/cocos2dx/lib/Cocos2dxEditBoxDialog;Ljava/lang/String;)Z
    .locals 3

    invoke-virtual {p0}, Lorg/cocos2dx/lib/Cocos2dxEditBoxDialog;->getDlgTitle()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/droidhang/promo/PromoRedeemer;->isPromoTitle(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_yes

    const/4 v0, 0x0

    return v0

    :cond_yes
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_act

    const/4 v0, 0x0

    return v0

    :cond_act
    check-cast v0, Landroid/app/Activity;

    if-nez p1, :cond_txt

    const/4 v1, 0x1

    return v1

    :cond_txt
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_go

    const/4 v1, 0x1

    return v1

    :cond_go
    invoke-static {}, Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;->getPromoView()Lorg/cocos2dx/lib/Cocos2dxGLSurfaceView;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/droidhang/promo/PromoRedeemer;->redeem(Landroid/app/Activity;Landroid/opengl/GLSurfaceView;Ljava/lang/String;)V

    const/4 v1, 0x1

    return v1
.end method
