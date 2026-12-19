Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706208;
	b=0VSfYb3E8PYGHnOlsNOfFdIK0B+Vw4qT4UdYyP+WMYmbV/W9gsgLEGSSuvAnGNkZ+jRc
	 KtGgCXePMj5KmIZKOvJ/rm3GCSo22RIrBgPsMn6W+IYXMKYG+gZ78wxT+M4D08HJP8jwR
	 nr4Me0vbVJ2UV7h09Vnj+yNvxB7gIa1E4ois97MqR3TcM9xVwEocyz1kBjwO57I0wfcOt
	 TtheaJXlGPcG6AsSX5LP9/gvIGrwIAIQ35YbPZU6+WF/2hCqgvtV5ZdABOCMztgjUCk6Y
	 8Hzvk7n1Ptf5i8vf8IxLFPclZxlMkEOYnGP/rDZSq9m2bjBrf/SPWp9FIPXdY3dI3Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
	b=EwydnAI/JYPEZ1qKmnjg0uAELWEgmIkefhHmIfRgRIcGhhsEFnU9LkzlcppfIVm8Yhxr
	 iBWtB2t6DYHTnN+pj7ranTM9Qc72k0FR54HkJZQm0p3xczVj7DF6lKd44xEla6PYu2m/v
	 X0e999sixpUX4z0dVnWndTi0520c/gks5NY2HuFo03X8/VqRVepXZOxBFq5IDa308gZLQ
	 7HJoIQECB35WzglpjKM6nX/jPbryV+Vq5Cb9cGNtIY31Xt0LJ68vUOrdB0NWPaLCEJKQp
	 0QWGCJUS30gJ4hMOzPC+7ygj0pf8GjIPdyykBXUztgkPH3TrHg2l7xzL6Htq3OKb+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F2A606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4dg1+K
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so295825a91.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706207; x=1798311007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=MH4dg1+KRiC/yMgrXg2TOF2ONff9o7BgSjP//hIRB8gB55nizw9g4NsdbDweALPATV
         V3pWPxokv/EjLn+IaNoSwwfTZebJKfLfDZsS1P/cMH/zxH2HhdosUAO/c5W+ltuZZ1By
         u9e9r02lDS73tRX453VFSuUKHs1FN+twqPY/TrOlwl9sFv9FdnxfCmDf13X2/nRuXlhO
         4rS0Yy5u615OR1lIHxRQdvLuH9etZTjHJYTfCEN7scJNfUUM2ZCCOuBrqn5qP1Pfzcve
         ELThy9YwRAieoChFdXoGyW9IF9xGErDcWpPSJKl+ToD6QSSJo8NPNuAa8JoFMOw6qXMF
         sriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706207; x=1798311007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ciBN8qTvCcbphZCJran2cpQZZ/A+Sbq9AW0cUU+161E=;
        b=DepE0haOecg8wj1KPvlmgstb0GEPIR/Wo0jMZrVFYPD71JuWLwB6h3hScssfRgLqZY
         PaZVzjh9JGuSO5HCzrOCswlDq5p8/5I1ZHAGM+JHNh10uX0g8F58ZHHAniF3nzTdFy68
         Y7LzoeFUyPHxxLRbA9vyG88lWNKbypu2L2LadZXg+wf0lH5JTNY/J15YI4uCh23KoGA/
         eCDV352UfoEue+we9qVibTMW9R4yIUc86Cv/SlzlN5yXUXSxTKf8CaPUmEKs3YQwmbQl
         RRvU+R7+5bZQWMIG8QePtXhBCgZiGeo21ixcdTPB5g+mKLVxXp097ST1QrgfYDM+sNzZ
         QRxQ==
X-Forwarded-Encrypted: i=1; AL+hErGQUN7TM3SnLQ96mDGxV+H4UAIGQiBXwkEyWQchIAsbZtTVDLsj3BoPI92onujYDu2uTBTY6Vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuz0Bxin7xigVsdBSiFkFtNkQ/mkdA0Hpt/f74DWjt2UIRlBoh
	K80SetNgJ3BchV2by6m5nhimrDO1oXUT0wwkgygI0TYV0AeYXS8HHAnK
X-Gm-Gg: AZFdTZc1Pa054gAlN7CvgmjG7moVEZCGWkVyU/W67qp6yyQsT2SmwSeacC/6To9Hpdk
	9iJaeewbDCFwsXxow1hL2nXx7n5IRYdxVkmPpV+wtwyeXOJYUKSMV7j9CgVA8LSjtTUeExncF2c
	o5JdNdPF3sMB6ABDVvOnXCJZGp9mr3ctgDONXnHaBFmAV9xSddB3li+oQ73FiDkSMJgYnJXX8Co
	c7p2R19f05BLcRVhF6ROJbjITB1K9a4rgzHwbGdxfVq2q/uIFqNe8k1j5gVJ6tSokBbLjoJCdmu
	WDJF02ZnKRwwcHCIe/mVucai5gIpmiUDdXR1gwQie53xRWFatlAymIAuOtwDHhFqw9OcuY9AzG7
	Ms74gb/tIY283auDwqztAtagsMMaPYM6iP8yuX5v5QXKcmSSaH31SqlIR/uEd7KFjl3zWxB1i27
	UsBaE0DVS6OwcUMvUXsR1Hv27A1jHbSvV4Jwx1buHtEcbglyEGEE+JKaC3Z6ONQPONUL3c1eF4/
	qDxiemsykoW8IzfpoKy/q29K9R8wL4Enf6JI51Dm92geVnrOpy6+dQPfQ9be2triXAtIrylNnAL
	pRWqRbR/iX/xMl3Mkk7zoFBGdzpnmWSD/VCvcCqRQdljpYrQsUs/7Deaogi2Yo0BWsmFG2akDSJ
	fmFtC8fbk/hsuMfts5d3wkKSg1K+dbw==
X-Received: by 2002:a17:90b:4d0f:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b9b6900146mr1716989a91.10.1797706207169;
        Sat, 19 Dec 2026 10:50:07 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:06 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] media: rcar-isp: Account for the header in the ConfigDMA bounds check
Date: Sun, 20 Dec 2026 03:49:48 +0900
Message-Id: <20261219184950.913310-2-hyeonjunhong330@gmail.com>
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
index b60b91f43d42..611dfbea52ad 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -507,8 +507,8 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 {
 	struct risp_conf_dma_write_desc *desc = priv;
 
-	/* Bounds check, 8 bytes = address (4)+ value (4). */
-	if ((desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	/* Bounds check */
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

