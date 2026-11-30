Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037982;
	b=iGiIfdIXyacflvW68nkgFGRC1e/atKJMLFPJ8K723I0j8bsBB6mrqZcWcVcVPNw2m8vi
	 V9s8dv62KCu3jnCyJddl/YvL8707J+DrbrXnFSfQgI56HsHH/SfgunV35GWneGmBSII85
	 SfKz+CykAvpvxC2qX8fe6YS/CrEQdH6BqO6qj9rhLAOOwFAyConn+dlT1AlfjNlWUbq+e
	 bPAr5p2eCz1LDTy2vUWjqHIo2+oI2DBB8JaEHEwvjxQrmFL9p2IT4o01kc81uScKel6xM
	 RVc9O1v57rX0jretCAoaxluWn2rRhnIR58nyKRH97v6gINZtRpleeOrTiH6Lm28tpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
	b=JufiVXprITV70Sr8+rWXNZHs/xklssjD6Jgzvz8pC0IMX/YahtGGZouHm8anQ+Krnu7+
	 qkyTo1QnQlMnNz/ZnhxiTZ5k6xsyg8sGV5jJ8op+IQ5YzYB5Phz5Y4FZSyvkgZw0i6DUv
	 f/64P6mbmmqi9SIvSJEoweIuqElPsBxaroFkgLcABPTl27Vzu6G2KT38zl5bBWJhI6dTr
	 hQ2sc9iMYmBhHHeskGPr+AagwIrtwlNFbe58QcAE+FPQCqJMK25PO9t9f2wNFXSB7cMj2
	 t9QICKWVL36hqXmozgXNWVglVALIGyt8mo99Pa9bfnMQw7dKjUfg4fct3tXYHIUop0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FF2606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FF2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFN9WnsR
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so6834356a91.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037981; x=1796642781; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=vFN9WnsRQ4e2pJbQZxlKXm9FDZU1SwWwfdkLKI4AeFx+cixh2tZWexCM6/+6m+LvH9
         /N3OXp033WRahD5Pg0azxPeDU/ZdNgenXyKZJgV49avYPjxksXMDS2u8xYU+xvFyG0CQ
         VyxurC/VbQU56n/0dgeaCCckNUwDpCyjnz5hPyGraB0dY/So7OLsoyaQEfl3ZDS3axHB
         FFJ3HKo9mYelBbZZXgy8JXxfSu3cnOXZl6WvaZwcAGS9TXYxO7iNQ7RVcvbaDZsn1h22
         6JwbnANrZ5nbBHB2tzM9FmA8wgvl3rIigAhkK+jf+skNutfqubPm4C/mnDtqCmyu/0UU
         4GFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037981; x=1796642781;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaHVjQnQYpLxShyEjKKSNb2/YIhD4KcVgWrnSKx6i6A=;
        b=aAvNRbxxdxpFx2uCm+EUch9pySMYqEc9GHX95Zg3wZuZgIUpdrfkE2GtAXHo9qWIqh
         6ccYKevCNjA1h0bgRDMFlTE6AN2CjbWcAPKY/fu9ZGmtyJRyc9tJlpGB51rC6Ez54dn2
         vU9JDaDR04PcMvxJeR9jf4RbTbMjClJZyhwasfRjKWaGGc4pWwfoUFUXKt6aMxeJxsC7
         FCKrH/fsCSqsgPzG16etABM3ZndXHNL0DSDioSwWlKKfAGKNzWL0dkbddSvu4lH0h9fP
         jMd4Ex5Fs+sIjSHrImf98fQk10gd90yny+No513A92c38SN+zPju1G/ngRGGoDw58LhC
         Osyw==
X-Forwarded-Encrypted: i=1; AL+hErEufO2k2jW+faaNK4tHf4xri6IxxNcTfJAQBBAReEMSoyw4F7pK6+JLWzbaggvtUY6pInDXTko=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Tq4G2GQTQq+Tq4n+qrGyxTbgTyuIpMTHucq4AnDAlrU9Ayuu3
	K0MImNXvtgqV6XNIwTyslq43USzeDiVAxsMb5LCdxhuh7KecDlq9YHKi
X-Gm-Gg: AZFdTZdzGew2aO9x6HUn9ToQRXeHgXD1duLX8P//B1S2wCFf+grnF0awBc1JfehvlQX
	1eJbfemQQffYyG+nBZJ9DIYVQH8PvsNGvSTbMGFQEOhkLj2II5Du07W/F3ugxkvVtRghjrDwwyA
	fm5sQ6LIegb/IWbiaSfCb+Gxz14tn5+p7REIfKMmATEUmdVdVN8A03LOPEci7+zIOrxLZXhC0kR
	F9UNxloLREl4p7o0XVWnIoSzbUuY9k/iGe4Mx8uys244BAeqZxuoS0Pj7F93phNoVMWwjAFJKnr
	xi4z38HbOAEP0iNmURHv9pHd4fgufZbEdugjZiVV3n2tQ0pS0GtuQj+yh7MQIZ/+J5qk/7VyUv3
	ysSOYQ9BfPsyR7r8+9hNsJOyUlXUR9oAOknmcGkytPFcfX80VfgVzQIVUuLrH8YnJp6m47hyuOA
	Z+a+tNQGATKdJSEPU12+QhwOpQ3cuY5fUKMR6f7JByuRYWxCVjBu/Hbp8gZE0feDVKcYdIQWDc9
	OrUgIL1ifz2fqI8reYG5yIuYcjTgLstJ7MIbxqyKy4/EIzlIkaeK5d0HhRaEahi49WQ/imdEZjw
	rR1Sfcdt/1lKYtEN2Qz29zv/6ILReGSpYdSsvudHXve5IkL8d4g=
X-Received: by 2002:a17:90a:d2cf:b0:3b3:ffb2:6ae3 with SMTP id 98e67ed59e1d1-3b41c902f49mr34131891a91.32.1796037980791;
        Mon, 30 Nov 2026 03:26:20 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b217a5bsm25503535a91.0.2026.11.30.03.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:26:19 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Mon, 30 Nov 2026 19:25:37 +0800
Subject: [PATCH v5 4/5] pinctrl: upboard: fix I2C pinmux-select set CPLD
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
Message-Id: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-4-2ca1440b4e5c@gmail.com>
References: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
In-Reply-To: <20261130-upboard-pinctrl-add-intc1057-intc105e-support-v5-0-2ca1440b4e5c@gmail.com>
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

