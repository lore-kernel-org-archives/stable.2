Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442058;
	b=vuQIYQJAlC8ppP8iz69Z09Iz16jwOIcONfI1kMgfk1myFFgHL/3bzsM9PHYlae9r9Zuh
	 ijGXX1Cqi1uKZQrNNjm5kpYsRLT4ctfPj+/kf17KwYisDh9Vt9moXefUakx7GXPuoPEso
	 loQ/r/DSXrDeDdGZShHkCEuhyLmhWLmL+A1/JnV7wy4XqFwm7bhTn97h2yJcuEMxvY2fn
	 eozOMXM3lZ5nW1YjFUCL7M2GQFIV7AwHePyIsavKhbCO/iWizlo3B0LqP6iF98vGLpVZz
	 Oki+qVwQIHHEvU8ffD3sucJQfrB58Sw2zJgGI+zdq8+nydgq63JOsrFUnRiQ6T6aLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
	b=Sg/4R4wU6JEYcGvg99R4DuF4RHOzj7pPyeeFX92C9GtKZ26bCsuAKrNiM7+QhFX0fFSu
	 LIgDORWJcgoUT/Pq/6ph1rSbzFULAjmWywCMBDr5dUUhSeevCfgO/Wd0aaqbYXBMmJx4c
	 Ete77c5/Tgf35h7X8yvl+EUaUzWI0wJfCBGVNMCKfN26S0chh24AfWK8EY2sIuMBpdE3G
	 48OM5o0UX1VL3IP7CHHTqsUR0GuvdNUnl4H0dJ1AKHdMWAzU5T8SyeD+Mbfn5iNABtGTk
	 8bN5buJ3jXS34/sBkhXo1R6Ort44kkiuWQfZA6oacM/xuaL4mbr2HJl9JOgq6copApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK0oJ6+c;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA65B606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA65B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK0oJ6+c
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2798058b3a.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442057; x=1799046857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
        b=gK0oJ6+c7txNNn4ikkId8wbKsyQYzC6DrJWyudavut188nY7XJk/qESJdBjlYhjbe6
         VW75kMZbHfn42gOCWMgZuwAdKxMovxxaOK5L3FlhHy/VQ3mmuxMaFBlFtshGmAkGWtew
         Jx+mlpdYfel9Za3kuGCFcLyEkppBqIdstVsupgEs/EYVPG1rXQeYBjqAgJHJDLCDZ2/S
         TQ9lUvjnCtpbh0GQuA3j0Ghl96l+RdiIQbLthfNDme5qjV74XZLOfyeD7mAZT+vBBOLQ
         uS8BMtJ6XAI9ykhqtY1qiEKLtPyo9X0S2AlHRTA7LkT35mP1wMox7ieqb6EotSNwa8J3
         TZDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442057; x=1799046857;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Od+p52XL+JE/DsOiWFY87cPqawpmEWKO6HWC0ChWvuE=;
        b=FqKBkDQBaqWUrDxJ/JOgEQFGkvifApL003j2g8xrZ1QIaAyEK0Nk9xbm2FTqdFbYdu
         0Uo/Tk/STyra13tNmSL5Xs6Jz8HF0uLgunJCzEd9f+rzPkxX2yteGxUkcsBZLF+DhZzJ
         yEDpAs4f0VvPRvSctrj0SN4JQ1/GJP1OBjxeRMQYBLAYsKHmGCOTRS10ezFJYsWiH/M/
         fifwId/F/GKEUUsnm+qkqhGrbbMdFNwpE/agxelUAC2Lvhh/0NHZlEMK6f/Z+9owRQXD
         izkzS8XviLbUkZ4KWAcAgV0sFMFd9hYxGHaAnbkNcldmmSwFMug9NRlmAieaU6ZR3lPt
         w0Dg==
X-Forwarded-Encrypted: i=1; AL+hErF7aggwcP/PMpQS3ySBOjjGwXHHU7HVVBFeFytVlA6ZavTBy8663x62mkb4tvGqaBVWsNxromw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqYRhnamy0kqt0Q5Z5k63Jb3AO1oR4xRvXiGMKjZ6l1PcjMXkK
	n0pE+Ygfp3U69yW6NTcEA4RSDciYrIvzoKtUmQS2cVKvv8jI7tH6qYot
X-Gm-Gg: AZFdTZcbVULS8ZxnYxdaheUOzM/6VyAiYLuynJEqKtAfGEBYu+7Qxdwq9KilaXr/iyN
	z+fJz6TJJ+2hx/I1Q4wyeIkX6GcICPIymQTOeXDl8TEL48PQBeWPSbzqqD5SduRviFwKAF480Gd
	WmY/IfCn6Yuzi1yNuCAoqFBHWyH0MDDHqKAomI8xr2shtUGy9L5pCyqSTqLfTN/tquZqI3VmHIh
	ZbPXsGe41dmur859R+bMsWXRHuQI5Ws3sL9Uyfv56afa0IL0/42vwGnFIi8as621aRuFolkSKvq
	h2YRU6ffb/v0Lrtk9psgO2VSC92GMd8CGtaRjdTAVgpt3V2/D+8QTD6qIK6TWTn7Ar5FQnwI+ls
	qvmAgofmPtuJP4Zpjt1+JJoNqIG+ozwLy2bL8jcc3Y86ZIT9zp3a0+dPZqT9j8bl65P/pB8gfKO
	EcsAnYE8C6iNfGiMIZLZQtfx5PI92GyLAVvfHeqmBWShDdTLyPtZ4Cr5ccj21caJlp0DXebalGn
	rd6nxvWkpHHpMqq4+o5pkx6LIbGtMF2v4OnToCtpO0k9Iy7drjtrkMV6VTafjW4DmnAwQ75hn6p
	U73Ph1jsBDtpPJat2qtITpGNu/YHQVLV6dpiYIbSJcVX8ukH7M3ANVCFEdjXbbmq
