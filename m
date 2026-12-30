Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622805;
	b=r+4KgUxygjAGajgt8pW8Q3DS/2+zv3Li5tLTys2+GYixjRUsNbdxNat9Vyxi/woduK2H
	 3FiFZvVzmKsqh4Cn6Xk0uT8Wky5GNElzxI+EDshxjluL44Ms28/k+cZbd5YJaJOOcOyVP
	 b9Pfm/ZqJujAo2jCXgSrkM+BgxG9EppR8MHhV4rSId/LIbmDjGFgnmpevvPQ0fa+QEaPq
	 N6KPYqEU799lVM7CjT6RNWHXGsjq5e5uu+qauKGmijwFx23qV3s2Hvtpt0O41yyS4R5Lo
	 QQy1fmCb8g7TNqEEuC80E/bHAgKE/dZDeMcfkY1RyVru9vdkLWPIyNh3UGt8SkjNkFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
	b=pop5GssMS83GukKbFdyoECYFuyB6Ce+15JDVyRaJalZ0WGb1s6rA/yhEkRqu3i6stbiB
	 kXiJc4gsybNSh+MlQDAm7couOzdSL2wEVJb3QIgsK3pbBwiBMYTxVUP97Kqz3NF5Fi71w
	 4zc2n2ImK9VXCze+vKIQJsxKQJSl5nFWx+NE7gH2FWWQtKMmBD2JeaZqofMZHsTx01rcU
	 BOZv7yZROquDWP3AMuF6zjG4xu2aSsfzCzXA86CvjhtHAgU02krGJu3QjwkVw7HwRdGxv
	 8vym4HzCS9v3Bp0UBsFEoiDSIAXFa5L79vGoyY+7rhCFTRxVp3uB5TATtbSCObeNO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C7B606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C7B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa42d64daso11793532eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622804; x=1799227604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=xOGAAnYoaeUinAV/X2UbM079/NXzU5w8WwFc7J/4JMOHdOHihht3BJQPfOv3lTihTO
         ha9pzwJT97BlOBuuVu4aSgErpQaB/nBORe4TSZiFAqMidtciQxfmEkWkfz7ZTAPklHSN
         lNK8XmV79A56QYg7fYwYObmLOdIpKetflcrcwOpNcbu2rWe0hC2bW+hCpq5Dd7lWYIFf
         tpl18UZf1yL8NueCreeBbGcxnpiZQX951ocHnfTIfxuKhX6OlZ2Gh+PDEmuf90J1fLW0
         evaQ/Kb9PPmbqPfcmYxVM7sMq/hY1j49KtvAJPPHU5OkaciKvQP21GfKdjxC4/UmyvCj
         yPHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622804; x=1799227604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=lfDEViXCWDG/nXOgd9AXY/5C6QjYO1AIqxacjRTM6YGn9Ickx8ty7VrgByV4T0yhm9
         RWkVsJjK6HBevd6E3ADTPp6MgaupPKTmJegzJHw8IsjQwK7gziXV/SaqWKspizabwMT3
         XwmclKcAqi5jay1wXQXpAgL+s6dJEDQzMlIzLu2ap5QXkIn5YE/pWaAyT+wVGZmDWB6Z
         eCmku8yHUAX7T5ifa1FGBBoCGmlJyGOSXR+pVfLLKpC3Ir3Snfzmi1QOTZnXlDDus3wH
         y0oYGgxy8cBMwU+mxtrQ4UGJ8yYSAFCylOiSKmgsCyBmw/YUXyYU1lDsTdXTh9XTCpYk
         3GfA==
X-Forwarded-Encrypted: i=1; AL+hErGhnOWGNFQBBptPeNIthZwoki4Whlb/MmwR9fjktah7PGk/pWw50kAoi9sOaFtuaFhpYO4lRXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTzOh5mw3McAbI99HusJQFPbpZJu1QgvpmuvgtBJdUjsWjE8Dh
	YAjIQSE0bT8zuPM4Cbw3jORTmZOJiAXPcLCmQkp0TamIhB34+9zMLqx5
X-Gm-Gg: AZFdTZfaPeOlIrzNnpu3fgYw6udBHBZRVww+F241++qYLDvfS+bves0oqaCaHSrpgXA
	GEEkR/zwRRebUhXtRlXkVkbDLQHAhIjK8HLuL3Iy3fG7yMhPdy17sf/4l8rBKdEwnuFgofu50e5
	Z3RhOaGqdLEUfP3yksczfgt+VSFkjGtTYLUY0rvkd/KyG6gFwLb+8MKs+87USKCBLm9k7Pf8zIP
	cPWFSuxbKpTrMz9qDKGV/L+FYs41Wn/sHHXKlBx8Aeyo6R/FjvamNh42CMGhLrwhZe1rscBpp+H
	DbCeKxffQtn8stdP2STT0/mhQxo00o0Mf5k9zXErvUdNI7As/GuoiD10xDii6hhi93xavCdtEMT
	Lo/cHgDSvGt8Nfbu88VtBNhU92TmMarZjvEGKIINOPWuN6t0JNZY2cXYAkiLRFfYaxAnYJ54S5h
	6RfI4uQPeSIeRXjexWWVFKk8i6C263JT/MXyiCx1kI4MWdUx0owi3GTWVdajENtxhD8WoZVGwca
	bKgDZNugMxeVGrvITHLnxYsEzB41i6PVQeUOltW/AS0cJQ2eJWfRXNUb8KKg4NJxmB6jH/+We+f
	2h6Oy88RPcotQimsbxaktMZLZHmohJ6LHUR/sLsBzs1OFfwvSPzronD/Tge6yt2n4+obVHCi1xc
	pwm9kWq5KNJYd2y4RmruQG+ZVcnPKeEPsrzQLmEssl2nC/8cS6yjR5U+CNOjaAtr/1/XQlZffpv
	54xYTnR9lGxod9pBQ=
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr27436667eec.23.1798622803786;
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:15 -0300
Message-ID: <20261230092615.60433-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092615.60433-1-grondon@gmail.com>
References: <20261230092615.60433-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: 22b46c45fb9b ("iio:gyro:bmg160 Gyro Sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042..98027b4 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -765,6 +765,7 @@ static int bmg160_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -932,6 +933,7 @@ static int bmg160_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

