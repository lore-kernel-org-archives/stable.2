Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869440;
	b=kEQJ3LS6pbOaURaZ0CwJHbU3zf5ALadaNTSPDAGIZO5TEhCvXPAx5nV1XLbSlZGeaDnA
	 2c0iezyJ+P9G5qCbW/fles2yzp9AjIk7uxcLGGHYYgdaVN9WxznsJMUDj07psSwngzz7y
	 7BcNLefAFThk3GkyDmqI8Q5ie5dMcALrbP5g2eYZIQI82mp+PdRu4PB00t2+Bp4F9tnri
	 YfdtsfYny/cooETVW8M5s/j1eZBI8DzTYgoiQ3eC7d7ZqyJCv8ciji1uqNVHRU4iaXvDr
	 cWGFNnixG6QEQyruhiIY+Rj9Q24ShGoYdmz+EoygMFTyZhoGzlGH4dUtsVdPkNAYavQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
	b=XuhD68eNWd5F2pEtDEaPPr21H6Za8hGI1vSFfZOFiwM/rQ0Vod1/76zTf23+4zAnBHb4
	 A1+aXUCLmPUCgRKm+fFPwz1AuQGDK/xH16aEcOIVJYGdwf3w5qvYd3yYYsq30I2BQzAYh
	 XfIuWEIA/gXmnN5gq2hv0ODsphuSBkl68SgpTOl3M5AcsXu01u4vjIqxZPBbtd40cbPzf
	 mb8zwg7yFi6hnORXv51ofrZCIhXd17YAe38aNrfH9HpgABGHm68GS4XMU7P7CWsAIUdqV
	 urX8fEYZZR09q03M3OOTwgSMT00BV41v4s3h64vS4q8DBcRWNVd18xKIWorMpkY2QFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C8C606A681
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C8C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2tKotQ
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso3518427a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869440; x=1798474240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=jF2tKotQab+at3WbktfqYQxaZ/ByFHHLKVPm5pzy/IUh6gQC5G1kLbTm/zJJwYKJgT
         OCeuozf7XcO8/bB47/qOAmDK26t4og8DRJwX5QwxA4H3KXIphSBHM3lwcAfPhpcwgO6k
         iIp6KWTTZK5XAuSXNhCvRncKtu9uU6mjiTCyl4F3l61TOTPYFtfq63CBzDkVotQylLb7
         KnF731xSYAtTkZ7intYyQkAwYz7vsLCYTZcJE7JxzPhjRUzo1zUlVyO0CuMkqpNt2dxa
         rIlvKy1VP6SSwR5QAnwEzWYbrVo8i4PYtg7Ot2bEGNNHCKJYEwUf+iJnUUwNj5WhHQSL
         a9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869440; x=1798474240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/eQXUD1/wL/Ju21wWqRrK4xUA5ycBDzlMYtQxzk9oE=;
        b=IODzyvCMy8Rr8pTI3ngTYFjQZS8zSjQ8v1bGsfn45Sr45XTBHN+bcIkJwPftNBQ+ga
         HtwZe5Wg4B37ao28WG8ClSr01jnqhu9zwhZVdUknxElGBzrp/n7QAAP0msUk1GfjlNNl
         /FUjuUjUYFaL4AWUriAkRENtRYLCVqYAVxnzo+1pFVMp4AJ8Pxge1ARrnboERO6waYYQ
         AP/eut7DObFmWHm0XoG6qeEgX3ZG0XuPPcZfARdVCT7o2r5wpnbryhlh9uq9upgnMbYc
         YcvWixMY+gbQlJEDze4TT86K0pgnECiMoyl+2ZNoxxl4A4Deq0KTuPGOSFgPYTO4Sff8
         /8aA==
X-Forwarded-Encrypted: i=1; AL+hErFdEUEokYM3kZ9t9+/bZmjRvf5NeD+IZrhScvQM5/sHcv6qH2nCVJ32JE/GFyFTUi9gBZK60ag=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSmR7jBvHyH7jUcC1u+bZrKm+1kT06J607xvZGO0Qy/nxRrKQn
	PDofYlukYpTAjhewuMrJWDvwRxXL1rWHrqWnonrWDlDJ6NhHRefgrDXL
