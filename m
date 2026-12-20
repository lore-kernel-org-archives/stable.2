Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769363;
	b=HW3Z2ud9duKoP9/L8DUlRuGQu/Tmq3uovVZ1iuUhh1HJDD7lKv4c7zR4/0OQlWFz2ZYN
	 jZxFoscoPCKkrQ5+ODK2IfL/8KIwhOQACYe7hq0BYvJeTmJimjEF31zA8XFzLmSuhwnT/
	 X7WI2F7LYP/cujDUXpjFM4M4+BHa5K0AeQHwuvDmWW199pQUDkG3LGpmuHRFjNKsthpYA
	 uPWMKuf9oQ78IEGfYC4C86Wcq2u6eewUawGG3EUS3RDoptK68Q2D6G7Q5kmWtRRTlTgn/
	 HQsxXVTFWob4IWEJQPEXWOQVlb3TSeLEY7+RODrROUevRd+rAlYGFsjYqyz9SXUievw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=;
	b=2Fs3uGT02zUM6AT8LGkK+HWER9BRC9PI74sBr9U7J+v88EdngjhC9DGpRYZujHuQ//wr
	 Q/J+tBU/xdgDCU/SccZgXBSsjwVZ3wbC9DArWtK9CCubFW4yfN1F1a/KO+bRGdQ6WyXz9
	 RVxxP8qc42edrZ3eiLAzGaBTPOMwHPFkhIXZwczzhuNi9yWKj+MYNVaMv6Hr0nDHn1esP
	 R3itMaKMpZkUVJsEABg5GztJUmnpZuOqNxNRWuSUzmgf5aQFxfoaO8MjYC3bBO5VCUTlu
	 nusiTfbTkPK1HyuR1FcLRwWr4RQTkww6mEpaBHsPkpXnVYThCKYbdVFWuB2/T/NpB9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xmQJ+/KD";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F7F606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 12:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F7F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmQJ+/KD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso148412f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 04:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769362; x=1798374162; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=;
        b=xmQJ+/KDU+NTwX0JmpxaVmYR5+Nn6d6aHdkNkwsyCIsz/LZgMLPQM0BCBrGSwZhbJ4
         P9Kk1aCLDD4q3m/ARWl7vvIKfagGCsNtd5x3i6lkQDG+K6XvZnGnNFF9r3k+P8Li+mcw
         dAyOUFVDHXCGWu3mpY33GDQpPE0SYbot0IYINu+e5m9CoJ30YvgTsgfJqpP+tLRjNBzP
         0u8p6FlF1LwDY0QHNzI/MEq/z/ncajsYaWe3y2lNaLJgYXtGVChHfwPXOqnNHdvxs8SJ
         +KanBntcYgWiIQHgFluyHMDo8pQAQjq8c2MAR9/MAm9MHAi1AZjfBo6MUsHeL5AdW0Ay
         QNjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769362; x=1798374162;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CXF/ia+OA6Ia52O1Ll9WctuZSnUb0CPEaiJkT28/0lo=;
        b=zv6yHnO7ZZ4slyBPFvoubcCauc8CtxNaMtgtQBrIHZ4LZKmrPy7rt8J9aRRBoHh5LV
         lvNyJanKP5Zc/S5Kb5S5DNX+Vi7HsfN5fVUWWRNeCHgeJVVL3GVoEKgk99uD0Jpx0PD+
         yhZuUU8gxOjW5Lsn8khZ8VnTvac1A0GfYO3buDEs4tByZdixLVhP6Uk0ZXaDlEbmJh3d
         s4kw70vQTFc5Q0v7qSjyotsRKhv1siUruWSBfzUj5cIFe4C5V1q1wWx0aU015BlbJ+U1
         iUDncTea6RwcRj8//+GS5M1tkbvhyvIuQP+wrAf80UOKIBK1RgGt21/Kl0RtfktjICpX
         7bpA==
X-Forwarded-Encrypted: i=1; AL+hErFshYmyaX9Q1BqYKL0oSr96FC3qWsXjv5SLQ2RoXZTeQvCCuTPaVIbeWdbf2N4sMdxIQoRzhWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs9F4zYTQFjWUMxPFTQhJLI2gtJxdSpyvNrD672h0OGtoq0rI9
	lwXdneol3imLWLWV9+aWglDvq1SRseqdJSpcNKysB6LRIQJOiRuV1Qfk
