Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622800;
	b=LwhblNNK8EIokHAybAALyc5dJslOaPWekseis5NTEd5840RRPdQAebw6cmLGwPyp6Pug
	 XsENJZERBbXT04FKwR0CuZQU3Cjp8CqO3alVBRJJpjXgNQdH+bFE26/XfZCekFfC9iE1C
	 3RGtq6+uM26ooa9GB/9FN/a3mgmDWwRV2pRcqBrgmhlGdCGRMKZV0Pc9CHR6NK8g2g29a
	 lt1OHiePaLTubByAIn3jnXyjmiLjMZgCE3nPcC68xsb1IkwgPNeEe91tFokRyeB9Zdxfq
	 Z7j9x01zbRCViSbJ24jqRo5jPlG5wvrEsifMn26D8fEwq4yO36mHFaf9jxgymoLJcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
	b=JZtArLvg+fxCssK/ITTP668Yr1Gt/ezkc9kzIJ8UPDEcIEhDpTvE48U/EH+B2ILF/9yc
	 HiaT8pnCi0T7ikWkJxDwvdTi1IuvmVwP59JLutPx7DuXW/AYTuIwqD6KztJOrlaIGEB8U
	 GJPsk2oF0B4yd7EInI+MLtO/g3tlLpqmqPQxOtqGJNpvColwG170QmXr2gsVVv6lLi8Na
	 3IaeYk2rvhhjsCPgsU0Voixe3ulvoUsZgHrREZ+5e1t9v6ETBdxbp6W1v8Y+MBdMCDr25
	 tg9LkWt0zb06FpJY9wWJLNu1Dr09JSHZTLTuFDDvXgz7YGghpCboTjOozFv+Zxj9tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2D2606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2D2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab8092b33so10737734eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622799; x=1799227599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=rAXfXsPOwFvPzw9GKgF9k2C3PmO5kB/b5NFY845GYZVBfC0GWTLAO18Pi62IgxtixX
         F4r+SnPmEA/bH3Qul6V086p3cm6WB3FZKV71CYMuft9O3IjjiG8U+sr26z9D7dLDdJYz
         1kON3GNHm7/lH3RUq8hbZPGT1cor6oTcrDPXHr0iTDOMAKaEuJuedny2ZM/32IOK00pI
         wNPxbbX9lRd9OyjzQSIJXQJOiT+kNjp7ICS3YzEFnoAeWKnGfANfzcz99m2wfwQhw5Y2
         GNUecNHtStHrOQ9C8cEzIbEQ7mp5WdgeSbDGaoKIeDOxHn3jVkFmsGmTv/MJ/HAfiDMI
         BsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622799; x=1799227599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=P/1aYnx3XJT8wJFNW8lh7DlurWqVc+po7+IP3IHr3I5PxsgTUl0DXKpuzQ3omrbwki
         aoglSHpI/EXnra8/Scc2y1oQaAaBC+8GUV243fkpCLDcvA+ZJhGPY4T1dOZSGFL8LcU1
         wUdUhLDR7J07GJu58Eoxw1vyytfaYGV9uWlc0PazpfB94a+6YVwiTEAxtumOeXQSpz+Y
         ERw1vucYB0Pb5OMxmj3Cb/j4rHJW2E1TKCCC+IyqThkYTnPiIqfx6PoD4HbAUSz986Ar
         eejuomKzTiZdt0+/VfZlB7o5w5j8MhjEaWzfQ7BYkHlbmyyydRqZF+aYrZq0T+0aT3XM
         pXDw==
X-Forwarded-Encrypted: i=1; AL+hErGxHnE35oD6saTjuyyAvg93f6wXMZx+LqJ0COV/j7GtBQ1tLJz5t80BeLZiz/45QK0Q6R3jOgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNQmp8O3x+ddm1IaNQpZhu+ggn3mgdiWvg7VEupefk7iWxDTrv
	vlHIgEsVllYfBco4FXPXNvyTOA+tz6rbzQaPZCOUDpvgMLGIGZ59768P
X-Gm-Gg: AZFdTZdyQiyqJYKQqWWkkaZhM0OuAXYYQGyRHL1p/ff9kvAGyRVQnwt5ZglY3iDoh1Z
	/F7PAP+yqqB2914piDuyhAWJjwctejck8PPr0MFJVocw7ojETlalesNvWdTGUmIIs19E87+YiFP
	S/mJDO1yJeyGQAI+oeMLu8sBX5S8Nxu3UDlKrUI6lgfOhPKpAAuOVheqYV1Ph3g8nHs1AHuOIkc
	riuIspT4akon+sSQMWSJ7WmSplA9eAs5kS7jXVr0KmG9LEdRYhIFNzw3qh9lhDe512nuXt/iSff
	LpN3Hcx37+O63PK+czazxrnc9PpykDxk7slsQ9kRoWcaVdmJV5jXRmB4PjxFSBkOIbrfcYhQ0jx
	vJ2pmhFQSbauX4N7VQKNZJsTrQWlf0iZfQAvhU9WEc/HAe10XyT3kKtGJcvq2gbw7aMrXcVIzrU
	GpjSr9X4yJX6gBnLQOn6UllHJA4H+Y7sRADjloYglBUa4tSnepccr2sd9ObV/Z+N2QmAoC3B9GR
	VVV0Jl7+di0OHsE4jDupYxxE8ZUOR9Z0sT2Kn3uiH0hNl2BUoogGtW9AlKGxbysxdN/Rqp7fzx4
	+SR6piFXk656xpMS9nei7gsiY0RnR4BGS/1XLtEu89xiqAFy3dVHFkZFtNEO+6/K3vwH9f4xrF7
	l+DRcdPP3ELIKVxvUW47NtSpccrKj3gP/7GD5+/QI/KGEoc8eL8oNgCThfa226Nw7iKQOEVTld4
	3dBKsHJO9PPc++Mqc=
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38b145b4e78mr38537141eec.0.1798622799091;
        Wed, 30 Dec 2026 01:26:39 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:38 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:14 -0300
Message-ID: <20261230092615.60433-2-grondon@gmail.com>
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

Fixes: b4b491c0832e ("iio: accel: kxcjk-1013: Support thresholds")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/kxcjk-1013.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
index 0f49f5a..62e2ad4 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -1038,6 +1038,7 @@ static int kxcjk1013_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -1229,6 +1230,7 @@ static int kxcjk1013_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