X-Received: by 2002:a17:90b:3851:b0:3bb:884c:a563 with SMTP id 98e67ed59e1d1-3bbbaeb4882mr15327906a91.1.1798442056845;
        Sun, 27 Dec 2026 23:14:16 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm19421921b3a.46.2026.12.27.23.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:14:16 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Robin van der Gracht <robin@protonic.nl>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: kernel@pengutronix.de,
	linux-can@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] can: j1939: transport: fix session leak when a timer is rescheduled
Date: Mon, 28 Dec 2026 16:13:54 +0900
Message-ID: <20261228071354.239-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

A queued txtimer or rxtimer owns a session reference. Starting a timer
which is already queued only moves its expiry, so the extra reference
taken for it is never dropped. The session then stays allocated together
with its reassembly buffer and its reference on the network device, and
unregister_netdevice() waits forever.

This happens in two ways when a frame of a transfer is repeated:

- j1939_xtp_rx_dat_one() schedules the txtimer for every DT frame
  received once the current CTS block is complete, without cancelling
  it first as the RTS and CTS paths do.

- Frames of one session can be processed on several CPUs at once. The
  paths which do cancel the timer first can both cancel it, and then
  both take a reference and start it.

Cancel the txtimer in the DT path too, and make cancel and restart one
step by taking a lock around them. Each timer gets its own lock, because
the txtimer callback restarts the rxtimer.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with 2 and 4
CPUs, vcan and vxcan, KASAN and PROVE_LOCKING. Device removal hangs
without the fix and completes with it, and regular TP and ETP transfers
still work.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/can/j1939/j1939-priv.h |  2 ++
 net/can/j1939/transport.c  | 29 ++++++++++++++++++++---------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
index 5ed4f4b..c1d6bd6 100644
--- a/net/can/j1939/j1939-priv.h
+++ b/net/can/j1939/j1939-priv.h
@@ -291,6 +291,8 @@ struct j1939_session {
 		unsigned int dpo;
 	} pkt;
 	struct hrtimer txtimer, rxtimer;
+	/* serialize cancel and restart of the timers above */
+	spinlock_t txtimer_lock, rxtimer_lock;
 };
 
 struct j1939_sock {
diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index fa30273..f28204d 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -721,13 +721,25 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
 		      HRTIMER_MODE_REL_SOFT);
 }
 
-static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
-					  int msec)
+/* Received frames can be processed on several CPUs at once. Cancel and start
+ * have to be one step, or the reference of a queued timer is lost.
+ */
+static void j1939_tp_reschedule_txtimer(struct j1939_session *session, int msec)
 {
+	spin_lock_bh(&session->txtimer_lock);
+	j1939_session_txtimer_cancel(session);
+	j1939_tp_schedule_txtimer(session, msec);
+	spin_unlock_bh(&session->txtimer_lock);
+}
+
+static void j1939_tp_set_rxtimeout(struct j1939_session *session, int msec)
+{
+	spin_lock_bh(&session->rxtimer_lock);
 	j1939_session_rxtimer_cancel(session);
 	j1939_session_get(session);
 	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
 		      HRTIMER_MODE_REL_SOFT);
+	spin_unlock_bh(&session->rxtimer_lock);
 }
 
 static int j1939_session_tx_rts(struct j1939_session *session)
@@ -1494,8 +1506,7 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
 			if (session->pkt.tx_acked)
 				j1939_sk_errqueue(session,
 						  J1939_ERRQUEUE_TX_SCHED);
-			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_tp_reschedule_txtimer(session, 0);
 		}
 	} else {
 		/* CTS(0) */
@@ -1548,6 +1559,8 @@ static struct j1939_session *j1939_session_new(struct j1939_priv *priv,
 	skcb = j1939_skb_to_cb(skb);
 	memcpy(&session->skcb, skcb, sizeof(session->skcb));
 
+	spin_lock_init(&session->txtimer_lock);
+	spin_lock_init(&session->rxtimer_lock);
 	hrtimer_setup(&session->txtimer, j1939_tp_txtimer, CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 	hrtimer_setup(&session->rxtimer, j1939_tp_rxtimer, CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 
@@ -1817,10 +1830,8 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
 		if (!session->transmission)
 			j1939_tp_set_rxtimeout(session, 750);
 	} else {
-		if (!session->transmission) {
-			j1939_session_txtimer_cancel(session);
-			j1939_tp_schedule_txtimer(session, 0);
-		}
+		if (!session->transmission)
+			j1939_tp_reschedule_txtimer(session, 0);
 		j1939_tp_set_rxtimeout(session, 1250);
 	}
 
@@ -1972,7 +1983,7 @@ static void j1939_xtp_rx_dat_one(struct j1939_session *session,
 	} else if (do_cts_eoma) {
 		j1939_tp_set_rxtimeout(session, 1250);
 		if (!session->transmission)
-			j1939_tp_schedule_txtimer(session, 0);
+			j1939_tp_reschedule_txtimer(session, 0);
 	} else {
 		j1939_tp_set_rxtimeout(session, 750);
 	}
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
