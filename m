Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846884;
	b=dQSB5h956RqjL1dJ1rOu0YIT/baXUbuM+VnIev6HL8QUgAP1Rooh4kzLI1dETVnQL0ZE
	 Wt7/xoJB/OJb7/9vsBYwfX8J8MqKXR5NXH2/X0KCoZVEOw7uvQtFWI0wHKcfcnmxvDbCo
	 Y2Jo04J9NNEfEFYAytn+p810VuA/0SsLlwG1vT2R7GuwvLnQCPWfJn567MycUFVAW9EfK
	 wvR5OXUI+aiUoLylgcGK+3BoqFKntV+EcqbvtoWjpW4O7jP8FrK6/NUJCwlMJSLHFkxhK
	 mOOLhTu1TttqlQZ9qaCG4gfhfbAF1i2UdiE63zHeyB2dKFD4FnDxCvnzwEqTzmYbzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
	b=xh3hPP1Mkv9O7zfQ7sBIGcjs22SnY8S4hGnFycvaFEq2/NXdynOjV/2PbydSwtQmo0mi
	 vhn5BSmcQvuSvWTD43d689JoO4yYrJAynJdIYXdy68EmGfZ/SMGwcVNGuMi4SK2aQFvLk
	 EtGwvUWK1Zc87njuGYeiQyvNpsUFGPZYRLh9v7TWAKnsptcFI+FX4sVXl9ZnJWhjSMENc
	 ackUg+5MXUrwlF+ev//mvwDhds/1r0g/chFbMjfmBz0Cxb5GdcKnOd7VR9RvuvEYrfx/H
	 S8j3slZIONoKkFii1u1k7LliP/81RIarsuUufkB7ezwOVdS0wzIts6HzLMlLwUt9tXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnFDyPXh;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A21E606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A21E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NnFDyPXh
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f715e64388so5913235ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846884; x=1798451684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
        b=NnFDyPXh6wT5Ooanh2J19uNXGCFGhnAJGFN+v22yGtgRxXtXnJLUiejg63xZlOxXoD
         HrEA6oeYjyfKgKWCTgA4xF7sKjPbSeiWgGYTwf1L0ocqELg5XBdoUbzgEvpA7wFEOkUW
         q9UB6UO0NoLrKAZT132JRRHPuZcQ5DubI/Y5k97v19nsiGxM/fbtd1FqRAVBXzEb9TBi
         SROnLyFdlf36GA7OxOprKKOoiAktIturfPkicL+UYSE4z/QJpBYM7PRQ1MSdb5KxG3xB
         ylqLJXf5xzBMIsGDhaRqbVGJI6KpmH+EdKPKX8xeqLsA4L6ZB6neLXpaalG8kjgvzQ/1
         M88Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846884; x=1798451684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DuVZfldAgK+5DW3E/1Y7i5wuOycwiYfq6FyQwC+YlFk=;
        b=GlivBcLD5u/0LgQOynUKVZ81ygyk64UU5Se1ENNDmkqA6SxPP+of7wJPJIOs34TX3z
         +1YIlClIE0rdluscz0/I25B/1uf7edhwcPVBLE7NZv9dPwRKMMmglb03wxRheMz+CnFQ
         b+HFYhElSunh14io30inkUlo4ezai/pmGjwh+xo5hO2rZgBcXXIxL3I/uFpsuPDlY9/b
         vcScHtAfWSA+aYiTcLJqY5KiFPFSg3gP5/1YGrcu623NYIRH1YWplGYIhon+pPI12PiQ
         sBWaphHLU4O74YhdSmuYb0mk8UuH2XT0XQT0t47c1tDWVLmgKaGyX9/mqpQMx8VC1Z60
         Knjw==
X-Forwarded-Encrypted: i=1; AL+hErG/8X7bRtg7OX7/z2DU+waV4jmDTGFEROw3DIifSu7peE71ENXCh115yq05DkVyB4kn9BQRnUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy5IjUSvCy2frCdVI+epIOWqJeEukRLZ0F6NYa2TCcZ5R1PvZ6
	Odn0yVrPnzGCQs9SZzNkoMScXHPpJoXRUUnOJa+TLsAxr1cfGHoFAf/n7rycqQ==
