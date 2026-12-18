Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555048;
	b=H41TU2XihfHG79LGq8EqWsdPbPubakNH2AUxBeUamX4Ea3hfnijZ/QvMGeN1m+STTzW6
	 ibuw3aPZ1SWYcM0SRrOFdp7JtJ45AxkSn4z+4i2fRZkj7XtYFzsyMpFSkHiE6SxmXjsJk
	 ZpkmlnZBjWm7xPjt48cfyV5BUEnzZpr3Q8GQJ7pV05FErISyZ84KKng5HiHWKPVVFa+8T
	 4EZeOm9Bx6oNuNespOyxnqLnOMkXk/asljlOmwmV4uikI0ClOw/IUM/4PtKqxw7HeKuW/
	 wKraRe4iRIsmT+9gfPVqXV5meyIsSP6tnHl80ZhVLZeVMZF9J0U+mE7Exp6RPGOcPTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
	b=DvmYOeXwLPaArc5ftXN3AHJL3YChIoxUaf5PA3icKvASOqbCmlmYeu34aDMDr/mWcmYl
	 /GXU4kSdC6tP8zKuA8zpxD5rDGb2nGK0Ym+QYDKYoX/tcGxOQk8yyXEbOqpUJUa//UEok
	 iw10OsUv87IWiMleZzdRsjZdb5yPC1nd+iUkF6Lx/SiegnctQSG30Ux+7iCxEatD8EBzV
	 kR+x+DrTLuACTd9nAaPlizemsHWr7mgIo27IGxE8RNZqnpLZny0iKfcfFJWmLAHLYQvrl
	 8qGfkALx8POxw9gsG0vm0r0zLaBlTWTCfZHew6YjR6WX3ZZLW8w073/Q3glT2uaHZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD0F606A323
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD0F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D6Qv0ZtW
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so806783c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797555047; x=1798159847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=D6Qv0ZtWJMR2DmJBiUs3SyEvMeXM5YWJJoJpAAj/teCXJFTTLPm14ioueI042NxQX0
         suVSIWQC4CDZxxK/5mR2X8epu3x1YdOU3o/erNTBZ+SRdesAJjnij4Q1FOguvjjFi4BX
         5l/b7PUcd9nzF+kt+hk0VShChO8UnIvPyq5kqVJAQ/YN1UzxgI4+TA1XDoEtbaTISyTc
         X6xnxSWmOqGFwVr1bPvlJMCgHXRxUhuFAyaZE5/MsMATf0McHfysY+gRcuo97lKYg41e
         RuJnGAvqxqD7B0E8RoqlxoaRxH/SkU6HR6roo1NHG5P5do73COzLBC0CgOrr1Z5SiF7+
         YKFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797555047; x=1798159847;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRJVu9uxGgoAE0E4g0nQ8fw/jdBVkANwkPe+DNPIgEE=;
        b=bWxka2DW/oPiYUvOhcnuMKIvn0aisSlOdIUOVCPq98OzXqYMoFOToNIy7gAkYLMWAL
         2lX5FalVWLO7YjfWcqW0nDpVfp99oqPjhj4IbIGScwCbsDvoIjJoeYOeWxbQYueJHUrZ
         TxHPQOtrbBNQsWc8nSIDNZs97Ai31rLh+APm8ub04znbf3TLjuupN9sHTJzGRIxQksbx
         cR6Ht4mbaeJ7jjN4mxhDFNDIGUT9AavB1A5OLRhpHrn/Ifm/H13QPA7+DowoCIDGQYjZ
         +kgCvWK+SsTlPS61gcJb+MQgXaQKYykZZcP2iIZsSegzKGFRBXwTqfO3FMaQVWdiBAHF
         PCqw==
X-Forwarded-Encrypted: i=1; AL+hErF1brdN3Url3TNYD9f7wik4V7L2w9u4TETaLKuXAWChIyn14dAtqCXuBueRKZgfgSCjuqBz8EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpHcM63Jt8AMYYPKxGPVCPMuYfE18SaonAUkHxLmUbXPzcQubi
	sdwnyQps/U4Yb0lhJ4IAx248H82h8dNw+LhZsJT29jeyyT0iaKOfyNFn
X-Gm-Gg: AZFdTZc0QmAJveImy5+aebRduDF6iWm6k+JxSZV4/axevhXN1HVxP6LEUuH/E+dZVtT
	0zwRBEXBe5RDfHpP2hCELsWVXrxM5uRyxV4/DQp1kcM574Tl83SppTHbmMrkwnRQVvZXGObed8q
	FV+HAANxzVlLo63FTWCmiV6gCRlhECxASQ/+Lnui23flObgMihOcK7hPVX2YIFhAuE5/P1dDL8V
	W/KE/VLhgDpxVGpITDEOt1P3eIaIvIDfHIwjr9IEpR2tgka8eneS7Th948psnOZrs5mg2bRuy5l
	wKKL8bfVd19WAtAeUwysgAnFAWIN/rfGNQEqem5Ea+UE+P4AKcD81D9t1OfHrr9UJFVa+MMUbr0
	PyY0if6+NINRpHUHukoaOdXgpEeJO1CkcBOGc1vp7SbjPGE3++SYpOb1JMu2jCW+fJeGT6OmSNr
	TtGyHEOiTaAfqCM+aV57DL5pDISBnaKZsNRcvlVTMHK71MzNVUEZWFMmdraFkgFu+u9iZ0No+gn
	NdsUaxqWZav3jpH36TkVz6QZjuvc8+Mf/830dBwyqWXVQ6P41agtcsOp/GbBGkNP6oCHRu8W3EX
	Nc9U5rqa3GOxhk8cyGqnNP/sAtAuRvHvlYtsxn+SW0L2A63MXrzn59GXPA/Kodu5zeXiAkP7Vit
	9pE0SSOuq54p6NzL+gEz92gqjDAc9vWrn0FCC
X-Received: by 2002:a05:701a:cbd2:10b0:1b5:1005:682b with SMTP id a92af1059eb24-1be9793839fmr371009c88.7.1797555046948;
        Thu, 17 Dec 2026 16:50:46 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:50:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Fri, 18 Dec 2026 09:49:13 +0900
Message-Id: <20261218004914.72493-3-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 586a5adbedfa..d62bbbdd8847 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
 			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
 			u32 pairs = params_buf[0];
 
-			/*
-			 * Check config pairs not larger then buffer.
-			 *
-			 * Remove 8 byte header and each pair is 16 bytes.
-			 */
-			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
+			/* Check config pairs not larger then buffer. */
+			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
 				ret = -EINVAL;
 				goto error_return_buffers;
 			}
-- 
2.34.1

