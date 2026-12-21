Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815856;
	b=KGbEqZ2SPxwCrl2n7ipsWgbLcz18VsN/ByVD9Ru5QiOHXLCOSyCmRpeZnnEpgcNxFrRB
	 dfSUpCpgi5DCMmGqDRk92Z7DfT+vTRGdDYQnecZBj/5hPeCO/Ti8Ekk65iOXDN+UP29o4
	 fWX1ye0BaPtzoyntGQsttUSUz+lx4jn7RMPpFvphKrOLzGXog/NODmd1r2M/tjUFRQyCF
	 JWg9Q7x28rImmaw+kU/aaF+bW2B3T7Skm+hu4ZwL0+5HRTSDGPelAoM1uCjAimrBocjiZ
	 4eJH5e+ZMHxK+IttmF1OpO3GT4RYZTLRcaj40JAP909tHadCa9Bt5ZHol/hMG6W1cXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
	b=fN7ANzs1k/xhZHUqRPoiluiEuEeX/OfN6m8CROGimWZja7p795sNt9qjpU/rRQIgLyEp
	 nlK6sDeAABN1q6Zs12Q9XccfepgrRH4IEWyGoKx5czNyRNMiBiJQdKcSlntGk97kK3WF5
	 ZjrEkck5wDvDmTy/YUPCM4y0mA9Zjrph6L4yIetntjfwB19+jldj+4KSmryVvDs6R6a3U
	 ZJkGGf0TwCc/PiXjfVxXoBpFOUnigxMSvXQixUsDhlVqHWOCR4WHhpz3ly65KeZLw1A/k
	 ijCeow8vPVJsavG5/g7pBnkrVqE99hGhNaKR0/28/453KS68C0zcknf+6D8zfNEy+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yy1WCH8F;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009CD606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009CD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yy1WCH8F
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53664b4860bso39636071cf.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815855; x=1798420655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
        b=yy1WCH8FUtVazuekceELQPNpYk9kyBmDYrW9UlmbEJQvcmOvCg8qetQXI1kqXwr/Qj
         6JcWvf4HWm7meN8wCQ4ajWjpUh2GeKHhhMZjm55k31C1B5Lxh2z3cVjeYd0jZJZa716m
         Kv/xi/LTIgdtU2shYFOi4yKkJ5JkvNPYXVvpUJBX35i34hph6WI/bxSvQdGFq7X4/mmb
         yjARVjvi4K+w9lbFWFWDWNNkQ1yovwxTXcm2qWKyg+jg5F08M0UZ1AMM56JdTNMDkSCj
         B/BRCLgzVUYe6UZav+o5GoJbYFx2YFHI0DDkJOMGDTBXyec6D+NiVA/ocSTs3GYVG67V
         9uog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815855; x=1798420655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
        b=LdJz4t5Iq+GywqbDWD1EHys/JA4l6pBdiRHTgDWWg7GFwGrBYlKk/sdForFd1+1dOs
         4qvtH8BQTw17Q4JZSXeCVUGVPLuMdI1Y039k4eAEExCByl05kg/l3d+jm4wfhRPnkykn
         Uzd7PM2xpS+muw86b0/tv5hQHnOb5PgPipIjEgKGhBhasWI6nCgpFGi5q6AyS53p+nqo
         AFZE+dT/d5XUWPNl9geENcq0T27kGyBg7ul97WpU/y8x4fBotT9qYFLHsE7Rah+3aJ7n
         K9iDNMsMxcEVKwXLL4aZFFUQ6cTJpRCYQqcLaTz+Dy1vBQVPtqgh/phWc42CBhZViCHp
         ILcA==
X-Forwarded-Encrypted: i=1; AL+hErGzhXZHTUoQAQa7x9b52pvpLAAahMBb6zYm6RDBQ+KAFqS5robZ6Ve1+3Q8X7uN9LouCnrbczE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNyDVCtzC1YCBXzzGJEuKCWk5VMjaGJdcf8Jocr+HxrEL4TeRf
	wqg7iv+UEdtSMfSlkVnfBIq5pGVXW7Rf4qJXp6WJP9YSJbOEsLMqwGtf
