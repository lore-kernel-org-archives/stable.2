Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133776;
	b=3VCMFe4QQ4U9PJ6Jlp3dJ3I0jHit6yFYgBPUOnVJwfiQh01HaMKB9z1rtH0LaNGMu+mf
	 8iQh8GOZNp688t8iVlxp0Hv+pxvz6dKQMILRPQD8UBw5zdx/0erEkS6FUtE9sMaUKsY36
	 2OxF8DL56BMDnI4Qot8CTqQHuB5+KMEAXTj+kC08TN84n7/c5+tavfhiX3nfgFLjkOBVT
	 7GIR+qd7+b8KKNw4B1uVa4NMNptyPJ8yoix0eRFeb44bBy6K2x8PPti7x8lWeMVq97Ji+
	 WrYgye/Jte5rN9UjezYaT9HKeQkJ+QiR+83mOIwrlMt3xbBdrr6teMEGtRFhh7Ru0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
	b=gewKqQP2VoAdTlVkDk54U0cjdH0970h4YKPlC571v9mPLEiOUWGxJxryhxZaECv5IEfz
	 Nwxk3q/7SVIlAbj1/b+vVDbdjTRlw5zbbt93RRhm6QMQcqPra5kjqc1bBUhtzZcyxEss7
	 Y8ggcId4GpezCxA0nqsKIBPrpT5YfhSQJkGPuPrMTL1uXniBjny5Ox4l1cLk0J3DT8Bnk
	 SD0xoWxFsR13ylk1W9erhMHOa7e21r4Ftf3R7Mizf+MTMiFGPNXxc9DM66qBKpQQTW/wm
	 IcnwPg7Gucg2S57Vuhw/jtBeeIlRWkhkyqmUrypDBRFDsdKD8FYxQrznkmETUla2qRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7qdUvhG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5EDE606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5EDE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7qdUvhG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so28120115e9.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 09:36:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133774; x=1798738574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=o7qdUvhGo8NiFzErNFQTKvs6uDrmrRKZvENii1Bo69gV9e/UEsHhs8FLNBRPmGIPet
         u+jUmLSKguhoUcuOD+dULtZ6NZrEIPakatzd7UxEZyTzPtjnpHH7hu+FcRWfD+VnZEbo
         +OVtcFj/NsENkKCebSwIgpIAbHRNQI98V1TpKz1VXI1AdlAnUbU8tQL0SkKwKU5hktqd
         ny5xjCIMp+XtXQY8hbTkfVFkGQngrRudiynkl0IkzjCLEkYpIU8yNYLQLlIiYEYTNXw0
         hJRmgxeWbarZkzr+fUhiiENjkHmUX30wx9pFX4d8OJ42zSfQDT3DAtwI364K6gwY47Vv
         5Ijg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133774; x=1798738574;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JaGhmWP0EqLrxqKyO+5nSsLl2UcvnUNAxTujhfIuvOI=;
        b=d/WwBUIMI7CZMru0lJAXk4xnQpGl7YWISWf17zqKVAfBpPFSIV+ignWMCKFL94gh1v
         5/mvZZoPUnHyOUER5duk4TKO+M8PiYVCKRh0XxYJ7E3ZkrEED1MznaIhXW3MDDz9iikG
         9dQ4xtGpAh/KrQlEY6V4S/RdphomlW7Cov7Ap3AC8hsXx1v3Tz87Yg7QRSXUGK98up9Y
         nFwLXzzVA3Tb50+A1Ae5sr+A4FL8dZDSlmUoOrYSAcuAeQeu4yzjF1aJIVcZorceHYwX
         gucq39QVk9h594JYf6cCrGnruH2bnOJa5zzhaAZT+3yZM4989F3cEuJJO9eDZrJVxqGf
         yRmg==
X-Forwarded-Encrypted: i=1; AL+hErH9Kg8ZdEQtRM+92GLi5ALKW8OBIdy/DG8d1/93wTA4Bt1P7K525oAzHtGPDleahkumY6MbP9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZVW0Egdk78f0D6LQXlZclL3hiZS7iTD0RprKrG/+SsIOVtmcu
	3FTBPwC3U40C+Io0xf+D1Sk4wxwAb7fosghD2Y2TX2IOcAujAdWySVI=
