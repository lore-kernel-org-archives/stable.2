Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374702;
	b=zhXmtBN158pFc97BLjFn4U4WEgvNfgUoUJ6Bz4ZXZZY17clyFHnNXWKRM7IGUHt4TzS4
	 O1tbQwb5YwA/Q4yy+C3kUUKJ0G5uJcQAxY8iSf40TmnB7ff7FDcY7pkic+NCIFvYDsHPg
	 mlt+Kv91t8P3GAJr1m09I2krYfsY8YUfLdDF3BSqCPkLOiqZwtTVw3KLw2++zygvHM90O
	 V9hSCfg2z04ZkSyG/8ToPdiNGz217E3zWepVWTPS211H9+RbFGSXimqtVEkZcQVGYdmB2
	 sCSpcNlccHFhMYciJfzGV6JEKvg9Rzh/iCp1kWNzIl5urJ8XDxLkRHQxkwUAbkGffhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YU4btS41TYmXB2thqsBZCsHIBdWOIYTAkuDc4vOjzGU=;
	b=nPrRGIl52II9lbh16PgYGvyxG2aCmuAiCRddSFUHP3wVAvSv4Flmt3ObivgRALAEsB2J
	 XLqUnd6OmKw0lrxhre8I1expt8B1SpAnvAO6X9XkHmr0AfDUzPlPNQmRBIN7FyDeWPob5
	 FvVZwpuo7U0zqfKiwPK+jfPqLGkpphZjrhWlpu3mJgZQSHH3lSL9AvTgKDKMvl+xqpDrj
	 ilv9hSB4RHiVmWnS74exKSQ+0xe2fc772V3sTbvP68EZ666Tfx3ejWxSnFiBE/Jpm1paR
	 O/ucZiFlINgWs26OPqAYFILmOqMVZH0FgPx0MbqQdXuZMcs83twv8vaG9XjIZZzyC3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlRnv3Jz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E804C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AlRnv3Jz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0371F00936;
	Tue, 15 Dec 2026 22:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374701;
	bh=YU4btS41TYmXB2thqsBZCsHIBdWOIYTAkuDc4vOjzGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlRnv3Jz6yv7EDVkZLfieMtIVcx7z5S5KXTbmxuMjtVPeGYqxSzU0QjQZB12jw2Ks
	 ppqU1SS98tdNYrvALFJGC9C/9C0VBHfPJyixFboS32xZ1xgZlFm3ZwVwh22EkHt3WV
	 H45OUyXrOhSmyUyN7J7YQXRYF3ABg8zowvIyIraR8gZhLLI2IvnL5wDa2RTTPIvmt5
	 cR3ECYY+vU+mIcCLaAbwhnYBgDIOHIW0h0esngUIguiYuXE7kJvUN+RYxsL/WgApzN
	 fQrdK3MVZOEkTBsqrmybyc0pgsh+YE4l5GGp9cwvzuoUV4+JKSSmHSFSElv27wQ26A
	 Ac3QPJ5cSw1sw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpio: tps65910: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:44:59 -0500
Message-ID: <20261215224437.3669155-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121553-crawlers-preseason-d932@gregkh>
References: <2026121553-crawlers-preseason-d932@gregkh>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 00fdbd466ed9d96d7e4b3443cf616e222118bc34 ]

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
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: adjusted context for devm_kzalloc() instead of devm_kzalloc_obj() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 321e6945f0be9..5255d625c12f4 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -111,8 +111,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps65910_gpio), GFP_KERNEL);
 	if (!tps65910_gpio)
@@ -139,6 +137,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;
-- 
2.53.0

