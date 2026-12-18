Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555044;
	b=PCggwfqwOphjpvcvbGMf5Q2bgOjkjn7Vs6wgfxdhMo0wdIbXu7osnKONsbSrixjJOWPy
	 fEZR8s5MIQDf2859N1ybttoQEMA095+tHxO9/1b1DaLGk0eC6HBulsGaGgZyBHGR7jar7
	 g8r43MyDsaGqMgqOamWitaAklrhArA0X68Uga7CDEQM8RW2EiqbNN2pus3fMGo3+FsQSb
	 xCtJ4cWNGkQOlAIOOyAxnsIqozE5kbEWGvxo6Poaq4zwrmzT5efLTQmjTucXZAgN1fr+x
	 GVUJRJXGixbYo6J0wkfFYUwqjtNifkx7oPxATfPEjtf8J8UH0bHn8BRnd+KTrBmaEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
	b=KkTGm/CH40qhy32yE/9XSWr/aRW6xEZw6JztapLN9bGiareUq0Wkp6Uqp3nODwMj+nv9
	 UUB2JZ22kOqB5s5JSzQcF6vPOKVtbjcsI5VkYwTT9Vas9X6wN25GUhagQy3Eh2bgY/F4S
	 w4Xk/NpbrGJpfCDXw25uEZzxdJnEIW7blYeTrGvmx5aZRxNI6xDTw2ckklYaWcjcpdv3G
	 ilLF/YWtFMaclAJq6RFxSJeCfR+tpF6/VQd5tP5d5GFfNAG0BDujRPa2Cqycwi6cVXNZ3
	 bLDMTZ0R5MjJFpwzL5JPfYtv3ywYQrIqgvTG4M4dAYz5MyzvXwlM2ISmXPYP4mKTEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE6D606A329
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE6D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHFdMwsU
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1550659c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555043; x=1798159843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=oHFdMwsUukJ7Bq0x9pnlELfGpM0VylEXEJIZbdSMRNPvP51gsX6yXnPKJRfdH6/V6l
         bIB2eCOd2/UUkgP6nOCKyddkN8hsacPbkY+yGmIq/0BBfi6gIRVWLgf96j+BqR5kyxBe
         dpmF5gC9YbQLjwZyeyOOR7D3mDZNrD1Got9Ujg5zsiJNRjo9V2aLZeyLnAHTnPtvKSkZ
         lBiVrS6mFx15D9aPfQFou0mBgBv6l87CsnlL2qZ5eL5jDl7vhkjLB0yMD5/B439LRqhd
         kh3c1TCK74SWqURE3+LgLnAQKZD/1Wzafl2PDPKPte9S//h4u0KiXRCb+ZE0EWnO+LhZ
         3Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555043; x=1798159843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vu82ptFVKyJzJNF1PW2AJmvHMemwOD624pqCuT2m12Y=;
        b=FSHeuv2fYWDCUXd3VLII7l/lhGL43F8ZvrK5etX2Fxlj0AqO8P6cPLE0TTQVedfoAG
         A8d9d8XYQeX1ivvOYkUyjwdH9KYsQNWlcFzvg0516T4mHzj8CsaXA4R9JDpJP5FJqXXc
         UIeVexjI9UesESx7n97KKt+Y7oaksgzq2wV78M2jGObvEbhAgzr0cAyy+rWRsFTWoEMi
         js4hfVcME284k2FHJMZ8SbFm0syjKditSe3LVMN7ZCpG5zI1sMl0Oe9EEoTc8bekVED1
         aiuY2G+lb1IGBtBkcdHAjT1W8yhJnTJ4t39rICtHn9rUgqOUuHwxdoTQ5FndXg+n513w
         7xRQ==
X-Forwarded-Encrypted: i=1; AL+hErHxytqOeR9fuB0HAFOIHd7BExIMsiTm9ilSA2pyuU35F41XS+ub/N4pkdBOTdorcOARthf0TsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9UnnfI2I2llRI3+TCZEdpldaNVbtBmuUO2SD+ghu5GL22BFLr
	Q7dcRWQWCnbjpNEwI+9TbhJNYVEgUMJ4waWfIzp4pZ+Zye9dHzquGnE2