X-Gm-Gg: AZFdTZc3AX3KKlLnPXYCYFSXCgN2mqhFOn7sFZvFZejD1lM8b8nz5ySfgYh7TecWT1i
	iSGa4D7G8tVDzPCOQiRlfrnmCyzC2atyRs+j8kmcQkMLeEofYP+8ZpToTo80NHz1kTKP/IjG2vq
	z+dPLQJUzXu0cuWXjPcSxIcWyEZY0hIwsiM3zf/mEMRQiZmNm2zLTLm5cPWzZrCufHXwZCKQjd1
	3I9eFdOU4vJrC/nXqMvy9xe5CY46INLg4u48UBMskrDvCdUmJpEjVztDWlZxqmsvZCgdXcs6hTs
	uRfkJwBgFmk277TtXBy31B43ujRqmVJTfUVDjAbA+e2vHZJZs1gQU62ThjOXupcHoJO01cK7GDx
	y2haOWhgGRfc2NFP4o9W4t5mz+Zpa2GSZZbmGUSS83xTXU/DBoESkiRSvG4Jh3cbEi7UwRqR4p9
	qOahYz3J74GBBn8PB6SPWTxO6JDKh4e4Mw6oQT2rKem4wWYR/rOJZg9oK5YPI32cb2Z47AWjCSy
	86zcvb4/tYfHiVsr8BXilegNSMt1OYnwr0yWXi9GjCeTwFCZzcOd/gXTNgC6waiC5vyaoX3VS2E
	93lWbuiuQjBAqHkcNJKhYfKgpyKLEUWZqrcMPV2PogPEA1wyTXnwTA8DYA6f/8sF9xqFn5xNC4+
	srSo8ZrWrx0hD6UMJa6ixopKvCmjTKA==
X-Received: by 2002:ac8:5dd1:0:b0:55e:b00b:5cd5 with SMTP id d75a77b69052e-5606a73016bmr100362551cf.75.1797815854930;
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ALSA: hda: Protect the codec connection-list cache with a mutex
Date: Mon, 21 Dec 2026 01:17:16 +0000
Message-ID: <20261221011723.18120-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

codec->conn_list is looked up, filled and modified without locking,
and the codec proc file reads it via snd_hda_get_conn_list() and keeps
using the returned pointer. Concurrent proc readers missing the cache
replace each other's entry, and unbind or a driver override can free
it while a reader still uses it (use-after-free). The unlocked list
updates can also corrupt the list.

Add a mutex for the cache, keep an entry added by a concurrent miss
instead of replacing it, copy the list under the lock in
snd_hda_get_connections(), and use that from proc.

Found by static analysis.

Fixes: 8b2c7a5c404d ("ALSA: hda - Add In-driver connection info")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 include/sound/hda_codec.h |  1 +
 sound/hda/common/codec.c  | 60 ++++++++++++++++++++++++++-------------
 sound/hda/common/proc.c   | 13 +++++++--
 3 files changed, 52 insertions(+), 22 deletions(-)

diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
index c7f29ad64..db91c3aab 100644
--- a/include/sound/hda_codec.h
+++ b/include/sound/hda_codec.h
@@ -206,6 +206,7 @@ struct hda_codec {
 	struct snd_array nids;		/* list of mapped mixer elements */
 
 	struct list_head conn_list;	/* linked-list of connection-list */
+	struct mutex conn_list_lock;	/* protects conn_list */
 
 	struct mutex spdif_mutex;
 	struct mutex control_mutex;
diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1c6..77800ea7a 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -135,6 +135,7 @@ static int add_conn_list(struct hda_codec *codec, hda_nid_t nid, int len,
 
 static void remove_conn_list(struct hda_codec *codec)
 {
+	guard(mutex)(&codec->conn_list_lock);
 	while (!list_empty(&codec->conn_list)) {
 		struct hda_conn_list *p;
 		p = list_first_entry(&codec->conn_list, typeof(*p), list);
@@ -158,8 +159,17 @@ static int read_and_add_raw_conns(struct hda_codec *codec, hda_nid_t nid)
 			return -ENOMEM;
 		len = snd_hda_get_raw_connections(codec, nid, result, len);
 	}
-	if (len >= 0)
-		len = snd_hda_override_conn_list(codec, nid, len, result);
+	if (len >= 0) {
+		guard(mutex)(&codec->conn_list_lock);
+		/*
+		 * A concurrent caller may have added the entry meanwhile; keep
+		 * it, as its list may still be in use.
+		 */
+		if (lookup_conn_list(codec, nid))
+			len = 0;
+		else
+			len = add_conn_list(codec, nid, len, result);
+	}
 	if (result != list)
 		kfree(result);
 	return len;
@@ -178,7 +188,8 @@ static int read_and_add_raw_conns(struct hda_codec *codec, hda_nid_t nid)
  *
  * Note that the returned pointer isn't protected against the list
  * modification.  If snd_hda_override_conn_list() might be called
- * concurrently, protect with a mutex appropriately.
+ * concurrently, protect with a mutex appropriately, or use
+ * snd_hda_get_connections() to get a copy instead.
  */
 int snd_hda_get_conn_list(struct hda_codec *codec, hda_nid_t nid,
 			  const hda_nid_t **listp)
@@ -190,11 +201,13 @@ int snd_hda_get_conn_list(struct hda_codec *codec, hda_nid_t nid,
 		const struct hda_conn_list *p;
 
 		/* if the connection-list is already cached, read it */
-		p = lookup_conn_list(codec, nid);
-		if (p) {
-			if (listp)
-				*listp = p->conns;
-			return p->len;
+		scoped_guard(mutex, &codec->conn_list_lock) {
+			p = lookup_conn_list(codec, nid);
+			if (p) {
+				if (listp)
+					*listp = p->conns;
+				return p->len;
+			}
 		}
 		if (snd_BUG_ON(added))
 			return -EINVAL;
@@ -222,19 +235,26 @@ EXPORT_SYMBOL_GPL(snd_hda_get_conn_list);
 int snd_hda_get_connections(struct hda_codec *codec, hda_nid_t nid,
 			    hda_nid_t *conn_list, int max_conns)
 {
-	const hda_nid_t *list;
-	int len = snd_hda_get_conn_list(codec, nid, &list);
+	const struct hda_conn_list *p;
+	int len;
 
-	if (len > 0 && conn_list) {
-		if (len > max_conns) {
-			codec_err(codec, "Too many connections %d for NID 0x%x\n",
-				   len, nid);
-			return -EINVAL;
-		}
-		memcpy(conn_list, list, len * sizeof(hda_nid_t));
-	}
+	/* make sure that the list is cached */
+	len = snd_hda_get_conn_list(codec, nid, NULL);
+	if (len <= 0 || !conn_list)
+		return len;
 
-	return len;
+	/* copy under the lock, as the entry may be replaced or freed */
+	guard(mutex)(&codec->conn_list_lock);
+	p = lookup_conn_list(codec, nid);
+	if (!p)
+		return -ENOENT;
+	if (p->len > max_conns) {
+		codec_err(codec, "Too many connections %d for NID 0x%x\n",
+			   p->len, nid);
+		return -EINVAL;
+	}
+	memcpy(conn_list, p->conns, p->len * sizeof(hda_nid_t));
+	return p->len;
 }
 EXPORT_SYMBOL_GPL(snd_hda_get_connections);
 
@@ -255,6 +275,7 @@ int snd_hda_override_conn_list(struct hda_codec *codec, hda_nid_t nid, int len,
 {
 	struct hda_conn_list *p;
 
+	guard(mutex)(&codec->conn_list_lock);
 	p = lookup_conn_list(codec, nid);
 	if (p) {
 		list_del(&p->list);
@@ -931,6 +952,7 @@ snd_hda_codec_device_init(struct hda_bus *bus, unsigned int codec_addr,
 	snd_array_init(&codec->spdif_out, sizeof(struct hda_spdif_out), 16);
 	snd_array_init(&codec->verbs, sizeof(struct hda_verb *), 8);
 	INIT_LIST_HEAD(&codec->conn_list);
+	mutex_init(&codec->conn_list_lock);
 	INIT_LIST_HEAD(&codec->pcm_list_head);
 	INIT_DELAYED_WORK(&codec->jackpoll_work, hda_jackpoll_work);
 	snd_refcount_init(&codec->pcm_ref);
diff --git a/sound/hda/common/proc.c b/sound/hda/common/proc.c
index 3dabdb418..ce026965b 100644
--- a/sound/hda/common/proc.c
+++ b/sound/hda/common/proc.c
@@ -601,7 +601,7 @@ static void print_conn_list(struct snd_info_buffer *buffer,
 			    int conn_len)
 {
 	int c, curr = -1;
-	const hda_nid_t *list;
+	hda_nid_t *list __free(kfree) = NULL;
 	int cache_len;
 
 	if (conn_len > 1 &&
@@ -622,9 +622,16 @@ static void print_conn_list(struct snd_info_buffer *buffer,
 	}
 
 	/* Get Cache connections info */
-	cache_len = snd_hda_get_conn_list(codec, nid, &list);
+	cache_len = snd_hda_get_connections(codec, nid, NULL, 0);
+	if (cache_len > 0) {
+		list = kmalloc_objs(hda_nid_t, cache_len);
+		if (!list)
+			return;
+		cache_len = snd_hda_get_connections(codec, nid, list, cache_len);
+	}
 	if (cache_len >= 0 && (cache_len != conn_len ||
-			      memcmp(list, conn, conn_len * sizeof(*conn)) != 0)) {
+			      (cache_len &&
+			       memcmp(list, conn, conn_len * sizeof(*conn))))) {
 		snd_iprintf(buffer, "  In-driver Connection: %d\n", cache_len);
 		if (cache_len > 0) {
 			snd_iprintf(buffer, "    ");
-- 
2.34.1

