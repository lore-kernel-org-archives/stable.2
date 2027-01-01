Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762811;
	b=k1Lq1FMyELuUQHrXaNmuVNIRtRIBc25WXFzUZmATUkji8SXQF/B3CpDzz8T7h3XP7b5K
	 OIUNHNAE27mM9AeSr7QMsnk7gaEl2CA60PeM+WI5cazvA+0RENK+Ps2zlyzF8OPUHV4dh
	 bNIeCPwY/A0E6AQ4gCQz6/0xwh6DqKWHoWQsMiA21D39DgHy6TC52BSr1c8O5SuKXtO9n
	 UbVOtwAE7Pk2kWNRQB4+YQlyeRBy33FXB+K1DWMtXYgFOYFFcqKeQrKms0r7Bpv68BDzR
	 oCUA4jzm0XsZ9fbdukvxAaKQRd0fI4bdCRcfiXn2rSuJgw8BPNhbKdYeSDRwRAjwAHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
	b=ky90tJ60TAiVzINUKCunhN+tmhJQId3kXFhOnm7cgxkaspGdpKM/2by3QSFta/QPc6TI
	 2VYrJr4myq5V0MtPo7uVGvUCaHVeetU1lzKpeQajo7CTCM5lGg6WWQQGU1XS/hAyAO1a7
	 Cavadi9fjX2Zv0HnsldKo2xlPNOEIs+8mjfxIqdROQVlJw5CZIoOtyZwFXBPPlej1RBRD
	 PJPl7INPx5LoWftMis3PuoBW8ofWtHXJ/SURsAdISZE76lizfixdANhaowPSjFTknGoIv
	 cXF5kjvQ1UhaJxumMsdroybLxBKZFj8i97nMlroQNL6SHuiHJw+OP4DjYJ0ItfFrU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2411C606A6B1
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2411C606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsZsoaVs
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so60811575e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762808; x=1799367608; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=UsZsoaVsdMIbIwEA6Kcp71MMRnSwalVLnK1HqPIb/NUuL0jdV9V8ruAZpTJgqqp8Lg
         k3aSUcv4WeEEeQF1eS/HlFxhVDNRcyZs5BFNgh73fmroU5s0MRG9ciVqRi61Isu4OJmF
         u7Dz8frKFLBEQjMNg7rjNHtDK73OuIgHlmG2xLu8+/oexjHDETgLnOFe1M8nDjJ+fAeY
         9Z9CxPf00vmNj+I4KJ3e1UPf3qBM7JXKpczs/Wmk1Sm+eIBuOSQwVIkalPzOJqt4vcEI
         1tKen71ypADoAApxdgobYFO+wTXo0YYVMFEuxLspUw2BHEU8qR8MPrNgz15x71nJvCtN
         tpVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762808; x=1799367608;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dU14MhbN982dDNIEUxZKdeBIBmjO1L4G6D9d4+AUsZE=;
        b=2FPKgWTlq5O9dWW/pmbyc61tFMiPJ/1k6gaRGgUuwcE7SErm1uZnIfQKV7v/aiLgZG
         xcTm39SMGa2by1XbXZ1U0BWDvR1t/J6TStispKmUn37nPA0U/DBiln2AhFvS1RMANa1l
         lWgWfLjyqNIAXp2Cnt84QqP4qZRftpgs6NdUww9YbLWE84h60BUfhw1q8kxrTjZEZ5xD
         5VTx+xj3P++f2Fm0z5bgbrX8r8UW32c2+GtGuel6U+v5FwnapARpp46KD01YhuDa1bOG
         2mWbVWZj1Ga7pNqsX1QZ2jBpgBgzQg/t8Wmhu+MYLqXNGvlXZfF0ygxgeh8hbYAUHbM2
         TzUw==
X-Forwarded-Encrypted: i=1; AL+hErHWee7bzKmx1kkirCTf/E3503aUCQnpTaJnWIwa4VItdUAy+5ezR0PKd6dhiXxSWtew0zW6bmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtp4uVdL0Zrhe/GeJ7tJ6XFoL6JjZhYMYp0IWxq0C4cefNOeYM
	N+pbPsdfLn0PfXbirsBpdmum/ylNtnNi7phGKPjAdo+KvQAaustWQvyW