X-Gm-Gg: AZFdTZdXlqJ7ict3eU0hfHJMBDtCMYU+8QP0q1EPmoEt1WHeJnXb0faBtryBvyWXzY6
	n9r+1QFRwY9WfCRocEXCbzn/XkOAC1fl9zBKhIC+A59mP+2TTV+rgsTMB5NA2+dmyBlt+E6tj5e
	U7WhKb/1KZJe8wikd0saPoQuQ1ckMAzgakkEIUByhSAMw4MKseMqtMzvC5R8kQ0H0W/AevI7wo0
	0e3Y5ZSeyQ7disI7zHxXHER9UynUjgp9EDslhzQuU4vvcyNkBRfUS7NlngQWh1klsw9k5VDjj4d
	+0Y6H1vk9dUhpsTwsuzBASBY4G+NUHZfMFAfq5ptZzsX/g/LtRcYbk1pizaNdSqNiUvDAcDvi5O
	07R4CPN487IOa5zS276fJcKl/Ubt/iyq4vK/bBSODnC5KMQgthyXIk1366Ik3gBwV+bP/7OOVqP
	h+j57SzpxvlrRpFZz4iQnse5veXP0w1FO90viTRSUTJg/NxGj3kggI7usJXevtWZbmGz/BdyxBc
	SgfL37qFyjridtjGkEXYbXvDVcVvcrRW/0PZ1dL2nVPMIAzIC4ydnuaS4kLSPOltd5wKuSC77J2
	CjwVUsathENql1JCVYXp2u6CSsuX/tpq1lB4fs6WUUi5twc6PiI/cuG5X6Pj6//E90uLOA0m
X-Received: by 2002:a05:6000:29d6:b0:4ef:e29:396a with SMTP id ffacd0b85a97d-4ef0e293c49mr4329982f8f.0.1797769361674;
        Sun, 20 Dec 2026 04:22:41 -0800 (PST)
Received: from [192.168.100.235] ([154.182.98.151])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm9900479f8f.41.2026.12.20.04.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:22:41 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Subject: [PATCH v7 00/10] iio: adc: at91_adc: cleanups and device-managed
 resources
Date: Sun, 20 Dec 2026 14:21:14 +0200
Message-Id: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQ6CMBBA0auQWTuxNEqtVyEuhjLIJFrNtJImh
 LtbWL7F/yskVuEE92YF5UWSfGKFOzUQZopPRhmrwRrbtdZ4pOxbpDHg4vBmvKPr5C4dMdTiqzx
 JOW79o3qgxDgoxTDvj5fEX8HIJZ/flDIrbNsf4ld5sYEAAAA=
X-Change-ID: 20261209-at91-adc-v7-8097a5f746ae
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Maxime Ripard <mripard@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Joshua Crofts <crofts@kernel.org>, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797769358; l=6104;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=2EE/227Yem/mJgsqqIjqoOJ0IROPn2vCxp4n/jw8ABM=;
 b=I0eAw+a0FCZAFotaYkGg4lbQb03RC2zWZLoc/MLvfMCtXOY568l1KF+CWxCHvCzdLs889QbTI
 lvWPqIKTXbqDqMa5y66DPmQrQxIO8S352aEde4H/J+rZRqpZNUmL9Jh
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

This series fixes a NULL pointer dereference when unregistering
unpopulated triggers and continues with a set of cleanups that move the
driver to firmware-agnostic property APIs and device-managed resources.

Patch 1 skips the unpopulated trigger slots on teardown and is intended
for stable.  Patch 2 documents the iio_trigger_unregister() contract
that the fix relies on; it is not tagged for stable so that patch 1
remains independently backportable.  The remaining patches convert the
driver to device_get_match_data() and device_property_*(), pass a struct
device to at91_ts_register(), use HZ_PER_KHZ, and finally switch to
device-managed resources so that every resource is released
automatically on probe failure and driver detach.

Changes in v7:
- Patch 1: drop the inline comments that explained the NULL check so
  that the stable fix stays minimal, and restore Joshua Crofts's
  Reviewed-by tag.
- Patch 2: new documentation patch for iio_trigger_unregister(), which
  is intentionally not NULL-aware.
- Patch 4: explain in the commit message why the switch to
  device_get_match_data() is needed.
- Patch 5: convert only the boolean and u32 properties, and explain the
  migration to firmware-agnostic device property APIs.
- Patch 6: split the atmel,adc-use-res conversion into its own patch and
  use device_property_match_string().
- Patch 7: explain why the diagnostics use dev instead of &idev->dev,
  reshape the devm_request_irq() calls, keep the dev_err_probe() call on
  one line.
- Patches 8 and 9: add Andy Shevchenko's Reviewed-by tags.
- Patch 10: drop the now unused trigger and buffer helpers and the
  trigger array, so that the commit also builds without warnings.

