Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496700;
	b=BtVTpBoB6bcrZSDKgUZ84q53uUJl36IxFpXOH1yRWWma0Ev90J6SfxD+yYBD7tElnaeq
	 duGUs1HqT/aWekW8xB6PCursFqO8knhNfEXnL2TQiYaQHXHAsASFKb04eRXeQTt3XEAqw
	 DaHT9f2uMiNQY+aapXoDKeLDwDJwisl52KmNTrulghDr33AxUPo0Z5ek6yvGO4lRd9fj8
	 R0OIVDmr3bjU3L1LLX1SjG1zNj1pPL62jciq+zPT4VP5xi3xrrK7rfT+HjecJmk+Ep/i7
	 F9rGcLDv7trhzBURCDXvEGcTsPegfNkvdn7ThDevEqyDouuw9gZ10AoXhXFWxhBrDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
	b=r9tJEvzoaa2F9pYOGHv/orPizp02x0lgecgypE2WxOmsaK8nTpcq/RkbM7mJKTUof4eC
	 lIcQ9pXzDfwR0w+8FcRDPPxAg/5YTu9VQhE81SYdq2PSwrpPo5NCl8I3S6cRbkrylGY6H
	 Z5mPl1rie8rehSrp4lehDrRR0m6K60rov1TAWTbG3FYinvL+K7Tgn/Sk8emIiqrLN0L7s
	 EK0u35yIRaNaDfUiUWuTWaSWZDCTcyEQ8YgjP3zwHjy49TD+8HEjiPh0HNZ8OHrxtvXkB
	 ObTuErnZsjfjQW5dnCvPgiR8r+ORAiRdW3llLB5rI9qrE5qklCLZTXo+KsVJ79qxGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTE32Zkk;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71214606A687
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71214606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTE32Zkk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2771215f8f.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496699; x=1799101499; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=TTE32ZkkMJcY+sNF/ha1zo4tQaxd6ounEazV9g2raZTfxkjAobc1soRClX50KZpy+l
         uI6/xdaXEL9/6fy7rmnymt7jIXptvr6H8rWEIV0ytQpqtuDr6JnIZy+xg8a63XlEWFWp
         SVnYLrc81kPcezbIheCNyoSXFeaDC6M0VimPXKqF7JvO4JjwbqrWakS2oJDkB8hMXkyF
         301z1van7gf82GOxX1FeU+dqN0brafEd3ZJO6Hb6tuv9257ipyi94222Dnc+RkcmsHb+
         7UYtvfi/O9Nm93uv6OZxvMgPTAuBG5rdxyAIHSLeUSphZ3cb+HdLAwP2Xj0ZEUNpqJaL
         r0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496699; x=1799101499;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=C8qFKX68yK89h8WNIo/wZERyw/z51y4tpM+7RjBYL/AP9QXiW5Jz8bVWtUD0gxOtE0
         5t/RQdmbyrrZEnGL6mB3tpEsYXqXdDnNsjrCbr8JanCGcET2KxHiHELeaj+mUB4kF1W3
         0eNLl85lbZAufISuUJOYlenLaYJ3Zq6HbAyR4+g91++HX3/5P+HKQdTiPUMeD74HLc2+
         4rc4k+h4HygWRrI1fQXTQdb9eLFBiEcxLAyWJo8uxYnhBhPW33kKppTOr5Eq8Kz4WYIY
         8F0RlJfq3IDOQCc+TN1CbKJzkdd4Va4FyZSrKDiKFDgf1DZbW24bA60f1p7zyKBjCf6o
         z+Og==
X-Forwarded-Encrypted: i=1; AL+hErFJFn1973OLp1B1+M9BSzGiwePudwkGbh/Ws4/uCtD2ZFJUA+IuEkf76kBoj9qMEBozAATavb4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe3wD/hvO/UqjNNEbutm4rOaf9nwGdcRgqC696zQSxhsVIzQ26
	lOoZpoQItEpVm8WD4QJ1Eo9lY+kS8bVxDgQuDj6YxR364wW4MiUfZpLQ
X-Gm-Gg: AZFdTZcgJTmt1R/7rToLVUs5epQQRppg35ZcOlJR4YmfAq/OZEqg7kzVCvWG4SU9Dwu
	5NO8GM2p/w+H3eUtHd5bmAuS7SZZvYRjRcO8iyZ50/eeD0i82ki0sJ0Y+Mur8V17QF/SU9jktEe
	ir5J2STNrMlquseY40LkEAtWeFXvp18kiX6m5Nt+ukR859RChY18QW8pLdUY4bL5ydioqzy0mhR
	w8Y4OeHAZ6YvNRaNjpoc+Uyp53LGfIj6ufa6DIJJbLs6OhwqpYWfIun3OYwkyBFvjePmyv2Kwre
	Pby11YNIiyjBo1tADRurajI1qBHyNcNCRuDvUssIyzOq8BPvSRjSfYDxKC6PyY7uL+2ZpRX+BwO
	OXp4PDg3Y+27YHi2Kwtp28Ya0qP4XKQrY38S6qsrhe5IHjTNhjzRcbn0V7xVEOUOCU6o1QdAwAM
	OerT4PdYLMaEoVgO5N2mvIJg+gC8c4kFLt2JjODUq2z/rFV8GBEHjbmEShYLo5wCJOGSgB05pij
	JXpsc5HIZKM8zkJqfh0IY9G/4vSHZV69+hV6zyMcY2lSx8LIqzCRZo+OErtNU5qUjQqgQH1++Qr
	Sy+2j+fu3ZkkS1cA3ll8TS8WoPkpNRsChGjPWVeg06+2vIMii84Rn891HIoDi5FdNIxD2ufF
X-Received: by 2002:a05:6000:25c3:b0:4f1:6db0:fc29 with SMTP id ffacd0b85a97d-4f16db0fdebmr4325381f8f.26.1798496698812;
        Mon, 28 Dec 2026 14:24:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:24:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] drm/ili9486: Don't widen small pixel writes
Date: Mon, 28 Dec 2026 23:24:50 +0100
Message-ID: <20261228222453.624081-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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

The Waveshare displays need 16 bits for each configuration byte, so
waveshare_command() widens the data of up to 32 bytes. It does this for
the pixel data too. When an update has 16 pixels or less, the display
gets twice as many bytes, with wrong colors.

Never widen the data of MIPI_DCS_WRITE_MEMORY_START.

Fixes: cdb702a65558 ("drm/tiny: add support for tft displays based on ilitek,ili9486")
Cc: stable@vger.kernel.org
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/tiny/ili9486.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/tiny/ili9486.c b/drivers/gpu/drm/tiny/ili9486.c
index 755aac1f749bb..7167f164c32a5 100644
--- a/drivers/gpu/drm/tiny/ili9486.c
+++ b/drivers/gpu/drm/tiny/ili9486.c
@@ -84,7 +84,7 @@ static int waveshare_command(struct mipi_dbi *mipi, u8 *cmd, u8 *par,
 		goto free;
 
 	/* 8-bit configuration data, not 16-bit pixel data */
-	if (num <= 32) {
+	if (*cmd != MIPI_DCS_WRITE_MEMORY_START && num <= 32) {
 		for (i = 0; i < num; i++)
 			buf[i] = cpu_to_be16(par[i]);
 		num *= 2;
-- 
2.53.0

