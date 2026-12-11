Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993759;
	b=2jLkqBlhlxwZEYVKPGk5XmgMR75bBLadfRExnj9ATFxjjA/MDGwBaSMyV2cntTsuDqJG
	 dJglnXVBPa4pRba8TtCqcbwmcxO3juT2kWwsBz7Z0UDoKefc9203qd8RlrNqZMZXTDWYD
	 q8vYVqvkwmwvu9kNl7C+4bcdwhPJjw5hfF2P+uBy/8SLMyss8SEd5+YLL0V0CTEa2R59v
	 EBdTKpOavGihfbdL+XPE+wlzKwWgKIHlM4tQXpwlFBl266/Qhg8PyYowys6CEB40AMG3h
	 CI7sbbF2M9S8/GNb2z0sxOObQhnEaNjNfoX2ML8P/58AzcQLiuR8464UUOWqWFBobjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
	b=Dd+JdVeAhWA/w9VYTQykxFJCk0Kxxa3zGflpndcHVRW1DmoUlCv1sJ0bBLUQMGMDv3G2
	 HKVHTq1Ola1I2j1BtQBL1NvceEtN+CuprZjnRdOARUPZvls3GCURHyrFGTRGBTYDE8Lhg
	 H5gw8sBHnLCv+5OEXGWXzLgnq3YUQYf3O50p/NHHUUHvLVBHEgg4oBghWguWdWOvx8ZK1
	 7ePqRZFNKqgqE9ghez0m4EKdiTuRy7kfABZZNzdtGeOST8PE3tTJuHB8to2oOfNr02bSb
	 /4lLZbci8M8oEAjke0LZ00ev9Jw1gAxX13+BV3Ljuivnpxhwk7I20JWpCdARqTejmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED937606A693
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED937606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f037bc348dso6583215ad.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993752; x=1797598552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=xQwz8XvTGt3sk2pc3iZgbx6b8tih3SIivUgFLMNqH6z+vgu722n/+CrLhvEcKK5rco
         ixzmWva1u1+EFiWX8RAzQrIrilrq/w5AzwdLfShi/q7TQrsyjuWFeFpIIqi/z5fz7IZr
         DjMN2HRXKZ8ikMA5vU2Wx+rWic6oyyI7YVz3GChzBo4et/HodEbIkDF3jj9JrbJlxAbe
         /FMLf0kgGPyoxfxS+Nexl+2La1P7YZR02kzLHBewqKJoNJR6wbR7BUI85KMQE8VnadAd
         hQo2NNdJMX9IxgW4YOywi82+2MT86Nvc2nZczEF/JriW6GppdqswwQlNdPfTyUzo7O7U
         Q4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993752; x=1797598552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=Nt6Q1I3iicoEO6W5uzgnDllzRQZALX+zygYN+iqJguiIQoFx7e3ybwtNhoHOlCmWUj
         roWWaEXnIVdomrDvV9lw8Zqeo0C5yEQs+I4YrlFzjwpFhQ9cayAohbpZX18+krFh/TWD
         OfF+9S3WWGb+WAAK+l0e8iBPa4xdYkm9Pyovq0X1wGDlNbUBiIm26D46C6Kg1YkrUuxr
         GAzbzd29X+b7XnOolGZS0tVT/CyOxHdz9zQs2OQ7AqKOGvYX4YNjs2FrIoW2Oyhk6dv2
         uwKj/VyT1fYcWZW3rfL1Hn90/uTFYC0YELBZyuPLYUkMr7C+q8hVrqOFWLaViOImqpi2
         vzsg==
X-Forwarded-Encrypted: i=1; AL+hErGNWY+fjq4OjlgVht96f2x+gkQGDIIMbKOyFrCU37ul4tjcFVS2NSUCzmGbRV9Bac+FyaGYaT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKyriEstbjFWuCO06KMNHLrGMYdBxbjennflHPHbAqXxEgRLax
	ojdzUqqr/CLfmHXECcYLzE+fvyNhPqBwvfjMlPtGkT9aKjY25TP/jp1TwOyuThic
X-Gm-Gg: AZFdTZd4/k8acRyOvGgePJ1Y8QpHYQBOJ8rf8EzArXhWl8GgaNvdYrGJtm8bm39K2qX
	wYYB2UlB25ZBgpbvnD7LEGgfDDtaJTlz5YUo7iVPlyUIjCxF972xOPtAySjAjpVKLdqp/7HqC6b
	IO6e7723OEU3Mjy1k3KNBRj8Z/2DOksIyMGcGFF9exnqRIADJ8BXDpXvLUyUHuI6DGRAbaXRd4W
	lrHW1zsgNVVT1eXssK5Epo/xGRfDnPBROYbxPY+9MQVzV0d8T6ETsj2l0+tIzL0TSGhqqV1WdEI
	nnmrp59hbjw1SBcSTnjSL6do048GfsRvb+JZI/kVjwMo/Fngl6DAaFJFV2Rv25dxIN1mfMm+XWu
	hZ5jJs8xUWqiBTobDzkEb26wI/CIORm6kuBXkiRwJ1ddBn08/1TWiu/TiYS01HeYz/WOHuTOWNG
	BN5esqBZ47Gfb+WFi7LGuEcJvkp+vSZ1ONUDHDWBbJD47gCdLsN2JXKT+r57KlnV1TqU8iF9aS2
	zLVhqQJ0VRxbFWIIwswgABt+QJY67d1LnrBuCbSKWtY1Ndc7HHSyyadc39CnuqUEj6b4TyPLNYg
	ADi9AfUo+bfoFsSMO5CsKwqrNgmTivY4M32TxRQcNpjmIq3bU14=
X-Received: by 2002:a17:902:f601:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f47ba0eaf2mr26555075ad.39.1796993752267;
        Fri, 11 Dec 2026 04:55:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:51 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:30 +0800
Subject: [PATCH v6 1/3] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-1-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

The CPLD I2C pin mode setting through pinmux-select is not correct.
Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.

Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
with `modes` to prevent the value of `mode` from being 0.

Cc: stable@vger.kernel.org
Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP boards")
Reviewed-by: Thomas Richard <thomas.richard@bootlin.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index b9af6dd93c34..bb0fd404f2b2 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] = {
 
 static const struct upboard_pingroup upboard_up_pin_groups[] = {
 	UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_uart1_modes[0]),
-	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
-	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_GPIO_OUT),
+	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_FUNCTION),
+	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_FUNCTION),
 	UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_spi2_modes[0]),
 	UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2s0_modes[0]),
 	UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
@@ -710,7 +710,10 @@ static int upboard_pinctrl_set_mux(struct pinctrl_dev *pctldev, unsigned int fun
 		return -EINVAL;
 
 	for (i = 0; i < grp->grp.npins; i++) {
-		mode = upgroups[group_selector].mode ?: upgroups[group_selector].modes[i];
+		if (upgroups[group_selector].modes)
+			mode = upgroups[group_selector].modes[i];
+		else
+			mode = upgroups[group_selector].mode;
 		if (mode == UPBOARD_PIN_MODE_FUNCTION) {
 			ret = upboard_pinctrl_set_function(pctldev, grp->grp.pins[i]);
 			if (ret)

-- 
2.43.0

