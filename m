Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373870;
	b=j0wHGKw+oMzoKwbsB2a6KTb4bhLpDvLFEVdqAm+nyADy5K51LasW2SDURjcUTB6eKs41
	 xFBE46b9RFBrBayxZPsVJNduhk5go6i2O7HzTopPr5409wEABzH6Xnyxa1L3x0liu827z
	 ZQcuNMvCkvUiRC+8kQQguYQ84fOaiFLD/yh1V38QgiQnR0LhYlEnZ1aBsfPpmdRfQmlgB
	 KO1NsCFw8f7NgyRTg2tCWVd8Flbhr47msx++zH/9z98oG8HdgnyHg4q9Q+PoH+twHP/fS
	 m9Vxra2fScYSmlw1FaCshHLCkt4jr6N4/hMpyI+w3NatygJUpN534Gz8EA0vTbZDoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u52jLaJ3bXDo6OdBpQwedP063HD/FRy7UGlIZsNWiD0=;
	b=O+V8/Pyiy5jAKIK6hwzKwzJ8mLrC3pvATTmNlbBpYyaYWSDm9feULk9gFS3yuEj3B41F
	 x4zYXxrvHs+ApfQk9505DjmZr/+dv9UCTZocMstOF9GoGs1mRd3ZYnlxKmJ6o2NhySxWs
	 9TnyjgHL6jvnifQsEvL8VLD9QF6o8tCRTF5rocj405I2dIGwdRa8jF1tN6Tpxa2W9F9cD
	 zyQxRUtkStjKF+vB3YGRWxYSm1EY70AatTHvNEMXyphVoX37vVGBza5tDNQ0e/tAmgZEv
	 olYyFqp3H1f8MTPq2xT/dFThugaChJRdwEoThbSwDXHOxe4WEvQBovzwgwTZojMDHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJxvOI2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDAA606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJxvOI2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CCAD1F00936;
	Tue, 15 Dec 2026 22:31:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373870;
	bh=u52jLaJ3bXDo6OdBpQwedP063HD/FRy7UGlIZsNWiD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NJxvOI2ioMyb9J/4JMYxnRMWJZQgAVU8XiPn7cHYXlq/081Rm3z9RJdXPqFZghw9K
	 4iKiLSiLUR0kWilfpVDbN/1/Vxirn7PuNDhxPTgtsDj80uxHhZYkHU0NAih+20RzS4
	 eIOIOkZ6GSTHaVc+tJ+Vx3m9dmT9Fjlf57/ObuyWXXPcGjhPbZfoLOPybxS0989jVM
	 9zvGnEak47fNh5EZHsUv7hFd/VC5/KsR8/D7YnHei7MbJQbf9wbZkV4oBIn5mnMDFg
	 G6ysntWX5PzRyae9L++5lCIK84hmkFiyWwL6v/talIyvnRoJf4RAs/hjtIYjoOK+Yr
	 7Bxc7PyNRTYhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] gpio: tps65910: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:31:08 -0500
Message-ID: <20261215223046.3327318-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121548-rare-june-8947@gregkh>
References: <2026121548-rare-june-8947@gregkh>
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
[ sashal: Adjusted context to retain devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 25e9f41efe78f..a6abded1f411d 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps65910_gpio), GFP_KERNEL);
 	if (!tps65910_gpio)
@@ -142,6 +140,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;
-- 
2.53.0