X-Gm-Gg: AZFdTZck0BYaFnMWnp1RnUdsz3Y9T6aAu54dLpXXUVFGtvIkWcT7LpdoEbXSeRHm/u0
	Dj80Wnq7rOt6ckqkZuaWQQ5UzpXAQ/y/+zcO1P003apXKV++n3Ik+3po7gHvUy0xhojFYEvM7ki
	L+FxovKNJCEJAYLe4LYBHWzylO5XffpwukZ4/tU8YYgeL5qAN8wz3RBo2yEY2ZXSslDSdWTL/O0
	DTMOWF529leql1kFSkOFCC8NWSuumsACy07fKwTzLOjfiaiEopmWtJzia8xVi3EgnVtzFm0L3gM
	lE1N7F+J0Ww7Fva+5pQRju+sJI7qmyPqBNYPNQSVkt3ChsRsSEQqZzdanzARkCEtdSn3uuMAG5f
	EjJueomwIcFcs48nMOoNpBrv202VnLCBVz2RZ22IQeEG7vjmxRUQmdRb69DUvf9KWUi/p3ayWLV
	DUwnBUPhtLlxPS4xUlnj6JU1iEhSa+lf+jEQSvAFHF5zhxdnhwY3BTXriOTwjEiLZ+AYpQX0QDV
	sVMCjBM9ZC4bEHo6Puzq5WCIfrZrMD3dGIubPFDNQpIuqG+cKJDsH68BU0rp/P0Q6QtOAZOOc7Q
	T4HDo7zDrx9H868Gs70kMUxShe5Sbffkqqiw0AoGMaJTL9njB7HDE4duRut6/Vcz
X-Received: by 2002:a17:90b:3887:b0:3bb:8bdf:e2fb with SMTP id 98e67ed59e1d1-3bb8bdfe527mr1547243a91.13.1797846883545;
        Mon, 21 Dec 2026 01:54:43 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:43 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno Sa <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] iio: adc: ad7768-1: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:24 +0000
Message-ID: <20261221094625.69396-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221094625.69396-1-vineet789thakran@gmail.com>
References: <20261221094625.69396-1-vineet789thakran@gmail.com>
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

ad7768_calc_pga_gain() turns the requested gain into a fixed-point
divisor and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

gain_nano is only clamped to the range 0..ADAQ776X_GAIN_MAX_NANO, so a
scale of 0, which userspace can write directly, rounds tmp down to 0,
and so does a very small non-zero scale. The division is then by zero.
Architectures that trap an integer division by zero, x86 for one, oops
on a sysfs write. arm64 silently returns 0, which corrupts gain_nano.

ad7768_write_raw() also passes the return value of
ad7768_calc_pga_gain() to ad7768_set_pga_gain() without checking it, so
a negative errno would end up in the PGA GPIO bitmap computation.

Return -EINVAL if the divisor rounds to 0, and return the error from
ad7768_write_raw() instead of using it as a gain mode.

Fixes: ff085189cb17 ("iio: adc: ad7768-1: add support for ADAQ776x-1 ADC Family")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable. v1 said there was nothing to fix because the
       code was new, but it is in v7.3.
    
    v1: https://lore.kernel.org/r/20261219181335.348114-1-vineet789thakran@gmail.com
    
    No hardware is available for the ad7768-1 / ad4030 ADAQ parts and there is no
    SPI slave emulation rig for them, so this is a code reading fix with no
    kernel-level reproduction. The arithmetic was reproduced in a standalone
    userspace program that uses the kernel's real constants and the
    DIV_ROUND_CLOSEST macros: built with -fsanitize=undefined it reports
    "division by zero" for these inputs, and it is clean with the guard added.
    Gains that did not round to 0 are unaffected.
    Compile-tested (no new warnings) with the driver and its dependencies
    enabled; checkpatch --strict is clean.
    
    In ad7768-1, a gain_nano of 0 comes straight from userspace ("echo 0 0 >
    in_voltage0_scale") and clamp() keeps it at 0.

 drivers/iio/adc/ad7768-1.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iio/adc/ad7768-1.c b/drivers/iio/adc/ad7768-1.c
index 7656dcc60090f..ef6551a8d4c0e 100644
--- a/drivers/iio/adc/ad7768-1.c
+++ b/drivers/iio/adc/ad7768-1.c
@@ -719,6 +719,9 @@ static int ad7768_calc_pga_gain(struct ad7768_state *st, int gain_int,
 	gain_nano = gain_int * NANO + gain_fract;
 	gain_nano = clamp(gain_nano, 0, ADAQ776X_GAIN_MAX_NANO);
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << precision, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	if (st->chip->has_variable_aaf)
 		gain_nano = DIV_ROUND_CLOSEST_ULL(gain_nano * PERMYRIAD,
@@ -1131,6 +1134,8 @@ static int ad7768_write_raw(struct iio_dev *indio_dev,
 		else
 			gain_mode = ad7768_calc_pga_gain(st, val, val2,
 							 scan_type->realbits);
+		if (gain_mode < 0)
+			return gain_mode;
 
 		return ad7768_set_pga_gain(st, gain_mode);
 	}
-- 
2.43.0

