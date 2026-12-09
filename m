Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797985;
	b=zlJf8djhut5+XQTCrBobE7Y6/3uHTDYOz2N7ftXBLrIOyEytk4QoPs5kFB1jyHh5fiZV
	 zWdopoJ4PpSlH0vYMcaIc78a+xg04IbZzbPl75AY6vFqIcY1IJiSZxApbFEWWzntahSDq
	 u891cUAPjunzKEYbnU9wEJuQqfIaY23uOptRrxxqgQiwxmpy5F28D01AE78Z5KlfgONmp
	 gvM4yvy33k26DpYiCfFlLeDZiGG0p2Wdsto4RsFjv69WPuua6rFVN2ibJIftYQcuZKrMZ
	 TUkeKw/VOWJy0YUr4hdVFvBga1KL30ymiF4c1jYVAz/3f1BYFLCIWS0EN0uWvNCDkDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
	b=upYVhfrm/kKO5zo57UN3pziVIhBR0E9igP0NTrIvoURX0bv7DoJLDUiUbFvyyx0r0Yof
	 sT4X/hQHXpD7Isz5RHGST6MO2u4Bl6/EuW3Z0JUgdA4I+SbmR8NMqrRAoUS4kVEmflmSy
	 9KX3UixjAcAm1q3VMNpR9h5jXxvTIVUpNAS2ag87DYoXC1EuUTO4dwylxUlut+HeR+MXI
	 BHSe7+jtM+k8zSdNfRegVptoYPGmkrPx48OL/Sfjz1pDmuhc2J4v/aUTrnu7+3Vrm1CWj
	 g91uqypRbkeZ0f34xBfH/8lKc+0kNIF0Ug6EY1n8Id+7kETJbKuXG2W7hwI6Fey1XxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="KG8NGP/O";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8B9606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 06:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KG8NGP/O
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5578d07096so248748166b.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796797983; x=1797402783; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
        b=KG8NGP/OtBdmQ6uJrt9KeuiEyTj73e1+8uGdEDRVcQOX0m2ZZD9UBmI0zaOA04Jh1B
         /pDctvqSFH9WwiM30FmTbDNKFNaVKFmh7diwQp1ZVW7blHx/BhLu5V5bvuvFpZK81PVY
         rCRnLuvA5B0OIF2qKcH6TVBnex0Lrrfsne637f+iW1gdyocfHgP+s2fNYEN2dwl4K6Qi
         HOkb8GP5mqas9u0UgPaDtQoVibq4DbGqarzLH+z60GxfEJvDONASm90zNbZIeTxigCM2
         HQKo+7Oh/rEokNFwxPtH4kpL1wpxYLz6ErPxMz4lGiEOmYhgrU6qlJSSnsc8kNDGFY86
         GOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797983; x=1797402783;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
        b=st/sKCns13Z926ApJupJBUu5pNUzy48c5+xnahJu3s/fph5ZfkhKYtM8K6Qk8cx5Jh
         WitynX/KZCz1p5Z4PAC8X28CWja/01OWrgkSBmBpwQ1/7iWWM6ZFljgxEpqiVeXzm9Ln
         64AtEE5YpRGq7qqRXwSKjdZyqdByN3fBQsz95CpaZ8eDV9NHP4sogA6P4FErUV+90542
         pP3Z7CWuwyeTq+Jr8ghrQizFLpDggN9nZZ6pDevc66Sse2reuz0oaXxwBXWBnRxTn6WP
         /c0DzJpyhxjOh5cL1T8bGcPqqJC8/18UL4K058qepX99sVadSwM+MmesD08XdGMAhnwT
         ltRw==
X-Forwarded-Encrypted: i=1; AL+hErFjP/bf5bFk9Wd82HeouuvOX/jiKV20zPJXPL1pZaTq4zkdastIshlvlwrI23dznFZNljrCxtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5EqJgCScA6jE17PjegG4TxRdUWtAiGDcKsv6JI2k/UFzOJRuZ
	IqtA1honHEXewWghgNEC6Knv6nS3hYkGWOnCcri+jsRbbxcyUnoYo9Lz0PlKBneO9jI=
