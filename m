Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280420;
	b=JoXkHhu3Ju5qrQFZW1WOrGVpjXPY+WrLytJS1FNHIXGKtGgUaYFkZJFA5bPLyD7rer8s
	 LBtTNODjU6w4361UKQYTshlniGHv7yag2zKf6dioIGKqkDENUQhNAk14Fr6HJakLD+8WL
	 cs+iBRdmn9038wkud8HKeLtTlz2wC9jjVSm7JpefxvVVnLcGDlgCYST7uOS/L4OCTX1lZ
	 T+XYHUAtYcF+NkYZRN5UaeS4O8BiI62CUyC8Px9AOwdNNjm3Vr8/1ZtvUjygVkzQMW1MT
	 t3GIhYVwNAxcNopvTNyeMn+Px1RvaI2t1AXXe5umL8ZsFqojRPY1DVPcVngrz4fSHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
	b=bmIivqo0KlrG9adbydLHcPD7fLNdkj7sehYArbcWvgMGEYAc9/KCg5JotA/rgiSM8jzN
	 /TJZhp268cw/ghyw4A0bejKh7rVNHO002GiWYNnefrZTwyAtOojYbCc0njrrGNYwkjcfG
	 50sxSkMlCHSDbYE+L8xZx0q0Snl39kkzUB+n3eKv0/hP3OYXciHoD2qkLb/U6yfrqJ2MS
	 Lng+rODko2XIzOvgQDmmvmcOagU5icDhD5yHPahyEK7aazCPC/FNEiBjWTBQa1puG/1tU
	 5+WJxUzcYuQedK+rO/QEmiTARbfDwPYfozTFJUhn4u0vb5PkMxF3gsHk7kmRXzjzkVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/weiiWx";
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AD5606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AD5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/weiiWx
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce104b9bc90so1253055a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280419; x=1796885219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=D/weiiWxjMvlascatZWaZfzWaLfOwTKBiEErowmraXwgv2Dk6vKbqeRS/2hoOAe+ON
         L9ym/oHUhUZ/h/erFUrfsn47WgLPXLVgVk4ZgxWFrhfLnqvI3eVfEv1Kuwsw36+0HKXs
         d3UH9ES8AwTKlfAoFJ7TDG0oDcE2y3RIwniuiuoA1Dy2i1plw58VjEb7JFQ1Kx6mWpP7
         W0fMnRKU21hgG2A5SqrHlkcbvXiRnx+/anO5A070PNk1haSSOi+VBUZMAA4wMMK6N3Xc
         AS8OZBYssST0WJ1XnEUjxF7/GaGh0K58rBZDe0WpfDIhHVPZiZjN5Hr4Et0Rn2thD3rc
         X/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280419; x=1796885219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqRiRS7IiOfs//4EoXsgh2DNdhOSvxsjxexPH0c/Z74=;
        b=MiYONaLHHzGv9yHDIcD7jDlpRnlBCtbnvPy+/OF8HJNjWOnfNT6ZEgQHHXXn++H5Uz
         8yBbBxqFD2yQ5g0b1Dl4JmM0wvkxxB+bTOnwARMyAN1eec8j3KIe9iqJtXewpal3S4by
         fSAvNeN3qLSWxCKiB/hn9URxUlz1XVYTG9ip2WJ4MYCoAweW6hNoxqyx1VliTJlsEQGq
         VEvJSUnEgbKm9Q0158e4FHXvTb+evqj1853MMnFpOwP42W7KzPCT2ClH9+H+NJDr1tY/
         PWieuoS+hw74G2rl6tdcI80valwn29jZv1bSn18EjtAcZKFs/VvClDOYBFCD7cf4VDDh
         SVPg==
X-Forwarded-Encrypted: i=1; AL+hErFy5Q8vs0Iz9sw+gDtK+BPZrY5KMJhi8HYjZrYazfg8Xtx+R/0GY5DQ4WCgHcgtwzpSScN4JPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v+r/mSnoVxUD3VeVFSA7e6U1kjsPPJa7IWYzOgo1q5eSmeA/Z
	3S9zgPZ5og3hSkFhLAfWFHMIOxxP7G8ppUJlIMDm4fJLl/nCH48Dbq8H
X-Gm-Gg: AZFdTZecE8WTz9t5bpBcbSV18P+9oG2/qR2axpfHhpnSpetLX6pRWA4dSKQcGa2i2Gz
	1+YXKrwGX5PhdoWtk3ROzCj9aE/7whGfzOwyEmDuWSFmzm/UXAGETsE8zWLFqQLfHc8YIwIEDPu
	0prv0mlIBNWGcJmQ2eCcOazPe3zbVdB4x82iHF5+/8TfVMEI6YI46ZS/u+5dJaXimX+Y+LLqByQ
	Ru1Pxhv2D5ox846HAWRAsh2PNQfjbsS8pgrz0IC64CDFivmpOHoJDBMyHmLyaPLZy877+Qr8Enc
	99ZtL+oNw56TSw42+tJI5wt92TWwm1EAKszoIN9FS93emkTY7LY9de5yyR4bVcnMaBPrcoLRIPc
	canPd9qLQXNb9aojppH8fbhNqcfffxhte4Z326fLy1fz9SzCrOyXHd5VPvZx9aX1vckGVfG+YXI
	2iOubffYXPMjc56KRvoKhVTJTOxeyAKzbtcD3yteHciuyKZ6Tre3s4FY3UMETAiGszsEW6MfRvK
	u41blr/VM+u+2bBCqlysztz1BAR04VwAaLHNC0+WH1IiJwoDMSh18YL57jdx5XokuLoY0RnM4GE
	EKjKjqcJPL1yz+wO3nmI3L86aaT04nOE7Lr9QdLT7+TCy6AV+yhH16byIVKG9ICoY87gepSrEaF
	BrJjgkqIqXrzbzPZv
X-Received: by 2002:a17:90b:3c11:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b41c905a49mr43640783a91.33.1796280418824;
        Wed, 02 Dec 2026 22:46:58 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:57 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:50 -0800
Subject: [PATCH 5/6] gpio: wm831x: Fix firmware node reference count
 underflow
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
 Stephen Boyd <swboyd@chromium.org>
Cc: patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, 
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

wm831x_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 8bc406510a0a..730a2c05f301 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc_obj(&pdev->dev, *wm831x_gpio);
 	if (wm831x_gpio == NULL)
 		return -ENOMEM;
@@ -275,6 +273,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else

-- 
2.56.1.915.g69d5ec7298-goog

