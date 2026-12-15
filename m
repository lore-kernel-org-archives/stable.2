Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374474;
	b=NF1ze0QEnFpwoF7x8j67mb9KaUnoird0ughv1mkR9XmzLkhRxTfJL7ShG6zSzYmr+77s
	 lqOxdOMuOA8gUI5/3bfRsGtnVJouu/qBy4ErBFrU7c+2JCAqKO+CxOl1lEAfE/QKPf3lN
	 JWNp/Hvu5B4+3GQnzpCvy7RpoYc5cWBEWyitf7BccTF9DR160TV4AQLvlhXKMd6orvPsx
	 4ZQywbBcxyee1+CYRbp+ytoYQm7PvYaqfGaajtjGgc1ndbP151xdEargGNECPQmR/1ieP
	 pTEJ0Xsan61OlvQqphiyc9qvORRiJqXV4W9CywBuKvZj1ww+V/iHGae/ztZNDciJ+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FpJtmcMtMMz9YAU4zDFer1fyeZf0A7XWWg6HijPFqWE=;
	b=Agtye4tIHvuF8BwcKNxHNGuwSF/Pc93HB/iJfu23vvP7XrIO5UEfABrOPOVTUTK+JOaU
	 rcwhF/zvgZfgDlCbfONq7t9KvMOb7emGle7FneSGqEPwL3+muXp+s4iYj9vfjm0lfoFNi
	 DGgOoJCRoQgBvATZgjKamybZvBWZOu1UiYxQM0ocIObysAAZ/URLxnK50s/A+onzepnHZ
	 Jm1yTXaUVkm8lnSLPvO0dwCTZxAmOBaH3yqgv3Vj6HvOmxl8jzpj49hVbrusFHWNeiuwT
	 5yDG+W1XRCfMTUuf8F4opBP3qqRaVkswUpN6r/mIijUctlBfsy+PbmjqG7pwkfGnBww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTXg3coe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D53606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTXg3coe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67F481F0156F;
	Tue, 15 Dec 2026 22:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374474;
	bh=FpJtmcMtMMz9YAU4zDFer1fyeZf0A7XWWg6HijPFqWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VTXg3coerzt8KDmZECxEEiHrHGcAtdYcViBKARssp6k2VTOqPrljmvRl/9nMqQvN9
	 ip1Slmwhy5SDryqV2GljfQCqSCUUkPM0KPRnaGYRtqHV+FS//smUp5pdT7dHkpJG/5
	 wUtKBnO5gzF8l4LE60kFKKQii1Y6zl95Y3K9jLgluzSLihccapCwD/f/BgMAEf+xTP
	 g62Vsxry8yT7owa5sIvFS2zRve7gMowe9w1nZYJNxqlDS4dWwZ74/cljFCjifNtLg+
	 spZ1CDYj3O5drdJrzxXp0GQGzE/3wzN7koTgj5vcYn1x5Jq0hLhtd0nTtwftZL/+7l
	 Sx1+MN2o20m7A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpio: wm831x: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:41:12 -0500
Message-ID: <20261215224042.3620143-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121538-pregame-greedily-43c6@gregkh>
References: <2026121538-pregame-greedily-43c6@gregkh>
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

[ Upstream commit 6c1b116560b1173598d32418526df872fc77c861 ]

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
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted the patch context to match devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 7eaf8a28638cf..250156f84d695 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -262,8 +262,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc(&pdev->dev, sizeof(*wm831x_gpio),
 				   GFP_KERNEL);
 	if (wm831x_gpio == NULL)
@@ -273,6 +271,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else
-- 
2.53.0

