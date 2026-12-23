Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059159;
	b=mKwthIBK4D4o8aK0X/S+C1sijl5cGa5WieTfO/dULstUuScV249MNCMGmd74Ft/Pp+Jr
	 g0MQPJ7mEN/PlX2KlSj4PIvlGab7/NCOz6Nc+zYUz4TzcLb/c7CKJS86V19DvBYmKoXTH
	 YkDOrk/V0AOUgVC2+cS5scTSE+7oP+tDkV5IYxoy4u/X1r3faM/CtNA8Gg8beioPYZR3r
	 eJQ0AjhI7kUyoar+G2xJ01huvRaIxEA1v49gyh8tZVt84T1ch1DyiZ8yOjI77aC1UWQgo
	 70q9PCQPl0ktA1NT6npeANMEI2VNUV9Zl2xW76yVznxsGUXHK/Ib7H81JRyP5MejBiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
	b=v9UQh37i1rbhcpfOLL/3zOQ2kfO/ggMDaL8fjVAq/RC4THH2LiDP9N9IbM+gw2ZCh6iE
	 KHP1cVNYKJRNOANOImfibYInXaJSE5WvN1MJlrpWRFis1523NxaipqTqKRmQQ4NB4sKLv
	 HM2nlRlwBaHOtiiOEQVoc1zN2+LDTpOALvQgOAQhQG4/O7AJYK2X5XpAzyxoeETldEXJg
	 jeU764BJ5Kw0xchylPT82zFibyhHj7wx6gh6yLbzK5lZ0Y1DipMQ4Uq6s2P8V3BM8SHof
	 3fFTDBXVYbAohaRBsQX1jF6Y9yCAn2PHpJHgkxjbN9DJR/HLx7JT6NB4UH32lFLGuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqhls8EE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEBA606A339
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEBA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqhls8EE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so20874595e9.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059158; x=1798663958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=bqhls8EEJmRhi9F4wsc3TTmziGB2TonIAr5sWuUE6vhraATO7OV9eZvGdnfQEdlAkS
         3hH+t9D7JGuCn0AibuSWb/QAs2snaVM0Idm+VILFHEK8t3YRzxLrwQ+xnobRkNowKGT2
         yUhD+qDPjCRUip0RTc5yOMZdomtBsBpmvWG0Pq/BW7DY6cj0WdpJ9CZ9Dh38JOUxHoh+
         2fsD1bO7Q35sI9hoLEEreEczXQlT8/RkohISxou/IZIeeU5IOkn7lF++J8QR2c12rJNH
         3webIS5s7Q6/LyWD+nCwHzDVFkI8J5kOgEJWYtlEXxCQWurAyXqUeRqVY4bZUfKOd+Xr
         AXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059158; x=1798663958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OmYNwUV3uSAuD0wDpDhF12hsv2yoVBE6Ay585c/Vik=;
        b=xgfUR1SYdf6P7rDc/SeU9HKTkRx4vDJYqqV0uUw3XX4NMexdP5iuEcUpPgNM3+QzFp
         sf9BkBRT+n6fIU9leC04jMo9EjxDr4XCiTYzCCMNs5LhKjEnu9KAlhN1ukvBM8+fpH7k
         umsZOot20ryk6OUW+fOJAjQAOUkbYNmnbmAqGGKzml4mnt9y1O4BkcwM+L/4z9/p/K28
         1kP4wSipBja6PpvFwm8Lj3koDqaujtGtqLaSs2NVwlyTAOCkadqusE0dscA/uHiLUerH
         bXi/4TD8N8+ZOJGiQrzKAJyxJjmsTTNeacf4Iy/8gl1HeOQz1jjL89c9m/MU8EgYfeya
         mBxg==
X-Forwarded-Encrypted: i=1; AL+hErFdM1ywWv+/avo9ZSemUOWobocU/ljr2hdWbxpuPdyIH5x+Kc0vYbxkcf9Dsdfz9lbT+cRflSY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcqcN+5q6niqqYk0zmT7OeGch7c2xkwIceToaJLcTlEBv6I1Y8
	vhekj34qM61weQbttwQdN8un6WETi23U8qgre9bU6z2nK/f+xjFGgp2o
X-Gm-Gg: AZFdTZdb82G7c9kUkO9LZAA/MxRZ5IRplw518eaxrXFWXJyIhd0Ysp7uxXbdiRAdLHu
	pxUJ42TyIqEJrtrgFPruAyUknvt6bQqcOefXkziPKWmqxZTHpuJd/SQSuqR+wCGLzQl5IHRSkQB
	C+G6GYux65Ps4ZCAfY8suRdoG/p9D9Z7MB75Q759HOSTv6VUQgaoFtoNZ++/LSTZkdM8L/9ixql
	4PJ9HhqrN5U229LyBjcadguxpiK/wIEM/EthFpP0HQvvcd7OlBGNZTp/9HU3YdTvtJrX66d7rgT
	kStiMYk9qai0hvDw1vXxr7tYzsUZrvcQcWXRfE8H17qrCnrk1+TQAggywMqEFlanbZZKorY3MP7
	6ZqQ0RfyRusX0av5eTJv+GNG/etXDfq4EZdcQtimvXsCzlTsvSC+ziMmewLwZRPOmeLqzSOPv4+
	PJl2Q3ReKTE29HPAedvs/AvSlGyyRd6vselrv9JIxb6VF32jY1E+sn+5rsoYPI/GDcRg+PSPhxy
	e+qgO/ZhuUlS/UYykAvZX/6wvLH1aDsDJt3brqtxES4q9YTg2njsF0A6RFK1v8ay+jeTXYqdOVi
	FxDHz1UrImAHhpbibUBlDRgQ7T8woyBlIwTZsMt1aLPs+BeqBkkKsEzH99Xj4TABLST3hi+v
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr122935755e9.0.1798059157816;
        Wed, 23 Dec 2026 12:52:37 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:52:37 -0800 (PST)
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
Subject: [PATCH v2 1/3] drm/ili9486: Don't widen small pixel writes
Date: Wed, 23 Dec 2026 21:52:31 +0100
Message-ID: <20261223205233.1381910-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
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

