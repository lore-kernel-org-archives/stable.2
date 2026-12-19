Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698493;
	b=EcEh5IEtKDZUiGrHAYE6gISnzscNV+kqE4u4WzKOSWBjGsVzofHgH9kbLEbtCT+uhgJM
	 IntIwp5URAL3PQyr/dNSV1TRFTvyw3eHRJ08iVVUQfnhs3Iq0FLnJi31zCRCoEZ6CXJWr
	 W+Ip1O5gb+u8//53+JOHW98biXcgEflFv3EPTxglFy8+Or1VcMeLb+YatLo9HAuvgJ05r
	 YGmcKSr82ALaUQHcatWONsJh6BpeCCI6MSwDk7ZoJOT/V5Z3MitJtWDIpq4KUWP2JiM/9
	 oh8qr4k4bYkGjHyW9nwGV8Is9SkQ+QaGZToT0YrRLUG2mCGg6f0ee2PXWoDbrWL7/0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
	b=P61rhnEk68oy8I8uzQdTdTRP1TbaxfVkgYyQIzsevUtzcvE8458jHCP3PE0GSE0X2Y0h
	 SEGDmW8nbEiIqHp04nHmRrK7CnSgTGFpcQwUlDmFJARIEggMNd0RqSyO7rSOmxvvGs1OR
	 NZo9SFhtDUArji2r+qa7giE99PO/RpglyTPseqioGHyavDvdqN/ltcLq2da9aVVwSkVpa
	 tf9/p1NCXHMkU5LmDTfqhEBZcTMengzdtm9AORf+vPhAoVDEHaIozgZC1aWaIcX19B5P1
	 fM+s78m1xSrx+pmEDkPa92vVpSFDMja6ZnRXMiYG+pNvyB88CvlUX4NKOVqMNb/WMKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0krmHfyi;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA114606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA114606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0krmHfyi
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso2743031c88.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698492; x=1798303292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
        b=0krmHfyirUZjeXGT9BDv/cinyXtAl45XKhcPOBRVXGObTPOExqjY2gsqq7+FkcyBxF
         JQcIoZ7JVS3L6yUlYC6zaysDkj4xcQKG12IkHdMawlUbUIax4sY/ebepZGEqXNJ4g2lY
         mmQ/9bDIZqgHmXfDEc/bEVuyUaC/Oq63jVSQMdKhLbjClvtr1CQHxPX/15X362lKvZCJ
         wfst6092nJ1WXYI68lTHlZ2OgluqG6C2UztMjplVmrsCs9hbEKp+o0EdUDfUcnqAihlr
         OSPTgUHPaSmUDzorGJe/ItDq2z7p0lzim8dzTt2XimoIb6GPIX+x+ZcI0ESN9iKSJrrX
         qK8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698492; x=1798303292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uOIOcYqVRHgijnHojgH+cGfHz/m4c+uTign4tITv0Bo=;
        b=lRcorFQI9WDs0AUtUNLboZ2dNJ1CX84NI2ERbir8Cm8e4ndGVQ5uGvkRAhLO4Rlm0P
         aXTr5C/+o/CVhofTPU+1BqYFb4jT4zXb5sNN4VUGR7F8IO8BT10UmPTwA/lk/2acNMSa
         B9pFGVFSCwcstQZx2yVs4Rw5zq1BUkfbnZ9mRpSp/8cJPL8J0xugDs98fzz4ugpQA2gZ
         8FckxU0HdgHWdsp29LjhXeU+64q58DrPWWU5aBkGUSd0FdxO6aH20g7Wxvj4Gy4d2yA9
         CkUhnW7bj04awju0uym9L4nN3zbKVwPGVN550kicHYHlHYq6Iy7SyDRTe9eO20P/o+8Z
         TYDg==
X-Forwarded-Encrypted: i=1; AL+hErGQIEtgGwNSWJIwoXYkSF+YKz94j9jUz+x+e8h0LJIlKgZ0zDOVgIDqzbacCrNPBsqvxeLHiZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGItlDuaevSHItMU+MJ8wF0XZfNCW6lPhHkjBGOdRZoNOq1UKxn
	XMZJTFKw66KUpaBvDwLuC9RwKDAg/udWAyexQzlP1olbGqDaeKNxLDjb