X-Gm-Gg: AZFdTZf5SiHV3T5FVStV0tWhhf1XkYCpJArS48U5shRviZQPQfY/pxCiVv6hTkhkcuz
	j2D/8ANNG9zYRRzbP5+kwktJN+o2BTPmwT+DqlgjPUNpkvl9sNOOO0ysv6m8Ffl0//r1kid8XcH
	pIdSp4cd59qauncTmtSUIa+W05zmmfP2f3MLNK+J5MKcXVL3fFLjl5xISTkr+FqsDAO49/fsgI9
	Tziepb7cnQBtAELZTjCIIJhuoXMm0yued20OPLh/f7/F+sG9OzZ4TR1Ebz/mgUIWLqTy1O7Meaa
	WKeUr/OOHusgwjxm5Vsw5a+gbmyl2l2gd5CzwWJ61NC4NVrgMdVxIHWiOFb/KmmxQ+AwNGIVHI+
	se9tR/yRIJgVqGA6VbKBdWeTN3LzmkLiyUb5rb3Ih7GFiV+/5jdSncEUGyrnxlKYIC6M3iBPA9M
	o0W1gNunufmyoYH4IL3dUc3Dt/7a2YIGdY4ChI7m8LSVOkxXXoakZRyNZxw+SmfPiKNunPxScnh
	wzNX9w17aLaqH/o+eaX2JYFOancwQqRBFJeun26wY90F6u5zxsXMFaX/lKaES+nRWRN/kfZPJEU
	x7jaqqtTu0TY69mZ/hJKdbbAb+2HHypvsN9sEjIX4sKAXPBa4/3VtmdriFl21BuZoo5Ya3Sby+5
	MWgzPoQ4EDRYZCU2mdg==
X-Received: by 2002:a17:907:3f28:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5595fc0a8fmr149880666b.9.1796797983301;
        Tue, 08 Dec 2026 22:33:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597983fe2sm52808966b.11.2026.12.08.22.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:33:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 06:33:02 +0000
Subject: [PATCH] iio: inkern: check info in iio_read_channel_label()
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
Message-Id: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
X-B4-Tracking: v=1; b=H4sIAB32GGsC/x3MQQqAIBBA0avIrBuwCUK7SrTQmmooLBQiEO+et
 HyL/zMkjsIJBpUh8iNJrlDRNgrm3YWNUZZqIE19S9qgyIUSDo4BT+f5xN5oa4nmtfMGanZHXuX
 9l+NUygdPtSsMYgAAAA==
X-Change-ID: 20261208-iio-inkern-label-6809922cf3b8
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Sean Anderson <sean.anderson@linux.dev>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

When a provider is unbound while a consumer driver such as iio-hwmon
still holds an iio_channel, a subsequent label read through
iio_read_channel_label() triggers a NULL pointer dereference:

    Unable to handle kernel NULL pointer dereference at virtual address
    0000000000000030
    pc : do_iio_read_channel_label+0x18/0x70
    lr : iio_read_channel_label+0x2c/0x60
    Call trace:
     do_iio_read_channel_label+0x18/0x70 (P)
     iio_read_channel_label+0x2c/0x60
     iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
     dev_attr_show+0x28/0x80
     sysfs_kf_seq_show+0x90/0x128
     kernfs_seq_show+0x4c/0x68
     seq_read_iter+0x10c/0x490
     kernfs_fop_read_iter+0x40/0x60
     new_sync_read+0xa8/0x1a0
     vfs_read+0x1b0/0x208

iio_device_unregister() sets indio_dev->info to NULL under
info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
directly to do_iio_read_channel_label(), which dereferences
indio_dev->info without checking whether the IIO device is still
registered.

Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
as iio_read_channel_raw() and the other consumer helpers that call
into the provider's iio_info callbacks do.

Fixes: 0214b27fc949 ("iio: Add iio_read_channel_label to inkern API")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Reproduced on a Pixel 6 on next-20261208 with iio-hwmon as consumer of
the Samsung S2MPG10/S2MPG11 power meter driver (not upstream yet). With
fw_devlink=permissive there is no device link between iio-hwmon and the
provider, so iio-hwmon stays bound when the provider is unbound through
sysfs:

  echo s2mpg11-meter > /sys/bus/platform/drivers/s2mpg1x-meter/unbind
  cat /sys/class/hwmon/hwmon7/power1_label

Without this patch, the label read oopses. With it, the read fails with
-ENODEV, like reads of the value attributes, and sensors shows N/A.

The patch applies to v6.18 and v7.0 with fuzz. v6.12 needs a small
backport, because iio_read_channel_label() has no buffer check there.
---
 drivers/iio/inkern.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8..dc4322d5a27d 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -1041,11 +1041,17 @@ EXPORT_SYMBOL_NS_GPL(iio_write_channel_ext_info, "IIO_CONSUMER");
 
 ssize_t iio_read_channel_label(struct iio_channel *chan, char *buf)
 {
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
+
 	if (!buf || offset_in_page(buf)) {
 		pr_err("iio: invalid label read buffer\n");
 		return -EINVAL;
 	}
 
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!chan->indio_dev->info)
+		return -ENODEV;
+
 	return do_iio_read_channel_label(chan->indio_dev, chan->channel, buf);
 }
 EXPORT_SYMBOL_NS_GPL(iio_read_channel_label, "IIO_CONSUMER");

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261208-iio-inkern-label-6809922cf3b8

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

