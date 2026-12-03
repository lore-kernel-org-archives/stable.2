Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280413;
	b=fprLkV4KDcLBAiryJhuadbWykZwO10P5Hk+qt4PzrTmqf7XjC48wbdpHirO3qqDyIG9Q
	 geP2DGBMgYJC+fFSc2sVPFtSHlg9eu4cX38TTxPxzcO0VhSIZCK+YTntTt3UB0Dmtusu8
	 K6S7o6tkxh4yJHnf/D52Gwr8pCba6sxORkSzzt+wR86GhxeiCZWhgfAC6fceJvrP+1oen
	 zWicXcRKLl675SVy2fuNz7fTd7UP+24AAXG+OiGXxGCFKUMoC3L0/ZvBigyNw8TxD37A0
	 kZ/AlLlEZc75foePEeag9tV8/PC2DuQozoZD06ZJ1rr1vi6kzzCn2bNGPQ/kN6LhvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
	b=P1HJ84dKyx2lGQQ61+16T3v9xLZCfuVpXWZeFE72/UZ6We0YGmDFIcpOMl9JwePzO+kl
	 yyHmIOzlsFaDHGHVQ1RB5KGDkzmbl63UNRxZfAtyuFMaHwxhH9KRpoDzAFwSx8fQCRZqj
	 Mjl562LK7HI4l3kCF8FYPKZOU+vjzvteti8306zhyk+GwLBvBzFdSP81sQzrLDYGeNsb6
	 JI1f7nYNWoKKcxiOMzhhtyXrXaFfz2smBcDvUo46FgdJlDeDs2xqBZ4Mprz8CBpaqhHXT
	 Jwmxn4hxW0v5kna9U6WodH5oUwiAk0VN1W3LSeRuw5WqTw+FqgFPNz8jA+YivB5NFkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2m9Dw6;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C118606A333
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C118606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2m9Dw6
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde84cb8803so4384306a12.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280413; x=1796885213; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=uJ2m9Dw6q1fmhwGcTIiw/O4CnPjHMebYzetMnxeF/Czgp3RKaEbXkO3O+ZJJoSgPkd
         BwfzAzEqHKrQLnchppj8ILC3wVCR5CUykw+iJtdWtTjBnUCIQovQAi0Lw4lfiK7IABjr
         E0l2fU8/t4O0cX24weqiPDDC3fDP/u0IYpLcNoUqSH/ky/gmCCPpfjgYSH2em4Oyu0AD
         q66SNXSt26wVRcpLMZM3j81quqoqCUFdnMFsxyH7wmW971ycWx28AFr3+pxFpFbDicPU
         kppBumUabHMAGFNJG939shR1vHNTPY8Z0XNC514Uq3OZFMYipckcxztm2wyuum67/Ebx
         6Kzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280413; x=1796885213;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HuTueccY3JHlyziIko0dMP4qs91lF1NRx+l4e7aSkuc=;
        b=IZph1hmRdOd6S/mAr2mRodQRqbS+TGVrMCBvS/bE71tZ09yhdIceA5mJyIQrccfjB2
         vGYjfLq3WhnJP9kTe0kKOB8az6b+D8dWkC3ZR/3/sJr6JbPPj6DmFKBsGPBfjALt3MfP
         j35WxzJs9JELtWh0eL2cLY4R9Vud7BCXp8XIEkrTu0K7u9sJaSrww6hUSNGIZ49qVSde
         lgepx/7zA2hxW/sDXMrGDkRTJKEozCQ/IcvfhPv2QI0JjJGrFAGg19LmNi720o673pXi
         t11L6kzcVx1JlE3LfOlKS5W6B1B8bogqTQbPT+TLA5Ri+GUxNxO2RznWsB0s8xYaITBx
         Qq1A==
X-Forwarded-Encrypted: i=1; AL+hErGLRqX7HPAnpSmk8vaMFOOZ5xkXCMMjsApPG2I3n5sYgY08nYdDzG+EjW7F+eHVkjbjOTz6OsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z99i76MzR3iMV0oQhf3nCThsEoGppOKOdol6g5QlCZpk5q8MxRY
	Zi2om50ugVQTBY4XnTicbkPR/oSEXIBdAggylXc0IBHdQpu6mg25+n3y
X-Gm-Gg: AZFdTZfeQc3HuxJR7f+Zcr2fUn8VZsID26fDtlI0XF9Wdoh32FLAPVmcEPDqdD/Ab4w
	Pv3LHeHivIUM4nMDnBH8Wo/mibffggromLrmQbtYKeRkC4Ylqkbuj7MOGYIVhnXe09H0VbApl6f
	9gjlr7V9Rk4aONr1nvvj9gNnif+5eDNs3CucBriOAun3PnlhMrvUpBeKfBSskbBtxI9YTm1bVkI
	PPNTY5HhM3VExUONRp4g7zaD77wzZBSIImabjSBwdfUf7GV++isMILNlyyhLwFkCyEdkYHtGvPR
	OYl6VKG71eN8ehSDYDWARSK4nIWaMpdiM5v8vZVw7WdsvbudXMUNd14lTcTTGJH0lUeK9/x1eQp
	80m84i9Q1zYRf2vUasafYl1mZTVGiL73S+ap31VO8CDPK1ZMmWaKEOEfK9ijaLYQmXESvtSRvpK
	2288aBSUr8syoCNCoDhw1FrpGwqpgfB8josVh2JRh52aZ9T6wwXa0en7hydSSVrZVz99Ixchf5h
	7q8QXSRdrplpgnDLCl3klMaaOZ5NggVkC2mIDEexX+arSX4JrEktodNkH9rXWHWw0aeokvP4Xxo
	imSkQHA79FMnABD62YVVkr07RGUmsXn9xzxb2QKIMr7VBVHBp6KFOzzGHxYAlpR2Pz5zEiCxL+S
	0M6BoVFPdq3Crlw07
X-Received: by 2002:a17:90b:5745:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b535eb5fc5mr21892493a91.37.1796280412611;
        Wed, 02 Dec 2026 22:46:52 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:51 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:46 -0800
Subject: [PATCH 1/6] gpio: arizona: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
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

arizona_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent for runtime
PM. This avoids mutating the registered platform device during probe,
preventing re-probe reference leaks and platform_device_set_fwnode()
warnings on software or secondary nodes while remaining backportable to
older stable kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/gpio/gpio-arizona.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 5a6182ad804b..a84360014a16 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc_obj(&pdev->dev, *arizona_gpio);
 	if (!arizona_gpio)
 		return -ENOMEM;
@@ -162,6 +160,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:

-- 
2.56.1.915.g69d5ec7298-goog