X-Gm-Gg: AZFdTZdwy9h6Qp8HUvgVE7ddDyXY2ViaPNTcu7W+adBh2CTOp6MAT1QUUb9hRAFdx1a
	PwZKZsDzTsSPmoaZM6C1wtOhahPMPiliFpZuGFl7TlHxoQTwws+ienzrICWb7lZF9HlIV1AKoI/
	F7VwljVsPkVjgimCPufJevl6RpukixUPheOMXe6/NJxBBIgNl8n1Qyh7S80fU/XEj5li9DfGdqn
	2dAt8k2csttFDgZ7BsMExVD/vQRQYUKwWswDNRVn/WFATgFCQVP1YmVGaxneb3XZpYb6KSQ3yzS
	EG1xRzThqU9ACiteXw1zQdRQl18s69bPidtLNR/7+nFdZCOzHVePTLjNJjbsuGa4J+xfQ5HdKt4
	80fW4tA7Z8orT2yOOT5qNNjqtFyvMDVCB6miNFueTGqqj2K6ktXASOkvbTUwP0FGXhUxg6EcPCM
	FGyQs5J4yiKOa9WypKAU63K66MOiOYEr/eolspgXtB9oToaRlOXnvJTx1pL2i61PqvRNyBkb7Hx
	0QeCXKoKae/AIpIadwL16Ztww9BFgw7Ls6jq3XqlZdxYISl6Vzt0RINlxLD5DHQy6H4tX+cQku7
	sW3NWI3LeRjb4xHXfgEoxstgmSpueRBmzp2FZ9PQxXlNCX0TiWcrSlVBbw==
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id 5b1f17b1804b1-4bdcf8ba224mr461579555e9.30.1798762808438;
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:08 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:00 +0300
Subject: [PATCH 3/4] media: verisilicon: Reject HEVC pictures larger than
 the decoded format
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-3-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1691;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=NP0XMiqOY4Qlop9mIfPGk3IhahYeo38bvQh+KZAV4+A=;
 b=54BpMJlqW1PF+oPEBG+oYJMogO1+ZqaZMGSonBy3auAbbXxnRIqjA3zBgSl9BQIsPPnW0FFfw
 zkxZWAqUFU2BnmWVZGs5s331/StdGkQC0v0iWVpBqA+3cZeX9fYpnbU
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

hantro_hevc_validate_sps() only checks the SPS picture size when the
CAPTURE format is NV12_4L4. For the other formats, NV15_4L4 and the
post-processed NV12 and P010, the picture size is not checked at all,
while the decoder writes the picture and its motion vectors at offsets
computed from the decoded (reference) format. When the post-processor
is used, that buffer is the post-processor's auxiliary buffer, which is
also sized from the decoded format.

Reject an SPS whose picture is wider or taller than the decoded format,
whatever the CAPTURE format is. For NV12_4L4 the existing checks already
imply this.

Fixes: 0d2517b3765a ("media: hantro: Support NV12 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_hevc.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_hevc.c b/drivers/media/platform/verisilicon/hantro_hevc.c
index 83aece426d..a3d161ae93 100644
--- a/drivers/media/platform/verisilicon/hantro_hevc.c
+++ b/drivers/media/platform/verisilicon/hantro_hevc.c
@@ -147,6 +147,15 @@ static int hantro_hevc_validate_sps(struct hantro_ctx *ctx, const struct v4l2_ct
 			return -EINVAL;
 	}
 
+	/*
+	 * The decoder writes the picture into a buffer laid out for the
+	 * decoded format, also when the post-processor is used, so the
+	 * picture has to fit in that format.
+	 */
+	if (sps->pic_width_in_luma_samples > ctx->ref_fmt.width ||
+	    sps->pic_height_in_luma_samples > ctx->ref_fmt.height)
+		return -EINVAL;
+
 	return 0;
 }
 

-- 
2.98.0

