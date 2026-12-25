Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188858;
	b=zvdDS3aicApepQm7OJW5fTUigHhGN9rNpSNoWACCC6+HOBw8bKsRUDpJ752PsiHDgvIn
	 5ny7puFSmncYaXvSLgwmYqAq16E7Vzo06wwZNBoI9UJiluiDLClfLN8tqmBAx6SHVu3aX
	 RUVHEEPU6dhpC3AlLBNC6CtUThYQT8qeg3hGO0sJK44r4jFrFMPgA4DFQy0joIMiNBlPy
	 px3yS+8BFfeESNO/dDVwN02UcZ5AqSm21LUcHm8X6KPEe6/DNUEZFrmGbHmlcAiRWAYxW
	 9pXwu/pQKZZ8IHYWO7A1uA7i80lZ59XK/hNVVEKdz/qMGpw9mIFEIJPA1o+pL2gxn/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
	b=dSSC746GJtFgqipmYtSLN3C02aKzM/+a3DjAHqGJVvhBUdJLSq2z8SdeRIKskoEP0sab
	 1cq+inPxHgqNl/kRdkscdiORh/NO5Pxb1QIJoR1hSO3IYi7LmnjlR8ePZte4vCaKF0Y/U
	 BH0FpbLezgEtMuPa4p+sgLm1d6qWNGoT5RNMo2/SG2gcjLiXSzpYxSkLF0itsZxnoBVHO
	 dr9rn+tBvcBV8Xg8+/F7CbclFF1pBEd0TpmEla13lyRuD8zx5UqZCL3rQifrok62JDmvB
	 kONwFjFIVQ0er/V+w8owSla0wl+2YvFJy792q/OvygCNj3eSKsnhHSo9K8MslovDzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYPKfVJt;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8682E606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8682E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYPKfVJt
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f47a86637fso18600945ad.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798188857; x=1798793657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
        b=rYPKfVJtJL3Vi8h8+rC/nt9ng21Ww+a9I8pNQawG1rvydDdc0Wpsgu/kMPfsrJ6OUM
         nYqwhzTZj4k2Rrbpy2mIlbKPBuLuEzlRboTPWtuMdcdqdu4C9jc/QE/7/D+4k9ZFMc8o
         1uikiYwRxvwfcJHOZW0Rw/dEHDplGCVhv9WfIVCJUV8rsyzecZgEaLAeuKuzu48KTu9a
         6vWoN0ZqMz6WnEsVJhuwFCTXpZnwLn4bNIn6Ky4y4JMBF6WEfIpguRuXccmD4zVnVcbX
         lrmI55O/EdaHlSEWTnoHuSCr2r5dG1jku6MBvlpmHvNZQKPmAsEI1cN/L0Dkqy4KYwwK
         aLCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798188857; x=1798793657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mcYOPlhBXagsPxgwsBmTHD7mZ5QRffitsPrQzDzvQXM=;
        b=Ri8RvJAUjthTNucOHr/vwI/Z6fD4ufCerRaiTYmPMxl3OUvtkY/u/OfTsdz709YfQJ
         5lKjSN04tPZlPElcitPhedbxXVZtUkWT1QcSIwDU9dOFICBzaYCcUKBTsLnb/NGRjg66
         OzyV/GPxsiZnHAKP7gnW24ZyaWZSWe0pgGgaemnG/7uWpuR8nrKi9jiphMK4g0GX8oTR
         qybUGWZWuSvRn67+yKpgxEjI+TqJoEqqbA+Y4cx0H8Axgt/tOmu0MBu5xAVtuXvivP8I
         bjwclp58vS+gmQxIrbXPmB4UQFsikdEJHTKAV6wm6oKXas5mYpa3ESFKLIH0yDdx1PJ4
         PE3g==
X-Forwarded-Encrypted: i=1; AL+hErHgOc4oElUCUuRMaKAismNl814HPaImm35yvX063aRH/PNenS0jGBYy42XlA+GzsH8pOVMgBXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF04OkwoV2rwatnwkeRGqdPeMLQl7SuzHV/MjnuCkMbCkI9Qn4x
	eiwm5AHAGMfSckfDtoL/p2CeS/LiRpplp81P3I5zUJcreEHBizGw3jgc
X-Gm-Gg: AZFdTZck8c979mg6/mOfNL6CTGJcOv4mAKaFphCM4ssABgmMKq24S/+Sfb6e2LqpZV/
	o3zvo6GFzUGWS9yEhIe8OGFeN7Bu1WX8Wpbkn3AUiOu1pK6IUmcaKdIdKEpPA3PCOx2DUFTrGI3
	hQ3U1Y3k7a5LrrmVzEgfR3zbLG9okFw3TOaaXakyrVzzAdYf3a5SNqRDAoM6usDlKr5th/qaD1w
	TBrgrXfwxUM9Bhp6WbHNiBGNPEtdpQFmVaU0Rq1pnPic7RB8CvL9hm2EukCxsZsU36gkI6u2G0s
	u3J+oMuUuL8IAZz9u454de9YgDeNZfYu9dECkbPwmMDY5aWuchWbSyDdF6a45/iATeDxSv67Tk+
	Q4TYTXH9yx4fPBZIs4qWa/Kf70lPofwKjOYQYyVMj0uy9b5nnYEYJ6yYDNhXi0abn/BewgJUEch
	W1ozuVZODK0sRmj6C91m4c9WF/A/jxlDd0WXyz9pHQFrUVqs5j+7zDcSn/53+IALgDLU42Gh5N/
	YACfW08M70OndgEJFV72E3nzI8X5vqQElzG9csmI3dx30bcgdkuaN2Cx/E9U8DpC/69A6wOtotv
	Y8k4z7Dql3ZbELaKI4gzjWB6whZ0p1UALSVRRNvbk2mUIxnCYmWAVEQ63VrNUesT
X-Received: by 2002:a17:903:32c8:b0:2f7:66ef:ed6c with SMTP id d9443c01a7336-2f7722fccafmr106006985ad.12.1798188856823;
        Fri, 25 Dec 2026 00:54:16 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm58104285ad.32.2026.12.25.00.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:54:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	ktsai@capellamicro.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2] iio: light: cm32181: reject invalid calibscale values
Date: Fri, 25 Dec 2026 08:53:42 +0000
Message-ID: <20261225085342.39576-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

cm32181_write_raw() stores any value written to
in_illuminance_calibscale and ignores the fractional part. A value of
zero makes every lux reading zero. A negative value is converted to a
large u64 when cm32181_get_lux() multiplies by it, so every non-zero
reading is clamped to 0xffff. A fractional value such as 1.5 is
silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: with the default lux_per_bit, the largest product
in cm32181_get_lux(), with the shortest integration time, a full-scale
ALS count and INT_MAX as calibscale, still fits in a u64.

Fixes: 971672c0b3cc ("iio: add Capella CM32181 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v2:
     - Use "val <= 0" instead of "val < 0 || val == 0" (Joshua).
    
    v1: https://lore.kernel.org/r/20261213105224.237106-1-vineet789thakran@gmail.com
    
    This is the same check as the one applied for cm3232:
    https://lore.kernel.org/linux-iio/20261212100252.119056-4-vineet789thakran@gmail.com/
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    CM32181 hardware.

 drivers/iio/light/cm32181.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm32181.c b/drivers/iio/light/cm32181.c
index a151f7d209ad7..962913b29d2a1 100644
--- a/drivers/iio/light/cm32181.c
+++ b/drivers/iio/light/cm32181.c
@@ -374,6 +374,10 @@ static int cm32181_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val <= 0)
+			return -ERANGE;
 		cm32181->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

