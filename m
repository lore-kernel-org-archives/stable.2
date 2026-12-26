Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254891;
	b=X03M+UByfst+9nevVVpzLreZItYHlWKQgye/SFsV3mLF62ij5jALYfz/g3c2ArPb/ctj
	 vMQacr3F8aQEHkT6edL5uaw+3ayd3M9nqzim2JnUjfPNMQm5ckcP9Ucorb9SO6zyDN7Sy
	 sHLNSsjYGrIMH40CAW6fWs43gj5QzBATUBzvF2ZoT7UAacVnn6J2eoxhHHQaUaDlKuQm6
	 dGUd7ZWiKvAuJkipvKPSLqbhdtSy/3Vr4qVy5yQzKCGsWacOEBVHuBzdXnZltOHPakvc/
	 VKNiR7HI/3kyrh35Plo7a3ozR+r2w6j+rcb2LIFaWKwl+i8xun22jVA4fghBRTwUDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
	b=bUD9mniYrsJPgklpKCjkazheuIaflsEAK7Py5BHsvFsPp53G/8Ip4aNX2PuXMJ4b67ne
	 IL9xeX19voxWd1nv0lHw7ymDoYHLbAFTCrsm5n1R51Vc6d8OshMM2L5Ejgto2oYxElu/A
	 blxXpIUhjZ+JftKwSSEzgQ17zXSUi39wmqiN7VL197GIZtB89j3UhgoiNMHiTm2wa6qWf
	 ZWtW51Np7t0zpjiGljdWebs2l3MAudID8p9LfnmU3oYgdE0L4nCu2YLif4p4pAZZyjFWu
	 5hXv2yPN8NGe36+l6yIC+OV03upqzyLvNjnInNKiCmglpWTHkhI6Wci1EtQ3cQ3xKpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wwEdks7j;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A682606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A682606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wwEdks7j
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86579a5c818so2652861a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254890; x=1798859690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
        b=wwEdks7j2NtVn4S9GYRv4OcZ3tm/SrSLuCJ7aAQAqrqxeb+I1UrHGJ0oyDqRKdFLKe
         IFA1j16xYoUuaNAERYQZpNOiG9ljX5VP1bBcSxLQ6Sh010Zjq2Ebhl8Ilh1/gOkM85fc
         Pr9Pqx4KX9Ulr4ymluasom5q+lIznhZyD/eNJJzGoCuvhnVmPCgf8vO+/xxvBF1JGwEr
         HRyxPLctohQqPRNBLD5aA5adB4NtHROf21GWE4/uzRbPHtz6NrpHfQl0CWAHfL4NVnrZ
         uoW88qv7GySRMINwJzjdgTV1nD25kdhFmU+3CSf6GbQhzCGJStjRBuES/JXfHSLbESnO
         0Atg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254890; x=1798859690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
        b=kRJFHcBhzKpBPTB06fU7EnN0fZm2e/DEHkdyHVhIlc5qTzzC3Bg1cjC0DjOjnP+MAm
         Kya2dH6z1oe3JKT8EI5XPkMZf6XMjEc68vS8u59FXqNQQBcB7+ljw6LhYY5qoMYOyAd5
         BE+ecXLOus3Ev8pFw9gJTXxDER3Lt3/tYFYaHUujZJ1QzCG+AIjRUpiPBn22+0TV3qJb
         FRCYfEhWiO92qh3PWdx5Ps881bjajGV+yEl6hwyeGvnss2oOZ0mMxx6L4gwMy9RFjfJz
         eVe5qJcf5dJsmsaQ/NfdzwQuP1oIJ2CW9jA9jMUGmoX3JYDEscqe1EAZ10WZ6nPZjL0z
         i0vA==
X-Gm-Message-State: AB4q+uGqTx8nfH0b2u56VGOtHco6C2rFxz9ueIuNYQTJVUvRGNj+eFeU
	0bbs66HYgm2g7wkGt8KOQcjlM0174f8ZHJVifcxHla52k+pNVf9yfhXzCXAbzQTITo+s9EFyUXt
	rwINP9mU=
