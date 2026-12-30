Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624158;
	b=qY7ys2HUUrAyBJEdY3U2fPRr2Bluy7kireCs3iNU9RhWMAU1wE8CNAF7cmKg50wUjvOC
	 hdj3WBLgXBlXf4S/SNKxYSdtHqLZE11uoqLy2Ky0nAMWjV9ecz8HYx14nJNNZXwg2yH9g
	 cubAFzzD9SGvcagLgOGxuntAw17r2XNFmbEzCOxpoMdDgll2QiX3uhkLhLyD0OTCl1Rzy
	 U9SGYpakRE6zF4T9L0mADQviZhENrxrxGVtuy4q55F2tFBlr4tzF+ixjJStKPH9fZyYBb
	 eKjZVbfIR4GxkrWKEnGjmz1xQOp0JOGfq8NAxCJRuJZU7brZiw4nja20A06FpYSi0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
	b=sgEfnXRlo3g7Qm32hgNIoRWM2QReCpG0XfKeZz/Y/ZQaTjdMyKoYbnfiVBJAKhjhMxxp
	 bm+Np3McLYrKhAlHEDM+qV9AsQDJGon/PuYkCW3Dw1BYp+HzA9yVrAPS32ihQjQPmcQNa
	 /0EKiC1n4wL31VeVHn8UV8GUZ7xes3RKghN8DHeLPKNp7aakPuBVqm9ppqDuXtr2oa/rE
	 CV7GFEg8nXhwASv5nY5rpaAhOXJzvx79DTZMmejJn5NPP2K/Zzt5nomJYHUiHe4BB/qnq
	 zB41pUQaEMByiogZZ7ebIcCY5B3lCklGnQIzXntpAvFQKC5Ec0QPJkldSscHM5IO9Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCC606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4BCC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11808682eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624157; x=1799228957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=GWzBtt+OpnbU8kuum811kFFwnIm/YfsGZSycYSSk9im5HKIH3kWRaNaZqyzYLx6e3o
         AVgqv1wXe6v91IfKCqwUCGLXeOX1+YktpJYybDtu+bBJ7OdSeKrlLMXUp6wbExjUNzWJ
         WDLZrKKJjC0i7aZq7SbBjiqThZGRxpUOICN6Qrw8mr1ZdEBtU1uac5xseH6fLAYmTgZC
         MCrSPXZjse9oVxv+W5zRgApBz3N1yclTFfOuKTq/rckL+H5h3GSDdQfXmc8HL+JPbKXN
         8ccLVe6nsM/tYPoMwJcMQbXPmEb4MC4grVW40i7B/7ykVwT/FM8LMMpnVuWxR7qJC4MA
         Azpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624157; x=1799228957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=V10wy4FUy+qJMQkvk5UcnKYELw02uP1D4TL3iKztBfvlW3dwjft+ULQDNDAez0+tg8
         OxsnwwWoVPvO6H+8NFWBAnmCRTuHq7xYT9NgoE5q9OfgDSBl1EpTCueqlyy//wu5SRJ/
         67Qqx/6KXWFowEQcG5YmDrEY+tpWcmOtc9Dl31L5v511ffMW/AyY7IcmT2CXc1e11fh3
         Gkea6I1xc1o4SkODZhiMOFhe7EXkkHBjUtZjOnzN/wvB+8StcaMU5DE44X5Wv/fLphTE
         m6ba9iifkRQoABd+XSWHz/2f5QiAhEROUBAz8bOaTkvi6bnhUUpf4QjTButuu363vy5P
         Jh0Q==
X-Forwarded-Encrypted: i=1; AL+hErFb9gF3CWcUskyFv4xL+f2+cCDz5MNV+bMdg8HZVNrSLtBXSgUlYmO18vJzMIE1a5qoK+ZmWow=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsH4jcnZfkAftKRIGCifm23GV0RB9+BS7rXlN1t7StQ8qrt72Y
	xdF6udekm3VnCBfrrzwZINXEoK9TWYPNnGcNOtAB6wKWFoN4uJfDy89T
X-Gm-Gg: AZFdTZd0j4k3Xc0ysa7/e9379T1oyMMykObaFaqtyVUDYLdboCJ7F/9WfwyLB4k7Q/y
	Yfc+cLNxkj7bHKohrMxGSriP0qjaiw96KONe8Xd6Hcvd1C0ZeLcK6gGMF+ol6dct/oSv7WQgKKK
	9Cb9BJwnZHvbv6HzPOt+pUD7z5yR5LZVZ1QlNNufCek9BUwstMSROhHqY+y9aRXoujBjCQX8Kkx
	mP45iep0ly1NTJCBJgRKAosO+rcXJAhePSjdsptSFX3q8qNxUU2ZHkhaOR8vpcpVm4dI7qB+0NT
	ym6X/PSyVvfeD2ERnOpq32JyckCndwcpxFUpnSNVxwqLuoxRArzxBV67hs81SFGUSd+JkP6L5a3
	fABwC22qIguL5O0lwMGgfVhKahls+AEASpjB3nXy/cCj/RiWrHJsSJxrmLw0L2wuWGtGzpVTGyh
	KpPTQMa7hR5TgWk9rdFARLPJCYwDdZKX9oVaR1LyiwIGDt1YBHHpTV9PmCCBAESUp88Py1HdQFM
	x3FXNhLjnvkMV33Mk15Z9ZWcaRvDtOdL+H0brsWs5Vy7uaHXZr9CBeo+KpJnwBypz/9TSKMlT10
	jQG8NpsjEli+/Pn5Dm5kUS40d0/rrBqWjjF3tuidThjpZb9FpI5YcCuVnnHGLuVjgxkj2P1/y+F
	YFCpfS+hSlEGcFQ7OqfO7vR8/cSnKlrWf8vfF+epHksJTG5bnIrGOBETF6PAFetwgMCsrUYEDcK
	lvDV01uKCpFBmwcWQod9E=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr36158269eec.3.1798624156670;
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:48:55 -0300
Message-ID: <20261230094856.66025-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis and direction
has its own event enable attribute, but all of them share ev_enable_state,
so two concurrent enables can both pass the check and then each take a
runtime PM reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index f7e44a9..591881f 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -934,11 +934,11 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
+	guard(mutex)(&data->lock);
+
 	if (state == data->ev_enable_state)
 		return 0;
 
-	guard(mutex)(&data->lock);
-
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

