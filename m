Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280416;
	b=xqhLm4XVKWo7DUtVfbHZjQjPzRs7RI353GctQ4mv6aq8CrnYH/mwPFUGesFv9pObk7q7
	 nlwot2BzRdQzr6saB7wly2e1xzYAFf9LgdvGbqPc08iT0cEUrE64Q50qVfsDJXDTkfOSS
	 IaWoMpX/dDOYIJr0aJnNwCj75AgTYpcmy+BaU+maugeTDTxKMzFLFle+UH3P0JSp9vUSB
	 ykCz3VDhwiaz2OYhQVq5mIt+Kn/fBLn3XYIEtxBJ0MKfo8mTcsVjeVUJzesYDVlOyRPdz
	 JhufzrtrIRBMbcXLNj2MhY1JviPsUIY6F3zEV9H8FbPzAvJHKSgNy/vnys/HTsgoILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
	b=ltjGriu1yIKbQ7NlMMCjCfJwp9B0LkTm+ylzhOhs1hemRsTjmEwmrmP9Ein8mVrKBald
	 Ag8OoSl5/M4JCCc9/y+321wS8naJJKh0XfONnVuZScj8H3c9K56QVfgXKfEMJstx1QOiW
	 uzhrgPsC1Z2Sg0miuBWV4RXMNncLqpmPDoZoZ5NFRHEjJEld4R3/a7DYqaB3qSupBIRiR
	 MNnfTicx/PizfmAU+MxRMn0XhchRPMT3Ra2DzKBxqTrcwNF5g/KlKJVbHiDyHZPJh3x6Q
	 wRfcurHbFvm/0Ta1s9wcomROr4aMF18qcjApCB/cpA0NlwbGaj/FseAg3k/Ha1PrO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAbXGd8s;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44170606A335
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44170606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAbXGd8s
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde1479f76fso7460617a12.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796280415; x=1796885215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=jAbXGd8s0wglYN8KDa+ngonG1FxPLcwszQdhR2hR3t8mCliQGSaEFZAtfMtSAAq7U9
         +Nl/bfJrzFKN6vqDf9Hgq8z0AKADfWXaoke8cVZMHC0AzmY0MpJi67520U9+UUJAcExU
         6K6bF9wh+Zq5AJ/PJ7G0VC4ps0FxwKCTPU7boWJoMOwVgdE50FSFKaGshwmli5nOsoR0
         H0AyJqR4yj8rzT5uA92lfT0YARfMLjWxgz842ezbgftlrLwpiAwoW6AU73jh5E1ghrm9
         Bv5TyKFZTkTnW/cJG8g3kOeKg8keQNfeKVo21wad7WBLzdHKp+RfXE68uJC/2MMvHHJo
         SaLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280415; x=1796885215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaIRgBKfBdlJPCUFIGV9mJBqi1YTsBZ2D1/kOyi4diw=;
        b=yHthhJTw6qPbChfvsiI3RFhawSg2zzebix8jpsiEHTatsvNGT6r2qPMLRk6Z3QvUrH
         wGy0h5Tn1GXrizSaxyFhvrfmJbcPXOYZDIA/zdQVpgkJOwvJ/nr1/t+avehubXkiScmn
         Y1q2kBzleM3nz+B0SI3lcqhlTWDmQi1g6S0EkhfkRs1K4b2ql+dJN2Z6coPRUggHXkjJ
         LvlLJk/zct2CNIRMv8+cNXkCG+/bvCEETZuL1la8ra8nn07GSy2SVca2gGc81Xx/fjKr
         1o1bY07g1HgGbwrgjFd4ccu2KAaNSGFjpvoFqLgBeR/cN1dgHoK56ImNOwOSUaVp0Zz+
         IOwg==
X-Forwarded-Encrypted: i=1; AL+hErHe+OoD3P3Xj0U/74KS90phkU5++Y/fQutkFWWic9DSUQTXRgAStLcwuhgyn1dghDXiVThG8lQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ux+QZy4jzg6rE5BjhAPdRPInz3oHv3JSLQ7702mVW+9z/sa3+
	bXpRmhKEcCKVgHy5EPmb96xPLcFr5a0dSoLAA4rwKwtt53e0PSsnhgMU
X-Gm-Gg: AZFdTZf5Zi5m24O502l9b6klUaMoRvcKvNIjdRw0d1GWKGgiXSEucBqXUPWXC8nhwQs
	vS+cwz1ly6rXnzzjJwuZP/Bv6x1RssOEOHlpV47dCZ3WZVMw3Gj2hV8l4+nxnih1UAHurL0BEZv
	gA6mtCbeWVsm9FY48B5sYWZofOby7lea/1hR/XE23l9MCjSABbGphudNuWsqNECh4gV4UCnpEN2
	RowBxl+D/wjKL7+2C3246APlDjfINWjZpz3Z8KkIqoUGrkLYbROCMMc1duEVPVC9TLSFBgJhi0M
	mqOBsIvauFwfhKJtveZrPQ7AGvk62jCsZwPZusXqKu8MJQmew/oV+LbIj1CMgUkYfi7qwoZN9/q
	NH2F7rTNzKo42wqrI7ylBWGsOZzdqxYf8nIu8iBCwcIPCfOky9/JLoepqY080w54Ueuy3mxSFMP
	bV9mr7GYfmmeZhS1FCV8Ey9O4c+C7TO2Wjq9ISq2H/wfAJSChQpF0F2IQAYr19N3xKR2tsH4oPF
	wecoCpQMV5sdiXl/MLiL3s/w/WdLbWUBdZBNYiPo9/9SmqcJNWf2PNaoS5Hvpcv9XmxbkHbHaCL
	lPtGk7yD4cZOQw/QgDTavyyt/OPW/NHcg4TbaM4PRhu2pnf/sZ1CTucqodltKDLMfaA6XO9/gW4
	uJlKug2f9lSrWQGie
X-Received: by 2002:a17:90b:2d8a:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b41c95b7femr44654995a91.53.1796280415474;
        Wed, 02 Dec 2026 22:46:55 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:5b9e:6509:7a57:220])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c799ced0sm2761147a91.15.2026.12.02.22.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:46:54 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 02 Dec 2026 22:45:48 -0800
Subject: [PATCH 3/6] gpio: tps65910: Fix firmware node reference count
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
Message-Id: <20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com>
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

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 884ef70a1301..ca12035f452b 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc_obj(&pdev->dev, *tps65910_gpio);
 	if (!tps65910_gpio)
 		return -ENOMEM;
@@ -141,6 +139,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;

-- 
2.56.1.915.g69d5ec7298-goog

