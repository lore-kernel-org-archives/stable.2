Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316852;
	b=Cmvs6JojUzEIKn7JolfkvwapHnU4A7mxhGyhD533E8cOyjD3CvaN0bkWnASzwzIVSPes
	 YPHtLbbZj8QjDyIIp5rxM0x6Y5qg+ZasF7d7GkFltyD8PhUW//YvAHWSa3KPQXT3KpTWq
	 wTxoE2Yqja6twJ/CQP4tkQuC0TgVgWSrk1QWogYnGw3CGWPX/iVrEpsH1+2LeTyruDsMP
	 WRZt/znLdunmdB5RAqBI+T09PrRw8USvnCjEgJCyEzcK9OcGlSpUaT71AeekyiEXqK+xr
	 Mzb1gACfp63vXxxdTdiHtyZrCp04o177jUf3gzlt21WU+Lj31u3IyWOV4REvOv7yuLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
	b=B5uSC08qEt1/0RvgiIgI7lXJc8MHaiU4w2tdS8mPRN9qkxyPq6hZFSBxs0mOs1aaBv3q
	 wbe1Y0qXJsYZUrAvCdOVtzhlKcXotfLr+sVqKj1XJpbNmXScVY0igxLpPuQpJ1/NDvKvS
	 sraiEUnaLTDzNb0VX97pTqt6tIfx1ZgNMO1MGPrmtGFN3RPB87+Smza3GEcBIYvjB8W/O
	 8gFtw+t0BNnhjUGTmKHVdzMds5aYc+wImfZuaTdf7SXa1UYyNABdeK+uDwOqoafvuc1eG
	 EIvkBAvXEHnawQ5H72gBk5K15azx9ZSj2ceDQe1qVoo6m/4ZI3IqS39I+WJH1nRDIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3Nqe7lr;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B66606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B66606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3Nqe7lr
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso46272a12.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316851; x=1796921651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
        b=Q3Nqe7lrHh3cpy6VSy6WRxINoHE2Yd2SLAlkHFsOHPttom5tyyENu6T5scwlqKpwME
         SCEZ+mY8XZ9ZitJZziwGbudSCEAJWBipx/W68PDzbPAdiiCJ3x52bG1UL0scVz1HjT2x
         PccZqsgavTz/I3FZgUrAz/UrpUMDFi1p7lFq8A6pgMVBXn+uyS66RsXSlkYM2r1yPZzq
         AzO4PwhWlhLusThRbWDC5cct/c+RXlajULUkdIydCgHygaf/iq15KYr060Q5j8PtvXnb
         Irdiz+nq+5pGbpFhTFexS3IRxIOPlhax+FGyYwcsCz3QKn2fSYXQGxUpY05KQ3Kj9c/N
         +J1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316851; x=1796921651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8VS2jbxwHrf+aOcq7BMrDV70If1nuAyCRFGGHXNV/c=;
        b=IL8c1kkweHZjHwTUln3l+XYJUIFvY/KPyjAEwb0YmJ7DIFnP1+3W4GDoSKK3iiqePw
         kvk9WU77blTNyb+TjNTz3UiesNGzxY+jKPDZ9hFNWnQDKfP3QBjG+WbTEnp08iEvwWSK
         mkbPWv81AEP8M36qjKds8JDSZ1qoQHk5lHBjd/oCr2JJKhxIgVi7oLZ3dWamWgI+eoVi
         1B7JNOE+URfi61WUzwmbDu+eGRLCicnwJgk1DvRUPt3NvAMcOXj2LPEjNHKyX5//yvCt
         2b5I/IsXgtXYDM8laIEickDGxaUwzdse2RmVuJ6Vao0TGrPRARchltu8eL1sjgfXya1N
         r92g==
X-Forwarded-Encrypted: i=1; AL+hErF9sKCTjpHwXjuLn+qbmG6B8B96vVV6lD699mKs6y6MO8kWBDyTxyJOi9XhscahSGAjVnvA4CY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ex0YFYZXQlra1qmPS3QP6thvFRxIXRF9R7ProOMkGMVYzNC0X
	CA3xyUxA3QUmTy3NjJaQZyxtIAJejb7DEIxqsNMyjXpKg3F+/GtlSD+F
X-Gm-Gg: AZFdTZemU/NOjPyjl4rS2HWB44qmwHRbOTfjzVj9sSPq0RMrj0J6tZ0D4+3dSYQd1Tk
	Tg83XcR6EnV1OdkUnziGssXJFfDe7slj3yxXe3J41uOmk36Wi2kc8K7eiUen6HMIsM8vtRBmyna
	1DUHUgfIYjKh3uWZF9cWvvyEAG9uqt2afkuiqiMGnZaQ7P9kCvTM9I2LzBaH/lWgBTbfAYXH2ua
	KuA7I2kObdLfhxvebGh+zKJnCymZ2urP+ZO5y7GpkCBof39DgAGW9t3dzfB9/yY8ecwTV1iEFvF
	fEB5fmxiZ1VWwzgZtfSU+Aku8vgFw3/1N+j4/B1jLFvJnOpuJdoSlQsVMnTVQCwbdmLe7ovm06i
	iOKhPCOMiHx3w98qCQWZmlu4tkyN0CfFO+PXzkkwRljBmIjULy1O9aKCpjFkL0gGsvsOyHgEPQA
	4m9/uF1Uux6w+osAjEwu0ooC6SzVXXY3X5bwD/DyWR3Ob0PeafL61LCPerj1BK5PQU+43Rz2B2M
	vE77d8kDHgk9lqnttJMShCMsZUsgD6YvAsRi4LAqi+9l7iz5Q0y0osBA3ASvzOay7fCLr35EOFh
	a1imrHk5ydSsM4NLQlmkF2zgnTdRLSMEOrpmXX42
X-Received: by 2002:a17:90a:ec86:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b41c9bacbbmr47077392a91.66.1796316850911;
        Thu, 03 Dec 2026 08:54:10 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:54:10 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Thu,  3 Dec 2026 16:52:54 +0000
Message-ID: <20261203165254.135545-4-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203165254.135545-1-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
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

cm3232_write_raw() stores any value written to in_illuminance_calibscale
and ignores the fractional part. A value of zero makes every lux reading
zero. A negative value is converted to a large u64 when cm3232_get_lux()
multiplies by it, so every non-zero reading is clamped to 0xffff. A
fractional value such as 1.5 is silently truncated.

Accept only positive integers and return -EINVAL for anything else. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 6f0ec4ce6207..6f35bab916b6 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val <= 0 || val2)
+			return -EINVAL;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

