Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374076;
	b=JSl5FU6hoy9dPVGS5sXoolxQVfQFwKX2ZW+NsFTI/970fOE9CHHHglvJiJ07auwPb9w/
	 d5T5P4sVGWnYnIIjpKtjdiWK09cJH3F8zVKPz5Epqzvk9BQlcdr/XW/DPBYXCmtjA5e1y
	 mpPm9kgfJwnqQamQTyFXIUNCpakeRwBJAFnhwZeBB8or0vedF/dz0cRCrV14xtKUHwHJ/
	 5b2cwqmGuEQ5mTyvOnleX0QsqmQhSgejlzZVNnyJyM8xyjDPRMz0xoa1RTGqUDkXxT3xR
	 6B8g+dbUdwSiUXUsl3+mhZWYk9Rufm+/D+2WyQ+ES2N0ox1wQIwurDrYZhjz8MLVbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wDnXvtWr8L0sFrTar04HimYmJMrQuJq3rgLNKEXdGX4=;
	b=zs6S/GKDtaWusYheBHwwXwHcpKK1zjYQe4KwFIBXl5AWOzAbQIdK+DIz1NRqKkJusddV
	 BtOiJCGOXApdpzh/PWafEkUTJr8RM0X6vACqSyNLQYg2vNcOczEhtmrKCKlUTsXc6A61A
	 8DQNPfETzu98HLIkwddXslcKYUtRkYnZuzBzh87p1H936IW33kLKmRN+/w/XkOVcuNAct
	 D/TGHQDwhOz3g+m2WnveNEMSdyASGQekKQwDBwSp780jrBR/4tXkyzQK5lkCb+JkrspyN
	 wl0kwCMc02gW0Y/xWGrx/eq69HRnxYdfj7P99iFKusG1KHfJ4MuncHS7yRNE5zBoN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSo0y1AY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53A6606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSo0y1AY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6321F01566;
	Tue, 15 Dec 2026 22:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374076;
	bh=wDnXvtWr8L0sFrTar04HimYmJMrQuJq3rgLNKEXdGX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SSo0y1AYGhqhUc14kMqWVrhLpldTXPked7AjOrJM5epgIixuPaALxrHHXqn1gyDwD
	 zmyddzr7LK6FD7CPHgIFLpPq0eBAbMz46brg3cbOervZVU5heq70PFZaJzCH4Njn+Z
	 zKc1hKSOO0XfNB5gBeVpxrLFJtviASZ6wd+UuqLNufKC5lXd/R+9Qs2R8rToL1ZElZ
	 WAusc8q5yadSvV43oxDyFR8AMZKmmRLvPaicgqEWdCF7opbgeotY5Z3oUAkAK8VhcJ
	 9xfakiqSrPSOnv1o6SCtF8i70XXOip/KbmYpmwelydyrzk5LT6cKV/z6hSaqEsHBCl
	 OTbvoGWob4/5g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] gpio: wm831x: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:34:34 -0500
Message-ID: <20261215223408.3457206-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121536-arrival-acting-8b0e@gregkh>
References: <2026121536-arrival-acting-8b0e@gregkh>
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
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 489479d6f32b3..27fb4dd152899 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc(&pdev->dev, sizeof(*wm831x_gpio),
 				   GFP_KERNEL);
 	if (wm831x_gpio == NULL)
@@ -276,6 +274,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else
-- 
2.53.0