X-Gm-Gg: AZFdTZdkDCNavEO8VYvi+hQfUImYYTY56bcc5yvaTb3NXzJOgf5CwnxWovTr3seKIdn
	cvVwiFPNn4ajsHBsBYTk7XUtvU5AyIK1fw4oB1SIVC/rOKh/OKRLZ6BklCpQ11a5i16M8zm11vO
	2CYYdSPL0QJGGVzgG1zZXOTYiXZWwlG9hjc8GFtB2nt/1qrwufM6Dd/FPPYjLAuJtRZzFRpMaGC
	gwlP6ADnrIYkYYKTZe1v0JVBG76bPxMBZ004dZZHxWfEtygtinLS11R8/V0AsngVZayrTQQytrv
	klLLlloRNhrV8OeeJXD5wViNuUOvQuNi/C15oC/kH+dALeU4C9jF+fSvKdJCsvqrhz57/pUFQo0
	FfwPsZLU2s44lPxQOww8tCL+/1iweyN2BX/8C+DNT0Jsahtj2pI17pypNha6JKxG40x5LvaTZ7b
	JH7t9IfJwiGa656kB/Y7QXTZPrxRKDo7aaAXQDZmyyrCTkUXUxTa44eNRv80CjvQzVh1J9owHcs
	R3dg5szqIWFdyo5Ihe5NmrK+A1uJxxIhAXzTRvm+oti3E+UYe44UWwHfZr/vZX5qQpOOyxgRqOw
	Iokgyi9DVN3/TLZM+ZtpNp6LZEDJxslDyzmrdkdVQlOn2Q/eyLfgqptG7HWDGAYzP7xgjRjldhU
	c74rS6G+LunMFi94=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b9b3e6d633mr5922878a91.56.1797869439722;
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n220246052065.netvigator.com. [220.246.52.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b08d8900sm12415046a91.11.2026.12.21.08.10.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:10:39 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: adc: ingenic: request IRQ with IRQF_NO_AUTOEN after setup
Date: Tue, 22 Dec 2026 00:10:34 +0800
Message-ID: <20261221161034.557248-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ingenic_adc_probe() calls devm_request_irq() before mapping MMIO
registers, putting the hardware in a passive state, or enabling the
IIO buffer. If an interrupt arrives during probe before
devm_platform_ioremap_resource(), ingenic_adc_irq() accesses an
unmapped adc->base; if it fires before buffer enable, it dereferences
a NULL iio_dev->active_scan_mask:

  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  ingenic_adc_irq
  __handle_irq_event_percpu

Save the IRQ number in struct ingenic_adc, request it with
IRQF_NO_AUTOEN after hardware initialization and IIO device setup, and
enable/disable it in ingenic_adc_buffer_enable() and
ingenic_adc_buffer_disable().

Fixes: b96952f498db ("IIO: Ingenic JZ47xx: Add touchscreen mode.")
Cc: stable@vger.kernel.org # v5.13+
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/iio/adc/ingenic-adc.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ingenic-adc.c b/drivers/iio/adc/ingenic-adc.c
--- a/drivers/iio/adc/ingenic-adc.c
+++ b/drivers/iio/adc/ingenic-adc.c
@@ -109,6 +109,7 @@ struct ingenic_adc {
 	struct mutex lock;
 	struct mutex aux_lock;
 	const struct ingenic_adc_soc_data *soc_data;
+	int irq;
 	bool low_vref_mode;
 };
 
@@ -770,6 +771,7 @@ static int ingenic_adc_buffer_enable(str
 	ingenic_adc_set_adcmd(iio_dev, iio_dev->active_scan_mask[0]);
 
 	ingenic_adc_enable(adc, 2, true);
+	enable_irq(adc->irq);
 
 	return 0;
 }
@@ -778,6 +780,7 @@ static int ingenic_adc_buffer_disable(st
 {
 	struct ingenic_adc *adc = iio_priv(iio_dev);
 
+	disable_irq(adc->irq);
 	ingenic_adc_enable(adc, 2, false);
 
 	ingenic_adc_set_config(adc, JZ_ADC_REG_CFG_CMD_SEL, 0);
@@ -842,13 +845,7 @@ static int ingenic_adc_probe(struct plat
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
-
-	ret = devm_request_irq(dev, irq, ingenic_adc_irq, 0,
-			       dev_name(dev), iio_dev);
-	if (ret < 0) {
-		dev_err(dev, "Failed to request irq: %d\n", ret);
-		return ret;
-	}
+	adc->irq = irq;
 
 	adc->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(adc->base))
@@ -896,6 +893,13 @@ static int ingenic_adc_probe(struct plat
 	iio_dev->num_channels = soc_data->num_channels;
 	iio_dev->info = &ingenic_adc_info;
 
+	ret = devm_request_irq(dev, adc->irq, ingenic_adc_irq, IRQF_NO_AUTOEN,
+			       dev_name(dev), iio_dev);
+	if (ret < 0) {
+		dev_err(dev, "Failed to request irq: %d\n", ret);
+		return ret;
+	}
+
 	ret = devm_iio_device_register(dev, iio_dev);
 	if (ret)
 		dev_err(dev, "Unable to register IIO device\n");
-- 
2.47.3
