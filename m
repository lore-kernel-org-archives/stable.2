Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224675;
	b=qNbhb0K6k4TDpzKxVhhUoB/PLbQYbg/g5F//CRPviiJOysjTmNcSkVkvuRet3Jb5zqyu
	 8r7pPNOhI5UEISKsHF3dqaMPjYmg4ba7KqqPdfQlsCdz56lV1EmjX/tJCufbfpqNUeb8X
	 zEOcZaJjkAFagJT6FkJ7ezpI7KfNU+OPS0QcOgYz6MQizY3PmnPfJrhPy/rNKadJEkg4V
	 rATfRGpMmcEfOHxh6TvDsIva1SAiMwKouiAY8CDor0zKoQeXCb9wLg9qSjgxdZOHS056b
	 ou6QBZJBjHbisCWAbF6RI7YZ9ZrUG5Uh2pgaHfR4HKvgTPTOwFCaQZdo8G7V4KZMt7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
	b=MZpMu84bwbmi9e4ozAB8Ve01IppPwcc2KARpZkgXJujNv5cVcr+NiNQpWbjO+YOeRhfj
	 b6tF3l+y1Ia2EgIZ3prsXq2ETNFSK38I1dGLJJ2WqEppUZ+DtkoDFaYo6nGEkTxPiIxuB
	 D5Rizmebb3A7Wm/kI9wjmI8RdLzwbKuBOmWJW4hdAqsT+O5Sv24+XuDyKsIQ0oqpQdTCE
	 hW0YVGQHdo++97TdNPwAQVPXV6UbmwD6L4Ye6tTFBTYP/Kf2p0IjybBWN0U7QmwJb8ZcN
	 0w1DkXFhzv50lWbnSbU4aoxmr0tK6lhrHjxUxTm8F6pinbG4kl2yBjDOEQRALCL9prw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0916E606A336
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0916E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SekmYhy4
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38190551625so24453230eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224674; x=1796829474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=SekmYhy4mexnBquSLGB6Eh7PaJTa9XEffoezU29gG/S8gxHwBKKcOBXzCBhOMC4bp5
         BO/XakO1gWb/fjpREaytN4dTfN/NuHMR6MRDfphwyiU5rTnpgoXmPo1PJ3NyyuyK5jHc
         rWz0VQbEoiIMuc5lakTcENeVPMUwkr3ywCz75yiC8Z+S5OASI/Ckd/z9+odImnLpDmX6
         gEvjgDVyB/1r4sVfk8zcm1/3/uTxMLR0QreT4/BcINqfIDVZngHdguX2f1doSOGUEwn8
         316ZvTHAVxBbkMfAPHY/SCuj+wu6B9NL+sJ1tMuY6K/UjvTrwrrH1NhtDFUejTHTbBzX
         i9cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224674; x=1796829474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKREgam4R+15oaSwLutjzmzJ7MVFi9G0LZYjsMw98dI=;
        b=ByIn8geL1hUxcqdxqNDVO16rySY6D7Ngbb56DW8q/Vgyyf5ic5xAF7oj3B/uriin9p
         bD/4+9nmkHPuVXK+GHBGJO+ksXINR0OgSa52z+gUufSea42HjqVc0XE9AmFXS7LEg8YQ
         q8zzdtPbBgxk/x5J1aanq+fVrsn0uLm9uu57UtQibFnhM9FTyRwCISa22eTfEBrKRVaX
         M4EEVk74xI7+E1v5ICDpWOnE7jRaX1F67NywEOB8lGzTert73vhH5E47kAkSVJuku+J3
         ieTMCRzdJIwbUK29AC4cunX9xOo6Kdr0T28tbrhggJs4gyJCqDfawgME/2tDxebnonHf
         C2ng==
X-Forwarded-Encrypted: i=1; AL+hErFLSL+XvRpnvwuN3QJyevKDfZjMiTBVtw6JJqC19Q47vQM1Wu/XibFcAcNLVV0jEq0d8rZl6Ok=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DHsvuiGFZRzXrUUT3/G8b/+W2lUJm/jb8RKY/x5K8Ke5as8je
	ZZFkcl9l2V0hlYXoTn5F/WLdb2sm3I46Zo33zwq9dTy5NAkoamGJJm4p
