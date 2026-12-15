Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374284;
	b=SJ0vx5s9l8CSsQO4UbSACe0TPB+VPkS+7/B222udabUA+vASBxoKIC+Es9LvFhGXmvfO
	 7bmVfjCKqF3bq+9oFchNWrXeXRm823YyCDL6/EvhYgUujbIjZn/qTIc4l9uzY8+BsKJ4e
	 koGTjoZ47Vt28yjjoAW54cnDL18KjferEIGNHDkM+wOJjSlCON3BMiGWcp6G97YRwg9t0
	 NvBJ9pjFxnd0PA5F5MdKIjPlol4U/XQRSLv75UxNOIz+0Fm9decWw5HBxBNcO4FKdkdnK
	 2Hp9gW7aJMcE19eRh2OiUOYt8bRL+ZFNvzwomWFDY0zu2s/q1+1k3HwhuNNhAy5392Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UgCZXFO3c0qN8H2qFBRjOZXKS2+3vkJ0eR+kCjFcWng=;
	b=xYFkCYUDX/G9DpjGvig/cruDw/m3obaEllSkvhZwSa8zQFIdYCKsa4Mp7t93SrU5uLer
	 twNbBBFoD1E/RYJ87/pNKTrHYVqg1RuX4WjiiDQdKeTwFAgO95hE5GuqFslLRj56Tcu82
	 SOAgnWT1xxHKVdELvNneg5MKGIp4ClZAB6LnbBoenffgUieo4lTwcfQu+mhBZnpLzdegr
	 Y0FgJzRkN1bM+oQ2YMtmgL+H4FDl7ZG9KpdY4v0VYS4frduavoCtAsCmVyQDujDHf6Umj
	 qHvqPp5wW/QZLIsEAUCPMzFpnwkQUCr+B/XNhZ4/qF21ggORWS6SYDZz0u98rdwbJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSUHy+jX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E00606A6AA
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSUHy+jX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6325C1F01579;
	Tue, 15 Dec 2026 22:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374284;
	bh=UgCZXFO3c0qN8H2qFBRjOZXKS2+3vkJ0eR+kCjFcWng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OSUHy+jXlupCaxBwSzUMYeqXaZLAtqYdnBOxcEjaqG84E7udcTBro//rfqoinx7/u
	 Y89C4YAA8MVRxX4MmJ+o7yX8U+7ORrT1O8unFKX2nMtCr3QXt6FLUtvX8HFHosrDjF
	 tQMH2+VIFyeDHIV82gPMDJgcxlI31cUn92uZjUNrxWD5kCwrc/euLfCFMryAkJP/99
	 gG0FPlyudhumogTMSfVdRrXFLbLdjXrYqk1yQCYvIC9W9tVApcXQt4BQ/H7SJkhgrB
	 2lR4DwY/F1BR1ERX2BmtEwA3DxzAFxlShbXheS0pZyCNpDOigIHlQss4ut5tmmmyGS
	 QBnliTKNiCibw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] gpio: arizona: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:38:02 -0500
Message-ID: <20261215223742.3603264-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121503-yiddish-cattishly-418b@gregkh>
References: <2026121503-yiddish-cattishly-418b@gregkh>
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

[ Upstream commit 8edce2e7f1d290d35a51655346ac688586626085 ]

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
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-arizona.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 88cf013f0d90d..a734626232a7b 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc(&pdev->dev, sizeof(*arizona_gpio),
 				    GFP_KERNEL);
 	if (!arizona_gpio)
@@ -163,6 +161,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:
-- 
2.53.0

