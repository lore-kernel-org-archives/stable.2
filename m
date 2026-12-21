Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846889;
	b=R8Bz/Yhk9Udnh6kgMiFDJiaD3PO6q/2oplvzORl9Gtn8966CmVV9WcBf3LUk36gHuUdq
	 D0PJyz5Ea8oyYQANpQf7V5E0YIZBhxUUMuCSn94twCSNSoSo3FUlm7NKNJR4+2CazXCFG
	 34N2FjgWUVxRp2Y8+pCGVRli8pp3PR3OLXxzwoovFNVsGLEWTiQbnBUr7UZIl1SPM9kOv
	 1aFaFWv01Ztjmitq3/JE3YSFTHJ2LjFJvIeGGa1IDSPG398/c8X72WyHOFNljkGXtdEoa
	 C6OC3kjXV+7TOCqr2mY/CpOwHbB7MCSGvtzqd72RqTF5hz7XDrzYvse2mUFXh57ewTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
	b=3kc8bSlU5U7LU3zx40K2IKPmXjkaune1GFgODtaXlZDca9MAv1kbb5y0j1n+aNwn61H8
	 Aoo+lpMVhhmbsF31KhK1Wo+VxRbUrukq5mEonXWNhy7hZ1UpvnfyLkYC1k6Q33/2Fo15w
	 sVtwiRjOa3OwKgigPmJvN9lvyGTvTzDtEwmGOUNoHrRKRlYKI5cAn5rl9+XRmp8lcpP3U
	 kUsZJW+PrMNGrZmzS5A5FoxDfjMcvDomLuiVBmuKW6lXBaBvcaZZ8KGsBHOUZP4j12jLF
	 T1+RbdKl0vL+Ku65b8vkYcKuVFa00DaMJ0hkHQ+YuM5Kd8RnubTGnTCABm47ORnhaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBZmnIoc;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AFD606A338
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AFD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBZmnIoc
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f72cbf9d45so5027315ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846888; x=1798451688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
        b=pBZmnIocWAlKJ7HfU1cc3PBVvydBZYl/KaTFYzTTWSP5tpS2cFE+UEUUBx5oSfQFqT
         S0WjDbceovyP6Ctm5KDyqjO9qJW47F9lDy6m7IoNq3fdseJfDhkFNCEGRTxm/KKQe6z2
         dou/bhO4fnnL+nTfWqNJHlh3VOdroK5xcdAcD8Si/eScp1WR5Sz6R4m/4dhXs0V+cfsj
         vDDC1bzJHq2o/Dcw7w33g+7KRrDbKJRc3cS1BQh+sEME6xjgqkQ/fU2wYseRQgC5pC/C
         33jPBA/beyTOQtDA4F/BXhOYxjLDCTONQbKYvQAm6mAqynCnXiPFbXb0VXU+7hCt07s4
         32ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846888; x=1798451688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gBdMRaSMKBPhBR+trrLHZtm+Df68exmBvTWntSbpAY0=;
        b=1+pm9+VuH1Zcd1U9rGpKp6GDEopyXjPS07+CvTtFxFtoiEmi2trHVmk8ieLofckMCx
         OdpyA/CFnEvXmxf1W3kvl0Am93aI6R1uXnjJ0vq+KNhCuK+UzvhVc+s5Os6MKpIMX9M5
         hfA443ewaQV9B9bJXL7F+WLmYcQbRIIxb3ji0T1Rq2yx7PBZcCJekh8cjM5wetivKEW5
         9e33EyHlrO6KeeuB8F6fuUo53lqZ5Pa8WoGnc41rLoBRlCpQvMgTLyp1g5VkapWHGzNU
         r237VziS1g8MBAga9nnt//ZIDiSBW3HuqA2h6SmJfCBJbOI5aNCO06L2gfi4+pLsSOXK
         kM3g==
X-Forwarded-Encrypted: i=1; AL+hErH3gECcOLDFFPUEy8eR58rvLi5/oisa5WDitE0bym7kOxXbEdXpYSd6XM7v4tU2cwqaIuCZw0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOOlPwJj+/9vrh6V2s1ldur0HKg2mUFJpMDbg45dVizC5AowF4
	gobInfVfvR1QY9KClb5yY46mTbaoYjHY7ZH28o70A5u4jyjpWcmhz7fQ
