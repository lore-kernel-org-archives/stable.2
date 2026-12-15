Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374487;
	b=19E/8y4kEAbFrvhaxPZPwJ9gZO56j/wGrNS4AOO/JSi3EA0fbM41B+7iwbHfj7WihAsf
	 3axZghLd4K+JfREI2tyhCVZMX1jlb68Z/f6IeLAWy5RHeVOvYmcfLWJ8iwZYH17BQ9sox
	 kcnEg/psa3vEg9CBsOZ81pWacWenUMmpPS27EqA123KuE7D5B0Yg4rLfdGz7ZM0qwjQ1Q
	 FjpdhGG4ma4hYoC4sbf7E/iWaBEVF24uZQI5MoaR9l0HKeMsNiPUX9ncpCTrSmZ5yEUM/
	 7O2bqexq2WpcMQ42wsjaCYBY5BFbqw7gZUaZJI1Ql/1FpB2HhHzVHZxHyRX5GaQ9bbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F0vt1xJViJrKXPM7puwt7ie4cYd45/29wCZ2Mx6oyeU=;
	b=BQ37/AtiY0yZ+JZ9+hGMa1v0l6QCtFYBMhWOezuWXCrclL+Ho4nQJ9DPbF5FIbKOG3Bd
	 k/pCfBvFVCl9UqOmZcyKKSTOxnxgcmKj4gcnyRADM7beG7WduL4N1e2rZ3n1CcKZcWUWn
	 9ySuhQL3YqMw8Qmv7bZQK7EGEasdhwmNTvaHbnJjuSGBM8wwVOr7TLeEAEn3wuRxuWSwu
	 NfdpWvzp7UFdlxhvjSP4gXKt1b4qYOkL1mVhuo+YxS01BBSeTnIZoxFD+fnQQSmkLoaXm
	 p0sgjx7a4TMVj3zH6szLPWFJ5tjlHmhR+OE9R/9GDLE7ieZ6gtYDzSDFaoGZCJ6CwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIxptHeb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6D2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIxptHeb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81CB61F00936;
	Tue, 15 Dec 2026 22:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374487;
	bh=F0vt1xJViJrKXPM7puwt7ie4cYd45/29wCZ2Mx6oyeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIxptHebh49tkoGGjAXbvVX9ZUTqpIcJYOG0D61PyJJfx9fUPu4Z4oUr11I2HrV3l
	 S5smwHe/0qM2PuwU/OGUaI/hXIxFD0rneQASg/lm07PRuhLawsHIyGOaLtaNOlDENr
	 ZcO0yBNQ73bo/0rJRCulpoZ7GwKY0+L8tTukuO5CkwJYnZsSGCE+J9JY0Ud8q3S0mj
	 Czw8e71qfyp17UOIWLNkyheQrz89cZp2K81VFeLflLc/seGXUtpObFEs9Ffripux9k
	 ywddO5s1Cxw1CG0aVZScnPrI5orklSOZRrO+3XYwASA/kTocP+xLGvskSqAgk1QxAL
	 8tBMj+ntseeGA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpio: tps65910: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:41:25 -0500
Message-ID: <20261215224053.3620443-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121552-grunt-sandstone-03fd@gregkh>
References: <2026121552-grunt-sandstone-03fd@gregkh>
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
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 187d21580573f..de07954d70bbe 100644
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