Changes in v6:
- Patch 1: Add a comment explaining that iio_trigger_unregister() is
  intentionally not NULL-aware (Andy Shevchenko, Jonathan Cameron).
- Patch 2: Add Joshua's Reviewed-by tag.
- Patch 3: Return -ENODATA instead of -ENODEV when no matching device
  data is found.
- Patch 4: Introduce local struct device *dev and const char *propname,
  read properties through device_property_read_bool() and
  device_property_read_u32(), return the real property-read error with
  "Missing %s property", and use device_property_match_string() for the
  lowres check (review feedback from Andy Shevchenko and Jonathan
  Cameron). Drop <linux/of.h> without adding
  <linux/mod_devicetable.h> (<linux/platform_device.h> already provides
  struct of_device_id) (feedback from Uwe Kleine-König and Joshua
  Crofts).
- Patch 5: Only convert the remaining device pointer uses in
  at91_adc_probe() now that dev is introduced by patch 4, and update the
  commit message accordingly.
- Patch 6: Add Andy's Suggested-by tag and Joshua's Reviewed-by tag.
- Patch 7: Add Joshua's Reviewed-by tag.
- Patch 8: Shorten the commit message as requested by Jonathan Cameron.

Changes in v5:
- Patch 1: Keep the minimal NULL check in at91_adc instead of modifying
  iio_trigger_unregister(), and explicitly note in the commit message
  that it is a minimal fix for backporting before devm removal (as
  requested by Jonathan Cameron).
- Patch 2: Drop the redundant dev_err_probe() message after
  devm_request_irq() in a separate patch.
- Patch 3: Switch from of_device_get_match_data() to
  device_get_match_data() and check for NULL in a separate patch.
- Patch 4: Convert of_property_*() calls in at91_adc_probe() and
  at91_adc_probe_dt_ts() (renamed to at91_adc_probe_ts()) to
  device_property_*() APIs, removing the local device_node pointer and
  dropping "in the DT" from missing-property logs.  Since no OF APIs
  remain, replace <linux/of.h> with <linux/mod_devicetable.h>.
- Patch 5: Introduce local struct device *dev in at91_adc_probe() and
  switch devm_iio_device_alloc() to sizeof(*st).
- Patch 6: Pass struct device *dev instead of struct platform_device *pdev
  to at91_ts_register() in a separate patch.
- Patch 7: Replace raw 1000 with HZ_PER_KHZ from <linux/units.h>.
- Patch 8: Convert the remaining buffer, trigger, touchscreen input, and
  IIO device registrations to devm_* APIs, use unsigned int for the
  trigger loop index, drop the now-unused st->trig array, drop the
  redundant input->dev.parent assignment, and remove at91_adc_remove().

Changes in v4:
- Split the series into 3 atomic patches: (1) standalone NULL trigger
  teardown fix for stable backporting, (2) local struct device pointer
  cleanup, and (3) full devm_* conversion.

Changes in v3:
- Address review feedback from Andy Shevchenko on v2 (drop redundant
  -ENOMEM log, use local struct device pointer, scope loop index to the
  for-loop, and convert error paths to dev_err_probe()).

Changes in v2:
- Drop the simple NULL check approach from v1 and refactor the driver to
  use device-managed (devm_*) APIs as suggested by Jonathan Cameron,
  removing manual cleanup functions and at91_adc_remove(), and inlining
  trigger initialization into at91_adc_probe().

---
Abdelnasser Hussein (10):
      iio: adc: at91_adc: skip unpopulated triggers on teardown
      iio: trigger: document that iio_trigger_unregister() is not NULL-aware
      iio: adc: at91_adc: drop duplicate IRQ allocation error message
      iio: adc: at91_adc: switch to device_get_match_data()
      iio: adc: at91_adc: convert to device_property_*() APIs
      iio: adc: at91_adc: use device_property_match_string() for resolution
      iio: adc: at91_adc: use local struct device pointer in probe
      iio: adc: at91_adc: pass struct device to at91_ts_register()
      iio: adc: at91_adc: use HZ_PER_KHZ instead of raw 1000
      iio: adc: at91_adc: convert to device-managed resources

 drivers/iio/adc/at91_adc.c  | 295 +++++++++++++++-----------------------------
 include/linux/iio/trigger.h |   3 +
 2 files changed, 101 insertions(+), 197 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-at91-adc-v7-8097a5f746ae

Best regards,
-- 
Abdelnasser Hussein <abdelnasserhussein11@gmail.com>

