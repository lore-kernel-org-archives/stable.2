Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662393;
	b=Ti+exCV1PSImW1s/FGIZ4+snK2nSxB7xXi+Q6MWd2o48Kl5kBOyGoHtMX1JYHPSMCAve
	 lfOJZ2ovsluQnOqDtposNU5cX0MnVIN2Kw9KIiJy9cHQADCRqOGMnHCjL9IDf9xJ/p6/T
	 CH5sOzW2qtWKyUaYwif7zdKK1YRcqqygG31CmeqD8KHiSq57tCB1ar1zjR9NJ+qdHq/JC
	 xBQxa1SmiAT2z6n2+qf7VhA9eBvkwJbD7npZ18seU+Z23+IjJdgxvC2mbPR8sgJU7kDmM
	 sue1wRaxRZWA8ao/x1BZYU5TZ8UU6YAqg9/rtGFZLFCKT1pQ9LKUj/LqmY6wMZiG7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
	b=fs/kOUzV+hPod5bI0LWaAzoZuJHzAv9J/MFhX9Z0lguukd66QJhy7c7JUhoUHlxsE4ng
	 zD41IVTt6jxM3X/dKNL5vewy1ZIwL6y3oTTC8LozwGzxQJIZjv98NlEs2zon10THdNKDj
	 OIiS8mmtaqOcVZZuru9eNHK9MoZpLW1YTJELFgW3wfCKwBHcJ/lqP0YOtniFcAWEzTVP6
	 9MqGVD7REh9MpHnhwQ3wlYnLZ9DcpM8VMKuXmEt5zZFKKb9NaZXzCu1GUEy+K7EEGa/uB
	 +yVmbxXgn2/tpEJ/6Fk1XMqyLqbXXyRX4Lx0um1AyYMrDmreXj9LY20Z5UUt9mBFanA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2609606A683
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2609606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3649505a12.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662391; x=1797267191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=TVkbRIWyLx3m9qf5wsIcTXB/JON8Uns820W0gPrF/fqXcyjVecrWKAayhPNEmDTGob
         hNPp4pgejOHJcvqbGnrVeD3Cdbt5s0HLccO3/8G4701jrRIFC/bf++L9A891lJ+ssTfV
         cBQxrPAnnBAEHUtAGmqqhyBlj4qRFMZrJjKNtnYWGKhSbiOYIA/9lUO/0p/0eoGJ8xNK
         qdQ+Yoxenl35OSSSz5O4UUFSZEE/sKTy8QnSGPxLKMmnPvUjsLvtVDolyneBU6Sqak3g
         N1UL4kSKYSMvfHvqV7b2ZEcDlIrPn05CJFL839MluPgjs3NcuMClYj/a4EoBgLg1vWN4
         jCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662391; x=1797267191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=MoqJRFVsyXbVoFEBgkuzMDT/34nXP1Hvr2QmOps6m8mM5iHHDXPLrdmptu1aDrZU6N
         MBEY0R4A5nCL1LYOr653d2ioCabNwgryYymzy4Tym/JU6S33HIEHnfeMO8tm5MjhCJ7y
         DIUG20Q82oXnItg8podLIGVMiklaucK18KUUXaH26vnT0BrHlrm6dQaNiwZufM42GP4m
         Ve/l5UcsoccfggvkqJPLdLy0+4EHMQfd/QoADAh90NkHi94MExLUCI68Op5JxoFc79A8
         hKtb0sbSPa0g0cqaJk1C0Y5Wg1DCUJvtItU7PaXITT0R+piMY12sJEO5ItpS7tAiSfjj
         a4eg==
X-Forwarded-Encrypted: i=1; AL+hErFjjUZQy9Nq4/jlXe2KkSUpByFOh1sBWKKY3ozVDbkyGbTrd3GHeP/d6R4L26aYqfRbr1nHWqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTVQ0AeSjnSuFmBEg2B3aW9hfTphmEavDjUcqpedGn9/xs/4Ae
	/C3Xa2JZbCtmMJDu1ZNtHDUp/0PK98ytUD++Jd03p7O57Ltx8Pd+w24g9Ug/tHVDeIg=
X-Gm-Gg: AZFdTZeiMSk4+6JQ+qF+6A6KHGSyYRDQ8C9nDZzI+QTjgfgQPqCFu//8ju+57yE/gXT
	+yPufU52//zjGp6TWbf+a97XqgfiMAWxOug1WHY9vqo7cz3H5e95QsBbgHvYLzD3Tp365zgmUIq
	af6ZJudbR38ZklCEw0UTX0x9eyKWzmK6Oztsqh0wY+gFMfDZHFptLAI1qoT3s0aUT/zkzr+3uiD
	dgQJutgSf0sRvSi10FTD7RQUm2C4P8irJ7ppUMvBvRJzrN9DTyRsM/JA84Ud1H4OxzM3Mx/eC32
	AinRZSxrkIDJOycdVth4eQVYppgLwHoj+7kWusERCqK6BOtqB0bPiIXSy5hPNmvHVTNRP07/m4N
	Me0WPs8eN80US0dRraxHCVorLRjCS8rAhBMGWuC6hPsorQpPDMsBDf18Xh56S/7E3E8mLzu8n0d
	kVHjJaamua8wKF376YVjZtEB1KvGNhig/moNgStdtitnoY04mC1Sg4QqRWXbAoiY4PTlE9xTHcj
	/7Kr/h1WJh8mc7Uq8omdB4MOyFMH7vGibKZhedE907sigd68wHRaECFkFwixcY6v2snHqfnMc+M
	RWRNx/aPDJV5sP5lVdQVbkVJ+3WHG/vtG04bLzw3Qpcsgsr4PV462ZgXCl6gazD710QZ6HTyiAp
	a/Fi+bGbSUwsddBZ+IA==
X-Received: by 2002:a05:6402:4443:b0:6bc:550e:f9ae with SMTP id 4fb4d7f45d1cf-6bcc1645d72mr6251335a12.19.1796662391081;
        Mon, 07 Dec 2026 08:53:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:03 +0000
Subject: [PATCH v3 3/7] firmware: samsung: acpm: add TMU set_hysteresis op
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-3-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" needs it, so this is
marked for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index 15d2f708b0c7..383b27235eb9 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.915.g69d5ec7298-goog

