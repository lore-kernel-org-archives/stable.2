Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706215;
	b=Uvbi6pwcIy9MauPTN0EajQtxb7n09HZ7NDaZNqUREN1EtrwTZrIMnrXD1Dgy7djRL3jt
	 GB7KtUiLiiis+AtYp6nbBdWkAK9S8bqBwbsPF+WMmV+1cJVHMtDO3dmNfxgkoIlWNnek/
	 rBn1DTDAs9soxc4N0ccpgHsqhgQ7DPNbR6F5D0/Tj6bKHrfOtBnbdBWW2W/PWc2rk/sfM
	 emjLaq1Lc8Ey1e9GxPzgLy0jmSkItUjvlFWoFuMkcxDi0KBU7wyaUY3wUd5VxlTDJLsF5
	 hBs2g18fe0yTwoer/gAESQR2ekhK38U6dYf4EdgNglD4q0LNW8gpPJ1wkvZVdY8ya2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
	b=C726Cw96El7mxk+5kJWJvpNdf61bwG3EgFnWA/HkWEkfjurskY2UZa8oY0IgqTTIYg+g
	 /QPzYR+Y9KcufEPyS51ATNFHmqLu9EDNY+5RaHy1TKAmmBINqAboIMY+7HSWnVI4F+t+h
	 uNKRzrX/b96oyhG7YkTmqwRaJ0aO4Yve04/io8oK4n3SmNHuqN2vnBU+SlnrP0MQgLAjl
	 yByNWPpPKhCq6tBWEizWDslp86tmuTBj8yvEoovv1ic6qRzbPd9xCrFn26OcdiYgyKS2I
	 aABn8n6XChBcyBYW4vPp6qBsnTdGuWWFp6y2CDhSAb3r0VxJv2ES6YJ5vHlLkqNC/sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F96A606A684
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F96A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eIPzhTzV
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f156ce1844so1525262b3a.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706214; x=1798311014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=eIPzhTzVQedcmLLCld7FerTqtp2yVz6QLI/T1VmotIUQH0KaaJr3KEFnmkvxj6yD9D
         1CccPruU2NHzziBMXlx3MGBmd8n76r2hBAliMkuv0UQvs4DtOGHdOktKoE8u4RQKnhCl
         tRFbJIwaIN4wZt4L50nvOKIeCJ/5K/e+cY1iFsVlqHIOjk6moSBLHdVqL4DmLGpidaQw
         CsjZs7iSlv5nrcFYk2bWqttVkqZaxc2VkkN/AvUy6LQetxohJ9ozP2AewOpM0IxrCd9l
         3o5aTXOJjGnxd8aGK/BMHBLBqd1KZLcm+3t7NH8DGFjczgkr265Q8uQFDEiktHsg+2H5
         DgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706214; x=1798311014;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mdSvMcfR8zqM8bT3k7USDxWr0LnbEvXeUCbs3/9g2o=;
        b=G4Ae4OujmyU/V2ytqnur7IAsVI1mnAyVcooq8xG4dOqexr2iOLheXUxdKZvZxLXspV
         HFKU2X4lQWGJ9uhQborYJmC6vXGuzo4fND1I5EFTpZhC24sZ+riqA0TsgMKuqLhB4OWj
         UF3/7LlVrQuM9yEctdL+1X/g3Obht1F23xAZk3uq5oaUtatWTjm2WIN6+PAjjNxRCEdv
         rcvk+CF8dVilEqFzd66oNXHOUCZiHB8HFXlt7DmaTbOwZ2Pcb6+UHWU1y2YCA0WqEYZX
         3rmFpTbXBd+uGWY/U3OrblkoGWycbWyuVcJTJ7Jh4cYQbqpDd6XHv0T9MP5O67Arj2hc
         P5fA==
X-Forwarded-Encrypted: i=1; AL+hErFwoQiDBLA+MnDpDQCbMUjS2hQBHXSOM02RwSG7QpwIEyh2UmCmDWUJmWazbDBZD8UNIp1Rks0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrORTLuMzqxr/8LR9m7/jLIKzkcmmHBRgtgvkHOHa9hrVdWQIA
	2ippksgMyrztkLWPb4yqCSx7ou8yt+vQobn3WnkHAD3eRUnDz0b1obem
