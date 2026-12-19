Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706212;
	b=HrUBraF2N89NlHDIwoi79c+y1rW7O8cog8d1YHbuji0ywY23/OdYudpoEummU7YRTzBK
	 pjNm7IGsyayegNBBPut72CfIhvA8NVDPlixCkKl37V1TTWjZ+QYKnG20+5TuBeMZIBNbM
	 M8wEdAtOWQ2O7U++v1eEMj1kvaxcW05eoqI1DrCtr3T498Xg/Pkb0QWQcSN9LZiVegf/v
	 EahF9Jt8UA13ssixaR987rUutc7qHR+RvMp7x4J/XdDakSJAO+Gcekt2411X5GYtNzY7B
	 bROL7VHXjsnTmjTD17jbXjPfWUpQpzndpCs3+XlDfJXefsc2G1ntdBVRnnH03G9S+yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
	b=iQaQiX41I/vI9LTWt9lwwtGBY420wXyQyPmMsUqHym9uAJ0tbFrcb9BMbmSsAerLm97l
	 QUfhX+wOmSVV5mPMRT4WRTLFLo8vhY9JMBWN1kWzbSWm159JaROQj0rRNJhDVUreTi7Ln
	 zVDo/NKIWd4/Wf4op4ou5iEw4NsTPsb91nX4z8ISADUAk7WJdpmKoP5duxr7/Pitib1Ke
	 Hw9xx4qI1WnyFPFlutWPFprZo8gL2XC3AJIz9+7ZxGW/mNcq3OYkf80dXfLmefXy7eQGv
	 R/RRgkl3RJBjR+qJ8ONmGakrSytothxhNM0Kxrx9hhjcQr0QmQhOPBqZ/vkpymecSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094E2606A334
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094E2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJKD47IC
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so1455500a12.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706211; x=1798311011; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=oJKD47ICGWWFmRRHZd+idjlnPTO76tzTewVMsAhklK2kOTRdRTPOXbf5P3iJlJxwCx
         suY8FfBfHddaZdYr7+Y17brFkUFECIgpiRy+Y8PTT/1QAjzyBXG4zDqciqUszTk9U/Vr
         xo4jKeUztUSNhWatphPrlT1ajGET0KOR7ISUDtNq9LaK6aVKBuP07n/PSOJi/F29vluN
         5rWS0lXDtQnG0VaOpBwA96slmIra1kAYYR93yQjqAAKW6DnNEsjHfg3lRxkot68UyIkl
         /tBglsgRBtNS9s03BZJ1W8Xb3JMe32E3lftF57VbPETJkFHm0UjUN/7LHNnlzJe1siqI
         R7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706211; x=1798311011;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5QMr/K/V4dWEoGozT0xZoxO94wiX9uo1sGMROtPgo3g=;
        b=H3hmaC07i5lXtkVIsLDoR4OCdrKBwxhrAup8hV58J0n6PecYL70/aEeL3YSsq623VU
         IO0SPGaryie/C/LyafsW6HnzXeGHuzBVhACL9ou73V3tyX89Reqe1hugImzz3C5QED6K
         ABtAzrdGARK0GFP1LWJSjZzku/evmuCaOQIbX3tp23TaKY9beITc/o+0Lnn8kTZc4kFi
         ffhJnco5tWbyGsXrJYqDBfy2Iaf+BgkNdPs/C3ioh8KIx2StnzyH5bVUpUNpvZmzAXhQ
         nbgvlT74KZ2yX9y2zRR3hixh0PZnODFqURh3t/vWk67Orye+Op7+X1hb3X+r1IQKkSF3
         52RQ==
X-Forwarded-Encrypted: i=1; AL+hErE6KLRpoKMJAjEx2TEOOGf7JzOKQDfjASRLb0Fpn20gSGhExMMuMP8P36oKpfJekErUfyMEnwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfpH0y5thaxPXGCOEy+uDFYSTdy0Q6GXIPIM7P231oktoL8znK
	TMPcVA09cUFjTGcRHrvjifX9ihZu+8sjjUt7jYmzC7x6Sr+/VE93H0RK
X-Gm-Gg: AZFdTZevPV3A1uLT0dt7TQ6KXnU/wOFEhdV4AOl4qDX74c7dyTsiSQx9Zu4oYRdmX2i
	RceQ8nUDPIRMpnSbeBRJuEChiQBeuZaH0aAgzZLZ5xT3ZCWWw+ZcNOCC1EXtIoo+QaMQ1R5sU/U
	+FxfsJP3UbeAcISt4IthHajNY6v6YBabeoza0MN6kVQFe145GNf6CbJdtHZ6OpI5E4nl5GOEUzC
	Lm9WSMsOBfdP1Z9f3+VvCgojA6fb3jz1Da4DpC+mWpqEmhHoQg/dZRE2LJ2M7dm92AFssWRG14Q
	gawpGp+glU7AB8K3Du9az+Ln1wV62aeKdU8EHvgIHfsTtMxIFHK5JeOOarOcB7CFe8REDrrxzhW
	C80hAcWwLoIXQKdXkuIZkaKHm3qSVHCa4ul9mtPnZitPqr6eRyJ/buLoEOc0ICJCDBFiKQedKsz
	wB151gzvFglgB+kp/7pCT5xzuO7S6daVafD9wNRRKMQsrd6z51zboBdijD0yCnlAhZn8go19q2W
	ahcGaON86z3UhhcgRIvk0fNisiodxqwB+drhFht1cn//scK5N34Ren1omE2SMZMwJSVkbSW3OJH
	5D3KF50QE0d6ZlvCjjZRIWqzyJr7UU/6Xyn7JawiZSUncwCfeyrbtRr2W3qhHPrDBNlV3lpoF/Y
	pgC/38pHL1ZZsbD1Z3T9o6bB9pa0k
X-Received: by 2002:a17:90b:3c8b:b0:3bb:6668:32cc with SMTP id 98e67ed59e1d1-3bb66683d35mr452856a91.47.1797706211284;
        Sat, 19 Dec 2026 10:50:11 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:10 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
Date: Sun, 20 Dec 2026 03:49:49 +0900
Message-Id: <20261219184950.913310-3-hyeonjunhong330@gmail.com>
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

risp_core_job_prepare() limits the number of address/value pairs in a
parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
risp_conf_dma_prepare() writes and what the VSPX transfer size is
computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
when it is prepared and rejected with -EINVAL when the job is prepared.

Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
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