X-Gm-Gg: AZFdTZcth6kQ09h8H3H82EgkPHS1eBM0PermlNfCx0K2FiIGcGpVFpaxXMB4yE7Kau4
	HjtI4MmtvC12Mjmzr6WZnauQskCXc7Hbttd06utyZUTzpbq3Qa3q862d9B2LPITJaZheWhxTJiK
	LenBzqVqFNIoIqgJ83wjqPAZZMGAJV1nmuPoiqSnh2OwkNxywJbVFOXkS72VnsKYp15wMFZb9tv
	FenhV5ALlC8cgP/rO0xsESBc8Ca0Lc+EIIuA9wkX3/dlwef47vk4ipCiBKlWOv2R33EpoblXYbu
	PUxaqBXuGp5RLttcMBfoMvX+LyUYIfLdnIfqBn6uQXLZ+9IoQPtZFU0l42fKSseEVqanH+k67SL
	97h2EdeUA+YPabkPpe+eQhaAslKP0s6UtZvL1kaSDRyQVpgQKZvFVlYivEzhnFqex5bvH7/XYod
	HxsUFHhZc3jmVmXeHs7LB3ddAdoMzCunebNQk5fFQjkiR2CwbxA870tdq/fVti3+vXP6oiKxxEP
	i7NODN5aunYBdlcDdg4RxM2PrKXpSy5pca+j+FHy8cDOnqXSBQr6j5yl+MP4MPb+EJ4hCkukruy
	zQYDQ/6nwudtWNJ53iiEUY627nlVHYag60XApNtQ6un97gI2r3d7JPWEGM8+gQ==
X-Received: by 2002:a05:693c:2d89:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38a99ff0246mr3002840eec.4.1797698491645;
        Sat, 19 Dec 2026 08:41:31 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7425015eec.20.2026.12.19.08.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:41:31 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: adc: ad7124: do not divide by a zero or wrapped sampling frequency divisor
Date: Sat, 19 Dec 2026 16:40:54 +0000
Message-ID: <20261219164054.155340-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219164054.155340-1-vineet789thakran@gmail.com>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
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

ad7124_set_channel_odr() turns the requested rate into
requested_odr * factor + requested_odr_micro * factor / MICRO and divides
the clock rate by that. write_raw() only rejects the exact 0 / 0 case,
which leaves two ways to make the divisor 0:

 - a rate below 1 Hz that is not 0, for example 0.000001. With the
   default sinc4 filter the factor is 128, so the micro term is
   128 / 1000000 = 0 and the whole divisor is 0.
 - a large rate. The product is computed in unsigned int, so
   33554432 * 128 wraps to exactly 0. Other large values wrap to a small
   divisor and select a bogus rate instead of the fastest one.

Both end in DIV_ROUND_CLOSEST(fclk, 0), a division by zero that a write
to sysfs can trigger. Architectures that trap on an integer division by
zero, x86 for one, oops there.

Do the arithmetic in 64 bits so that it cannot wrap, and treat a divisor
of 0 as 1. That selects the slowest setting for a too-low rate and the
fastest one for a too-high rate, which is what the clamp to 1..2047
already does for every other out of range rate.

Fixes: b2dbba2b9388 ("iio: adc: ad7124: support fractional sampling_frequency")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Testing: same setup as patch 1/2 (real driver, fake SPI chip, QEMU arm64,
    KASAN + UBSAN_DIV_ZERO), writing in_voltage0-voltage1_sampling_frequency:
    
      write         before                                after
      0.000001      UBSAN: division by zero, ad7124.c:367  accepted, reads back
                    reads back 4800 Hz (fastest)           2.34 Hz (slowest)
      33554432      UBSAN: division by zero, ad7124.c:367  accepted, 4800 Hz
      4194304       accepted, 4800 Hz                      same
      2147483647    UBSAN: division by zero, ad7124.c:367  accepted, 4800 Hz
      1, 10, 100, 0.5, 2400, 100000, 0.1: read-back identical before and after.
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware.

 drivers/iio/adc/ad7124.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index f4c2119a5f6cb..420455766edb9 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -17,6 +17,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/kfifo.h>
+#include <linux/math64.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -349,7 +350,8 @@ static u32 ad7124_get_fadc_divisor(struct ad7124_state *st, unsigned int channel
 static void ad7124_set_channel_odr(struct ad7124_state *st, unsigned int channel)
 {
 	struct ad7124_channel_config *cfg = &st->channels[channel].cfg;
-	unsigned int fclk, factor, divisor, odr_sel_bits;
+	unsigned int fclk, factor, odr_sel_bits;
+	u64 divisor;
 
 	fclk = ad7124_get_fclk_hz(st);
 	factor = ad7124_get_fs_factor(st, channel);
@@ -362,9 +364,10 @@ static void ad7124_set_channel_odr(struct ad7124_state *st, unsigned int channel
 	 * FS[10:0] are the bits in the filter register
 	 * FS[10:0] can have a value from 1 to 2047
 	 */
-	divisor = cfg->requested_odr * factor +
+	divisor = (u64)cfg->requested_odr * factor +
 		  cfg->requested_odr_micro * factor / MICRO;
-	odr_sel_bits = clamp(DIV_ROUND_CLOSEST(fclk, divisor), 1, 2047);
+	divisor = max(divisor, 1);
+	odr_sel_bits = clamp(DIV64_U64_ROUND_CLOSEST(fclk, divisor), 1, 2047);
 
 	st->channels[channel].cfg.odr_sel_bits = odr_sel_bits;
 }
-- 
2.43.0

