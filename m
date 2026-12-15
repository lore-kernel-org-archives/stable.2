Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373863;
	b=uBma/6qt05jIIESAZuOEhNSMFvJKOo7DjGXsmV+8ehNL/APPAb6DXCIys3UXGYVMnVCy
	 JqwKFwEclLIAq63Mqv3RmDZzLS/wIIdd0ybAXpSvpVBLK7gJ2DlNJ7sGAzFtx7bxlI7yr
	 jeuVGl6yJV6rwI3AQowPf/RaA+Kyq+y9UfeWEBIIGUaAo3z1HwTqvUiPXU5aJVaEIWbUD
	 aPGsS2etE7WT3rR0nZx63I5NVgujpi400C8O2QkVRhzfjzz/AtQt+yypUwvoX6EATnnnf
	 T2ohAGGnbhN+JHP5flfrYUioIoNqnnzirVHzo4WiSOeuGwUzVAOXNR9BtotKIBZaqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Efnu97Ufmq4LEIks71JEsQDZkkHOiQqhTfHwpQXxllA=;
	b=vqMNyyixM/wc3H2sdNhrPTBfq+x4H8cKpA7nGhS/nMluJamtA3OfMVlsBCnMaL4m8Nk5
	 +kAE3zFRc2CeAT7IMhRYksfTF8p9EKJWhtUf+xRp0+lghtDKupc/pjB1m6GBhDX2MPAH/
	 LMXPitWWMnlECSq6OIlOddd6asf95kqopkzQdwyYGZsHPAlqJeaCjCUxTKQlzViOFoO21
	 n1BwgeGxKsH2kgTjON4HGN9A56jH5NFtCwCiXOBZidFM7eDVgbNhFFFKRJhxwseMnfUgM
	 F6OMh13V/7xuQgpLA4E51w4IOKLec3WgQ4u48F+z85AZ9v78f2irCOhmLmFRAfnEEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY8tsVRN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBD7606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YY8tsVRN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BEFE1F00936;
	Tue, 15 Dec 2026 22:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373863;
	bh=Efnu97Ufmq4LEIks71JEsQDZkkHOiQqhTfHwpQXxllA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YY8tsVRN4zG0cJYeEGtbclAu5ooaoFrUOAxGCs975tS4qSlo5ZGB7O1JAIgQSuN9m
	 K8qh4mAykJEjzDVPAm/wroZQsHNVXTvEVWCw6iAvxAuKUyuJ+ch1XgYFCIE8z97BTx
	 NDgejySwIvxTz6iYTStDv1eA3pir8TaU6TCggIQk2Gv0OqjlGLgDFbnbPdzZjTYJie
	 uw1e0B21pdR4UjlkY0awEms0eEWOmSffRpxAMVbNLhE3HpqT0zLMa3zXEfI4q8MPra
	 9sYS28RuqKo8PwvjZLrMfm0GbK5tfRe28BHFLqiTM1NK7fmx4YzhILj8DBhvoreDaU
	 HzyWEfwgMu6sg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] gpio: wm831x: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:31:01 -0500
Message-ID: <20261215223044.3316572-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121535-unluckily-daughter-38d2@gregkh>
References: <2026121535-unluckily-daughter-38d2@gregkh>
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
[ sashal: Adjusted patch context to match the existing devm_kzalloc() call instead of devm_kzalloc_obj(). ]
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