X-Gm-Gg: AZFdTZezjEahIJkZJ+wxUw+yCWyAsiENgaVxNuR5dl3ky8Ii7MTKlwigZ3wjHgvAlt+
	kSjgpkI8BQOEIQRNXKXZ4KbqZS3QAmV8s3kCVmIdxxf8TdSbHNXjIjE5nL49D5GhLtYjrKyFCOt
	Vi3+ubCn40Oz1OM3L6lbmyB0auORu3xvcs3XTGhxaXyP+Jm1sqGlGpImVtzXki0PAJBlGnURnzv
	3PvTb2mJ0KQDNww0mFhsejBQvtsc52PblhuF9g5TAD3nQZZHVfkoFurQBCjI9drH8OOUhZ79p01
	NBeS+qXXmW9v9wJjQuUlZT7blIHgeLgq+OBS23et+mdY9W2phh5kSusTXZkAkddSaUthOt8hicV
	/smSM1k4TkhTN2fUP1/pAnyEp70upiAIJ/ekkVl1yyiZp0aG14ijvnYD9vIzbkZHUBG5xD9/1i5
	T27oDcooIBEFfHVUOCbvDggOnzQxi9bgGu6sUH78IXzlLVLKgaj9Asq6VDcVR8AK5zGHmeyNlCk
	ndgYTasCWRn9jNAOXWwIP6/o3lGVJyY9kETcQfLIa8fmelX5KXsSjGjDJfA+2yIGgCkUNQCWPnp
	qJOkCQJ0KcXcJIPxmTHK35u00LxefVpOsEMtpNHtmMLuEXwc0QWX44ylHjs8G9jK
X-Received: by 2002:a17:902:db09:b0:2f7:5749:adb2 with SMTP id d9443c01a7336-2f75749afccmr5314085ad.13.1797846888155;
        Mon, 21 Dec 2026 01:54:48 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm40968905ad.71.2026.12.21.01.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:47 -0800 (PST)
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
Subject: [PATCH v2 2/2] iio: adc: ad4030: do not divide by a zero-rounded PGA gain
Date: Mon, 21 Dec 2026 09:46:25 +0000
Message-ID: <20261221094625.69396-3-vineet789thakran@gmail.com>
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

ad4030_set_pga() turns the requested gain into a fixed-point divisor
and divides the reference voltage by it:

	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);

The only range check is in_range(gain_nano, 1, ADAQ4616_PGA_GAIN_MAX_NANO),
which lets very small gains through. With mag_bits = 19 a gain_nano of 1
gives tmp = DIV_ROUND_CLOSEST_ULL(524288, NANO) = 0, and the division is
by zero. Architectures that trap an integer division by zero, x86 for
one, oops on a sysfs write. arm64 silently returns 0.

Return -EINVAL if the divisor rounds to 0.

Fixes: 185f7b6cee61 ("iio: adc: ad4030: Add support for ADAQ4216 and ADAQ4224")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2 (Andy, Jonathan):
     - Split the ad7768-1 and ad4030 changes into one patch per driver.
     - Add Fixes: and Cc: stable.
    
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
    
    In ad4030, gain_nano = 1 with mag_bits = 19 gives tmp = round(524288 / 1e9) = 0
    and passes the in_range() check.

 drivers/iio/adc/ad4030.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/adc/ad4030.c b/drivers/iio/adc/ad4030.c
index d619501290831..7847d6e278b09 100644
--- a/drivers/iio/adc/ad4030.c
+++ b/drivers/iio/adc/ad4030.c
@@ -504,6 +504,9 @@ static int ad4030_set_pga(struct iio_dev *indio_dev, int gain_int, int gain_frac
 		return -EINVAL;
 
 	tmp = DIV_ROUND_CLOSEST_ULL(gain_nano << mag_bits, NANO);
+	if (!tmp)
+		return -EINVAL;
+
 	gain_nano = DIV_ROUND_CLOSEST(st->vref_uv, tmp);
 	st->pga_index = find_closest(gain_nano, adaq4216_hw_gains_vpv,
 				     ARRAY_SIZE(adaq4216_hw_gains_vpv));
-- 
2.43.0

