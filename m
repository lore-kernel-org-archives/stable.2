Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374870;
	b=KiETFvo2Cs4Ij7WUvntTufnycgFK0CKFucjtGO7NI3AABYWQczXEFgF6U90dBkbc13k2
	 +aBWnqzQAMMPtGbJfvVFWobXLseC1Elet7KYHy2qbkU51aeOwFV/S0dXjk6ZXAbb8vkaB
	 ujzLYttiStBwcnrNpIV38WK5uo8mkzAXL3VsE98Rpx6PdPArrnXNwo4pIxKoXjfJyaEr4
	 Ut9NMGf3elm4QUFVeC72g7kSgvNxQOeYE3xK4Dm8MjKshLq3F0H5pm17g+0dYN6yCRIhq
	 OYPRsYKN7OjK6GgmxPNAs73t87laD+Tcfw8s2NgQb2FVLhMBoEPilAMCtJ5yY0K7/ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qzGckUCmR8I29yVo1x7LTPEOO7zNPhvVzWT1LMxYo5s=;
	b=e6R8ww84Xpsfb0tPrs5Ex7vrJfu3Xr+BfAOcfKlDzpUMAalCmyk6rA3KiF0yTPGHk9Ry
	 oGMKyCwVmLIQoMwAM3iSboVufZmmUHBTXdcd/2nUDE2+Iwes1vTFZviC5PB/NmWwImQQW
	 uIWP2kt700VTpefgEV+5I/mf4hD2BVQHYGHkCahheVEetceADrqRvhVZIBzfCkTiKV3W1
	 jzLebdVQJYKBLlNEB8dv/LHJ/APaPhExQqxEyYXC9JDu7jgFbdAOg14C94flozHi8ynU/
	 8O1qUiwk9Mc3RRklw3Ie5/3KJcqVJML8Ar7tQ3iJ1WfzNpxfvkuD7un9BWLkG14mJVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcNb7kXS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C192606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcNb7kXS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A03F1F01565;
	Tue, 15 Dec 2026 22:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374870;
	bh=qzGckUCmR8I29yVo1x7LTPEOO7zNPhvVzWT1LMxYo5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dcNb7kXSwbExwgQD7WkYLNIDJO/oLUlaX7WHWRaFQky2oRE1TXr/TJ85Kqt1eLBmN
	 DbJPCgjfL+mxlwVTMeBTQamkUPxeQZOJBhu20fGOCXwvoIwGsbesntFhsP5ujY/TNW
	 DkhzJCIn4luKuldrOP/AFhTRpi15cU2mdG6PBbIGWDkXio4NnugAVxqT7E7Db/ccBN
	 a2SjAovbH3WscJyp7UcLwFFnzsu6V6j1vvtc0eT1Y/bDiOj3r/+oetdokgLbV9bcUc
	 yHlrt0P1wY4kGm6L7I7BB1RGxPXqThlHwC1+D/j1tkmXg0ELjva1XxWHpTp4Y2hp7J
	 BZ2hCjI1XbVEQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpio: arizona: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:47:48 -0500
Message-ID: <20261215224721.3721794-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121507-clergyman-spray-9e82@gregkh>
References: <2026121507-clergyman-spray-9e82@gregkh>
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
[ sashal: Adjusted context to match the existing devm_kzalloc() call instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-arizona.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 2fa9c6804997e..37f3b9517fdaf 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -155,8 +155,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc(&pdev->dev, sizeof(*arizona_gpio),
 				    GFP_KERNEL);
 	if (!arizona_gpio)
@@ -165,6 +163,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:
-- 
2.53.0

