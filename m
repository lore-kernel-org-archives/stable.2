Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374690;
	b=fM4LC2fenQCNpEAOLmo2Ae8Uwmu31nqFMxfFL5czR02D8xEOIOuZPTCKJ6TZBAJzR+Ol
	 z8X7B4rZLdJI7SohacClOmKzyJ80/KOUVIw0VYceodaF215zs4UQv47WCYXohIYo5M8Gx
	 A86l4Cpw7hnqn2+PNxDJIofmpWwEE7WDmSuXn1OzFiFE3WlVwY7/OxLxZeQdbP7OX4ycs
	 1pNSOgfTX2l4j0xEtc+tSXat9S6nqBhwP7DmykqHoP4cCrTHcdb2Xc9BcMYH+/nySg3vz
	 AGdROJC784mZkp2M6nOT72W7NnDY48csRl8r+s/oaN0vfcoNOSjrAv5pDuL3o3YK3Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LyD+K9d/o5c2bVMtyyOfV4lxj+vvnkVraCdWh3Y1Gls=;
	b=UbwTGGZsab2IS2+UNB7nUsbWZxeayiZ7dgoHkg4R6Kw2TWm3vajbZi+UXXL/36wbwowa
	 t6orSRafR6lmoZXek6iS8z1yyt5ipvTw2776kaur79NWoEjZy4md91/saLpszhVHQ74HN
	 yJ9ocpArW5s/vHzZgmchXtMkfC8j7OJJxgIu4GeNrArZDsqtbHv2PkYiSKd6oQsOmQcax
	 hXjPwTpV1ebcplluzT+MQhL/ZXa0KMO2R+ht/iWPqCB3ZHB1/OtLQiLvEq2JfOX863REM
	 qjxHAuTvenbanKvf18ePyDUwAi3e4CZUHyEIFVxTF+Tli+I+x14N9ytUNauT5gBA82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF4hdjZh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141CF606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HF4hdjZh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2395E1F00936;
	Tue, 15 Dec 2026 22:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374689;
	bh=LyD+K9d/o5c2bVMtyyOfV4lxj+vvnkVraCdWh3Y1Gls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HF4hdjZhgKFBXQ4kcaQlnLI45oNCBWPCInbWcHES8OCY5WWD0GU4whimmVYHG2sDg
	 tlnbIduIob15mBZ0wucIAsXHvglbwjSPWt4fGxP9k8vO0uax0DdZ2YnJ/LwlQ66ZN4
	 rO6umknmODF+lHvNGy2uzx/jxevg6CNR+ubyz8AHwTRsv1veeCoNRN+SgOXqZQt48+
	 41dOc/f+BSGn5EgB/I4ziI0S9iY7oLVl/IiBcgg+fB4+eFWzJFOPyb/zfb+26SRrkf
	 kcWsqEcicZSunR3Axs+SkEHikMdxPXQsW+Md2PanKRPiTDURBmSJ8KWPWFGnXqYfRI
	 M3ZdLtsjLwteQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpio: wm831x: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:44:48 -0500
Message-ID: <20261215224426.3662077-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121540-angles-outtakes-0949@gregkh>
References: <2026121540-angles-outtakes-0949@gregkh>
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
[ sashal: Adjusted context because wm831x_gpio_probe() uses devm_kzalloc() instead of devm_kzalloc_obj(). ]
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