X-Gm-Gg: AZFdTZeO96JmHurM8U4v+adPsxwZOm2VwRnSJSnRz7k9SaaZ0Uyqh5e7DWCAYQ3R+zl
	faxACGkC1uhgY78r30kX6iS7xuKTQbUNktearjEprTvYLljIdze2Pg4eYr03ckxJneFufBYRcAT
	vbf7S6fqy2RSdH7Nm8x6AniZqIIAmnXvpEoRYeZExq2Jlq9br+C6AQ1iIayoYSrBHl7k6sPNaRj
	+g0SLtBzYDB3hHrKOqn9FuqObOWuZWolRKOddRz+wHuru03XxmLZZ1ne43+hCOx4SSUiS9GEJSt
	EyB8vg9wZCRUy1UAT7Qmggr1ssUEUMIdGbfIL9s44t6Ptpwu3NuHnInLk1bpsiURj9ddqLIR37+
	45/4XeSFUByqo0FjYE0ZnkhheVxLuyIg+Ju/c6rPGciIXO7wyfUGX/bwOV4abl+Vp4DPbpvqq9y
	z0GbNy4RFjK79HBreCqslz7UJgLaKwXtnwTlsGTu3Ez5D9VT7O1p+WXqxh3g/BrJMAEVY174czK
	3TrvbqvvANbOdhLxmdWi+INg9wgaoVkkWUKlQpoxLDUItI5pidrFcjVXdOG9ss7xR/ooedDRx0v
	Ne4SS//1xsrRJ4jgZliIiumLCRXn2UypJlgJyRpgbwIvr7+5LkabikE1GTjTsQ8dpuBVTBQqLVl
	BRg9AxuD+V/OgnQ==
X-Received: by 2002:a05:7301:4298:b0:387:3b28:1b4d with SMTP id 5a478bee46e88-3873b28275dmr319006eec.9.1796224673976;
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([124.197.199.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm83959681eec.18.2026.12.02.07.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:17:53 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Thu,  3 Dec 2026 00:17:18 +0900
Message-Id: <20261202151718.694973-3-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
References: <20261202151718.694973-1-hyeonjunhong330@gmail.com>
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

risp_conf_dma_prepare() returns -ENOMEM when the ConfigDMA buffer is
full, but the rppx1 block handlers that call it do not check the result
of the write callback. rppx1_params() then returns 0, the remaining
register writes are dropped without notice and the truncated
configuration is queued.

Record the condition in the write descriptor and fail
risp_io_params_buffer_prepare() if it was hit, instead of adding error
handling to every write in the rppx1 block handlers.

Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index 5c6018491160..a5f18aeb1f28 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -501,6 +501,7 @@ struct risp_conf_dma_write_desc {
 	u32 *buf;
 	u32 base;
 	unsigned int count;
+	bool overflow;
 };
 
 static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
@@ -508,8 +509,10 @@ static int risp_conf_dma_prepare(void *priv, u32 offset, u32 value)
 	struct risp_conf_dma_write_desc *desc = priv;
 
 	/* Bounds check, 8 bytes header + 8 bytes = address (4) + value (4). */
-	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE)
+	if (8 + (desc->count + 1) * 8 > RISP_IO_PARAMS_BUF_SIZE) {
+		desc->overflow = true;
 		return -ENOMEM;
+	}
 
 	(*desc->buf++) = desc->base | offset;
 	(*desc->buf++) = value;
@@ -534,6 +537,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	desc.buf = cpu_addr + 2;
 	desc.base = io->core->rppaddr;
 	desc.count = 0;
+	desc.overflow = false;
 
 	/* Fill params body. */
 	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
@@ -541,6 +545,10 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
 	if (ret)
 		return ret;
 
+	/* The block handlers do not check the result of the write callback. */
+	if (desc.overflow)
+		return -ENOMEM;
+
 	/* Fill params header. */
 	cpu_addr[0] = desc.count;
 	cpu_addr[1] = 0x0;
-- 
2.34.1