X-Gm-Gg: AZFdTZeiYf2ttciKKKEmvf8X4+W1ytjB1ZQs93fBglFj+BpWnFql5AoXiHVNGkDVNSO
	3wd7JvNhHw0inbD0VXSfHZG9211Na+VPVKD21rU7qhSaZe47ZUiih+idPJARyv0P1XJ5wV+cqk3
	6Jn2OUoyFpXggSl7ysYZ6tmdJqADnHXRf7OQ4ixCEkm7suKpPYhgnsYJ7Q8kFV1Qxw2tkq8ttTB
	D5SigtA6Rjgrl/2Yw6rIfzhC3ddHsBYyDg4Lbse1sLeibflCg+xnwBPOaxUs1BXA4Dm5DFEbuAn
	s/P3uZUAoLkzNpEHN0UAAIdZ9OU5ONt3Du8si8bae/inJUxf/ODcvO8ahO89gUi64Hgwy14KOWF
	Hkwv3I76eu9VQ89AnAIHgixmqLzT5PnRRTvCQgaYnS4+3j5yH4A2MQGvFYSpNb3U7mn14NsImev
	zKFji6sDUNAiRZ9EpJyU0fwJehydnjQOr9aY6lXqRLg0ei4tGSugMWcE574OYhdGG9IDwlpN4kE
	ieVRuCy5u2Rlo1slatrf5v1hjj7A6OBnE8wwB4RwcMpCldLYwLGieiVffWXsJ0yzxKcws856A5S
	6r0jbIlzniw3V5ZLPlK0lYn1rz1CGVnEocjWmj8I+063KM4w8zdNjQBnt9cH8flv5Ri6ppYj/x8
	0MCmnFzlz9XHkoWG1kRIRjvAPOnSJzOE7/A/u
X-Received: by 2002:a05:701a:8145:20b0:166:b307:5855 with SMTP id a92af1059eb24-1bbffe3335emr3691447c88.0.1797555042937;
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:42 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Fri, 18 Dec 2026 09:49:12 +0900
Message-Id: <20261218004914.72493-2-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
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

risp_io_params_buffer_prepare() fills the ConfigDMA buffer with
address/value pairs starting 8 bytes into the buffer, the first 8 bytes
being reserved for the header. The bounds check in
risp_conf_dma_prepare() compares the size of the pairs alone against
RISP_IO_PARAMS_BUF_SIZE, so it accepts one pair more than fits and the
last accepted pair is written to bytes 16384..16391 of the 16384 byte
buffer.

The number of pairs is controlled by the parameters buffer queued by
userspace. v4l2_isp_params_validate_buffer() accepts repeated blocks of
the same type and a header-only block still results in register writes.
For example 171 header-only RPPX1_PARAMS_BLOCK_TYPE_CCOR_POST blocks
with V4L2_ISP_PARAMS_FL_BLOCK_DISABLE set (1368 bytes of block data)
produce more than the 2047 pairs that fit.

Add defines for the header size and for the number of pairs that fit
after it, and use the latter in the check. Also correct the comment
that says the buffer holds 2048 pairs.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c   |  4 ++--
 drivers/media/platform/renesas/rcar-isp/risp-core.h | 12 ++++++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..db741d27b844 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check, the pairs follow the header in the buffer. */
+	if (desc->count >= RISP_IO_PARAMS_MAX_PAIRS)
 		return -ENOMEM;
 
 	(*desc->buf++) = desc->base | offset;
diff --git a/drivers/media/platform/renesas/rcar-isp/risp-core.h b/drivers/media/platform/renesas/rcar-isp/risp-core.h
index 627a762d6b19..5f9364297393 100644
--- a/drivers/media/platform/renesas/rcar-isp/risp-core.h
+++ b/drivers/media/platform/renesas/rcar-isp/risp-core.h
@@ -23,8 +23,16 @@
 #include <media/rppx1.h>
 #include <media/vsp1.h>
 
-/* Max 2048 address + value pairs in one VSPX buffer, increase if needed. */
-#define RISP_IO_PARAMS_BUF_SIZE	16384
+/*
+ * One VSPX buffer holds an 8 byte header followed by address + value pairs
+ * of 8 bytes each, max 2047 pairs. Increase the buffer size if needed.
+ */
+#define RISP_IO_PARAMS_BUF_SIZE		16384
+#define RISP_IO_PARAMS_HEADER_SIZE	8
+#define RISP_IO_PARAMS_PAIR_SIZE	8
+#define RISP_IO_PARAMS_MAX_PAIRS \
+	((RISP_IO_PARAMS_BUF_SIZE - RISP_IO_PARAMS_HEADER_SIZE) / \
+	 RISP_IO_PARAMS_PAIR_SIZE)
 
 struct rcar_isp_core;
 
-- 
2.34.1