X-Gm-Gg: AZFdTZcxrKQeZLUGszMW4KipoHIJjzZaUKOU7qC58JdMtXNzAKrj0oPjLAl2/++dYxr
	7TgTfobUxyB2+K7AkqykMgWU6H43YmnqFk77nh0Y36FduHam/7yXqXwjt/00EPT707u4VaEBtb6
	DgDB1OFKLdL+KoLdWVF6vPCM2EzlTM89eX2mb+EIiWzM+O6Kvyp0cT3kK11UcYnWuUxwVdWig4N
	vpK/nEYWMV62lbvBHFcrhTZY6iJWwvnsTt/SXqSlkkM/I2RFaUspMBM83oq9eRgURaKQ45A5sPu
	yDXUolyGXhXSgOyeVFY7WvtBpZjvh9FUOji1bGBD7rfJpZtSCfAxkKgA/D4osCzyy2V7kWZ6xi7
	GzqfQ6LwZHfcthl0caytoGhswDWAybHens1n14dzC4pE1JkddGick4Zr176MlOP4Outg41MUjfe
	3e6Ed5F3V78VBxssUQVy9m4bYM5sdM/09q9KENOd+4nD0ZM9cZlNB0OmbU0WWTB+jBFrxdpdmka
	Ho/nByiKGDZE/3mTrSoUbAcqcC7M4jguwTwLsksZFgERca+53l1FWhSsOIf9rJ1Lk6LiSfcReyP
	e5s9wkBDLk/mscLDGj8ssgge4wODHUxPvNR0Mq/dcQF5BwGnG8mj6xoOAZTg8v80BjD9IwmBrfn
	IcSNErPwtWC65ycPyHqCrBenoyA1eEQnXlMjRm+FWkuYbkpilMc30rGtDdg==
X-Received: by 2002:a05:6830:b14:b0:866:3709:c57 with SMTP id 46e09a7af769-86683ee8102mr11240257a34.4.1798254890409;
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 07/21] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
Date: Sat, 26 Dec 2026 03:14:19 +0000
Message-ID: <20261226031434.3144574-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Juanlu Herrero <juanlu@fastmail.com>

Commit 86c489ce358876d47110174b2e5f637adfc0f5b5 upstream.

Copy fallback can return `-ENOMEM` with an empty freelist even when
reusable buffers are queued in the refill ring.

Drain pending returns on an allocation miss and retry once. Drop
`alloc_lock` before draining so buffer returns can acquire it.

Link: https://github.com/jlhe97/liburing/commit/0509277390db1e25a340b7b5bf5dedb158c702f3
Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
Cc: stable@vger.kernel.org
Suggested-by: Yedidya Feldblum <yfeldblum@meta.com>
Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
Link: https://patch.msgid.link/20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 9ee53a458dbf..a15d13d2a326 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1521,17 +1521,12 @@ static void zcrx_return_buffers(netmem_ref *netmems, unsigned nr)
 	}
 }
 
-static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
-			 struct zcrx_ctrl *ctrl)
+static void io_zcrx_flush_rq(struct io_zcrx_ifq *zcrx)
 {
-	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
 	netmem_ref netmems[ZCRX_FLUSH_BATCH];
 	unsigned total = 0;
 	unsigned nr;
 
-	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
-		return -EINVAL;
-
 	do {
 		struct zcrx_rq *rq = &zcrx->rq;
 
@@ -1546,7 +1541,17 @@ static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
 			break;
 		cond_resched();
 	} while (nr == ZCRX_FLUSH_BATCH && total < zcrx->rq.nr_entries);
+}
+
+static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
+			 struct zcrx_ctrl *ctrl)
+{
+	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
+
+	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
+		return -EINVAL;
 
+	io_zcrx_flush_rq(zcrx);
 	return 0;
 }
 
@@ -1660,20 +1665,28 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 {
 	struct net_iov *niov = NULL;
 	unsigned area_idx;
+	bool reclaimed = false;
 
 	if (!ifq->kern_readable)
 		return NULL;
 
-	guard(spinlock_bh)(&ifq->alloc_lock);
-
-	for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
-		niov = zcrx_get_free_niov(ifq->areas[area_idx]);
-		if (niov) {
-			page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
-			return niov;
+retry:
+	scoped_guard(spinlock_bh, &ifq->alloc_lock) {
+		for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
+			niov = zcrx_get_free_niov(ifq->areas[area_idx]);
+			if (niov) {
+				page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
+				return niov;
+			}
 		}
 	}
 
+	if (!reclaimed) {
+		io_zcrx_flush_rq(ifq);
+		reclaimed = true;
+		goto retry;
+	}
+
 	return NULL;
 }
 
-- 
2.55.0

