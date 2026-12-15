Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374274;
	b=LH7MIWyBzzOyVTp5la0BLhVJ1WDrKh3+igMcX7KYWsKnrpKFKQxwMhwyhmwATPWyl3RB
	 WVwtaEajyJsefAt5ssdSr9OeEng2XA6qXT/qVyHUt2fw4TS0TS4IB6cILgnBnwrdTNM8f
	 fHT7XCd7+/Cc5wLiktBxXCO+aN6H6R3Og9dFz6BBOJHuzUei6qj0g0P9HvGgmPEfgxIYU
	 5ZM2sOZNZ6HTdaTcM8uh3bSqPO7qziI1ZXzaH487j3wjHXOlJ5ydRiU2ZJj2WOPCmR6N1
	 EVwnflvDYpcBYso9yZpzgpSW1NS0ynrGG9kNSNTp+YYXbX7gFJ3Xe1YPMGo55uS2X4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lHnsmzH7/lLg82FpigoWD/tS2PSmMQsD9jH3HvkDSew=;
	b=CY+xqnhdsVrlF9No6ZylC9zWPXHRxyl00PGDvDG8lUpLM6iwJYtklCpN7rKNINlqeWp6
	 HmEiaNvaBUWRFEFhaX6myXon0H6DRUFA2Be6GGqc5z20kQJoLQZ+U0y9iiPkh1nVo/Y5K
	 eUNlWCJbSEz7VZaS0GHnvQLsHLPYwI+s+zz/+6zidPoBhd2HjckS1Djdhe2CDdgiuGv/Z
	 UUlmXvn40Pw+Gym167gzHMVDg4GxurvaYlkS+VWWivsZeFgifNSyT8DdSSC4tiGdF3vit
	 YbPLSbY1nR55tFku7xvdKwuVM6W01i7IzKb0tboIxp+IvSxiPUCUaQryqGiSzavGnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXe4VNfw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4C5606A339
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXe4VNfw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851D91F0156A;
	Tue, 15 Dec 2026 22:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374274;
	bh=lHnsmzH7/lLg82FpigoWD/tS2PSmMQsD9jH3HvkDSew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DXe4VNfwJCHnQipzOQrt/t8S49lCajhBC4TgT10hn+W7d7BkZFCYKBSQ32Vn8vKuM
	 kMuoPHtNcGUQOUSYXypfUzDy6NGBLEa1s2vgie/djE1qR782MnRXXhQoA/QbKO438a
	 Jtt2HVbH+Fcgd/maGmZiy/+avCA/QNm4oYuXAn50nZhtAqZrqWUD3wN6+lj3ZqXQPN
	 Y2yV0GeOgAilaRXkp+kxRW9+rjj0pLT8cO88mQyUl9QLGahsjChba05uquoS2qTh1f
	 6dLmJ3eneWgc+5EaoF9Il0hSQqQKPi4M6/Fdr1qMof6Z1fD98jcR+XlCYWyKHcCeoZ
	 UMz9N1PZLGU/g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] gpio: wm831x: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:37:52 -0500
Message-ID: <20261215223734.3580536-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121537-bakery-sibling-146d@gregkh>
References: <2026121537-bakery-sibling-146d@gregkh>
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
[ sashal: Adjusted context for wm831x_gpio_probe() using devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-wm831x.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index f7d5120ff8f13..00635d384c3ab 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -266,8 +266,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc(&pdev->dev, sizeof(*wm831x_gpio),
 				   GFP_KERNEL);
 	if (wm831x_gpio == NULL)
@@ -277,6 +275,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else
-- 
2.53.0