X-Gm-Gg: AZFdTZcJKRB6ldIuF7P6iiovpMBapHnA3VS9uZUHlrnS3ulGeLOM3p3uJy6d7GnTNNv
	QtC3cyCDUPHA6kQrj9oyoYgvH2P0FGpWGNwapRuSKU0N88pCgCkKjllFgtikz48a70ny/POxJn8
	yT6BMCFxWPa4yhuHWpcFjaiPc1G26ecd4l8GxBKa1PAMwKar1ez9I5Hju/XFf4DVEvbVT3ZQiXN
	4Wlk05tosedTQQbcSfeilmTDVNOIZxRh58Ef71p7dWZ1FQSP+Qqoen9JvbZ21zXdQpBOMuJdrbk
	QFoa66M63nuDo+/rG3HGadvttQpeXNJVvkX2J/9/WPTrwxqcs8XGzkvjaPwm0X2G7RphvM/hFbE
	N5y3zs2nth3g8m9+uJItqKxDJPaV6pO4QICRol3vZmn7ayv1VB9EPSo62yOewqR9ZLoAuIXCVOo
	BPD3aXO8aeU7TvmD4DJ8GHsvbMaAZhC/kLRzzuiBRxitnzFjEqEKaQmCEc/34O9g2qFVUUwWg3W
	nFGnczukxTT4B8YqRT856GXdNTb+VnHGL5OrVW4Ya+NJcJpcwiIcjJhzCuvlpUIb+hR29yRwakY
	p0PUjA9yLLjWLoE5CWEprOKYq2/2bMmgsllt
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr118349655e9.19.1798133773864;
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d53sm39532055f8f.56.2026.12.24.09.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:36:13 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: robin@protonic.nl,
	o.rempel@pengutronix.de,
	kernel@pengutronix.de,
	socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-can@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Date: Thu, 24 Dec 2026 17:36:04 +0000
Message-ID: <20261224173604.2361657-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
NETDEV_UNREGISTER, but does not cancel the address-claim timers.
ECUs that have started an address claim but whose timer has not yet
fired are only on the priv->ecus list, not in priv->ents[], so they
are missed by the unmap loop.

The pending timer holds a kref on the ECU, keeping the ECU, priv, and
ndev structures pinned until the timer eventually fires.  While the
rx_kref guard in j1939_ecu_map_locked() prevents re-mapping after
teardown, the stale timer still delays resource release.

Cancel the address-claim timers for all ECUs on priv->ecus.  To avoid
an ABBA deadlock with softirq_expiry_lock on PREEMPT_RT, pin each ECU
under the lock with an extra kref, then cancel the timers locklessly.
Use list_for_each_entry_safe() when releasing the extra pins because
j1939_ecu_put() may free and unlink the ECU.  Also reset ecu->addr to
J1939_IDLE_ADDR so the address can be re-claimed cleanly.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
  - Cancel timers outside priv->lock to avoid ABBA deadlock with
    softirq_expiry_lock on PREEMPT_RT [sashiko High]
  - Reset ecu->addr to J1939_IDLE_ADDR under lock [sashiko Medium]
  - Fix commit message: rx_kref guard prevents re-mapping, so the
    issue is delayed resource release, not stale references [sashiko Low]
  - Fix Fixes tag to 9d71dd0c7009 (original J1939 protocol code),
    no stable backport dependency on 32ef7b4de77b since timers are
    now cancelled locklessly [sashiko Low]

Changes in v3:
  - Use list_for_each_entry_safe(): j1939_ecu_timer_cancel() drops
    the timer kref via j1939_ecu_put(), which may free the ECU and
    unlink it from priv->ecus mid-iteration [sashiko Critical]

Changes in v2:
  - Cancel timers for ALL ECUs via priv->ecus list, not just the
    mapped ents[] entries [sashiko High]

 net/can/j1939/bus.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index b045d5c177e37..b21c504abb50b 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -109,9 +109,40 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
 
 void j1939_ecu_unmap_all(struct j1939_priv *priv)
 {
+	struct j1939_ecu *ecu, *tmp;
 	int i;
 
+	/*
+	 * Pin each ECU and reset its address under the lock.  The extra
+	 * kref prevents j1939_ecu_timer_cancel() -> j1939_ecu_put() from
+	 * freeing or unlinking the ECU while we iterate locklessly below.
+	 */
 	write_lock_bh(&priv->lock);
+	list_for_each_entry(ecu, &priv->ecus, list) {
+		ecu->addr = J1939_IDLE_ADDR;
+		j1939_ecu_get(ecu);
+	}
+	write_unlock_bh(&priv->lock);
+
+	/*
+	 * Cancel address-claim timers without holding priv->lock.
+	 * hrtimer_cancel() may wait for a running callback, and on
+	 * PREEMPT_RT that blocks on softirq_expiry_lock.  If another
+	 * soft hrtimer callback (e.g. j1939_tp_txtimer) tries to
+	 * acquire priv->lock from under the same softirq_expiry_lock,
+	 * holding priv->lock here would cause an ABBA deadlock.
+	 *
+	 * The list is stable during this traversal: rx_kref is zero,
+	 * so no new ECUs can be mapped, and the extra kref above
+	 * prevents any ECU from being freed and unlinked.
+	 */
+	list_for_each_entry(ecu, &priv->ecus, list)
+		j1939_ecu_timer_cancel(ecu);
+
+	write_lock_bh(&priv->lock);
+	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
+		j1939_ecu_put(ecu);
+
 	for (i = 0; i < ARRAY_SIZE(priv->ents); i++)
 		if (priv->ents[i].ecu)
 			j1939_ecu_unmap_locked(priv->ents[i].ecu);
-- 
2.47.3