X-Gm-Gg: AZFdTZdPLuSmC4Svw7UHHjyLqHs5AniYe02icD9v7ZyhO7KDA51KyVlGIEWUfFhShcQ
	p75Tz4QDnKgB4763DKx7nGGAsTjDWtkobxF8FH8RHaHyS52BrMyLijccfzIe893sNhfLRccSLm2
	Y0hu0dSkqhji+MtkN462QOrekkzY9Bn3P2gD85vGl86shnXl5Uhqge0EEbZmHb2B0UzThOnCipk
	gdi9FqV+WiCKrIL9GsHfjWWZtEkGmyyc1PRi75IkXFBQfpfRQlAvVMi0j7EiS7PY5q36y7rgWqu
	Wk2Jjy53uxObw/BEEJQZyIIJSaT3cymYG+BqIsJ/qh/5NTJF7/HO8Eh0TPuDm3gJrg/cxX+KMwf
	BCS5W50y2Qyufx9D6PJbLIv6b1QzpPDehVdkC9HCtgslKExiAABg4pdqv8kgeUiXqF/h1fPdbDk
	jihm2X2b+KiSVQK7Op+kQk0E68FBBznVRHiaap3Ll6wsEFpA2daItlmfIcDvA2OS9yVsF/XRkHx
	NRqG95aHjMDqwCAMN4RbG+qa6QydvphBA4fjl0GJMRQSoSJDQkivXPQDLx+vn1aW+/pAo3wxUl+
	8RGdivvGTskDANl33tyryQfysWUPdLnhUDUg2DOM/HRjv/J5gINawEaB6xStioEdpqxlloIHPR4
	ueS1O4UsCBWboFJPx5v558D2VnS6v
X-Received: by 2002:a17:90b:2e51:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b9b34872bemr2079884a91.3.1797706214548;
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Sun, 20 Dec 2026 03:49:50 +0900
Message-Id: <20261219184950.913310-4-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
References: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but none of the rppx1 block handlers that call it checks the
result of the write callback. rppx1_params() then returns 0, the
remaining register writes are dropped without notice and the truncated
configuration is queued.

Keep counting the pairs in the writer once the buffer is full, without
storing them, and fail risp_io_params_buffer_prepare() with -ENOMEM if
the count is above the number of pairs that fit.

As the result of the write callback is not used by any caller, change
rppx1_reg_write to return void to make that clear. The rcar-isp writer
is its only implementation.

Not tested on hardware. Build tested for arm64 with W=1, and the writer
and the prepare path were checked in a userspace model built with
AddressSanitizer.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 include/media/rppx1.h                         |  2 +-
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 611dfbea52ad..1385d070f88e 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -503,20 +503,21 @@ struct risp_conf_dma_write_desc {
 	unsigned int count;
 };
 
-static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
+static void risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check */
-	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
-		return -ENOMEM;
+	/*
+	 * Increment the number of pairs but ignore the write if it would
+	 * overflow the buffer. The count is checked before the buffer is
+	 * used to detect the overflow.
+	 */
+	desc->count++;
+	if (desc->count > RISP_IO_PARAMS_MAX_PAIRS)
+		return;
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
-
-	desc->count++;
-
-	return 0;
 }
 
 static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
@@ -541,6 +542,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The writer can not fail, check that all pairs fit in the buffer. */
+	if (desc.count > RISP_IO_PARAMS_MAX_PAIRS)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
diff --git a/include/media/rppx1.h b/include/media/rppx1.h
index 2e761046db38..0ea4c7e41265 100644
--- a/include/media/rppx1.h
+++ b/include/media/rppx1.h
@@ -27,7 +27,7 @@ int rppx1_stop(struct rppx1 *rpp);
 
 bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
 
-typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
+typedef void (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
 		 rppx1_reg_write write, void *priv);
 
-- 
2.34.1

