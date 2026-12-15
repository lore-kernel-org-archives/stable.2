Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374099;
	b=40rkSKxuT54U52yfN4GHDBTxAlFj4iicBIY0GTw92LnCqIecQyoLfwFQtz4nch6CVsyO
	 t9db/rtrUEPHbohH3bakJ36qtgS6XMNirNJbIPbfCW8FZAf/dVWkrbMBwZoDthVBT8t9g
	 0DA8lo6Dh4z4sQ1CIGV5c9JWQ8yWO7+PtBfvbVd8+8gLCsCB7Ib8AWXq/2g4IoZUxmfba
	 3kOb5rgiAMSljSITF44PRkS0UKJoxozLyozD09OK2ognVGXaphbjXUeV51x3JT0hUy6ow
	 WJunID4pENa+2nyBnZ8WCfWwoua1RT+wX3wNIaCjxiy77lQaobGh2d9bKgwUeP31SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AT3iKXo9k53c2V9zrAS2WUJI6D2z9FtMUN79Sxwv6L0=;
	b=iSNNFrzLPN+MCEh7PIR6Wqa3QQzxTWGT89zNPfAzkdcJ8Wce89l0usVaG7zkrE7vXgOy
	 +VTuXF2oAgJ9QWgny8ySXvkhHkCBx8magtYgzVxiVbUaXFBuk3pmNWN/847As4uQ5ZDDJ
	 2mrPucayTKjYwRsFUazyD3Zw9gClEAEdZxIBvd6kWdUU/dEBpzOcQZBEjNWCbyehniMw/
	 oHd6s8HxeqfGTgebhY7Pv3PHccGgYqWgC88H6pXWv4mYepsxNXvMaM3ffDifSwSOAvCuS
	 4OA8y+QHzPnaEYjPOaG3gLychRJtuV8PUcpj5boK4kMiNCD+q1/ah5mN8pAVozr0w3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LLMLN24/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746BF606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLMLN24/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3661F01566;
	Tue, 15 Dec 2026 22:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374099;
	bh=AT3iKXo9k53c2V9zrAS2WUJI6D2z9FtMUN79Sxwv6L0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LLMLN24/BGCJtpO5UJAA7WewHi9N0AlTyJ3bWQJPsTL/DTzOraqAeo64WcJdIVv+z
	 kvyvdD2Im1SgDbr65cq1Qv5WmHjLL7l4Cf2BUpg/SAl+qrlYEEk9IB33a9nOkJSvuk
	 3dKlkM2hI0DvE5gXr9xRxbNzZbQ1lcZQf1dQEhdKcKG7gVMocftse1skB87Qyzug3b
	 MYSGvP/9KHZI5wrKc1DEWebjv5x6+nAIsLNMuFqXhR9kv4swrZCO/YW0ioAX/8gTjq
	 DrtuaTtFVxsj9JxF+bBQcAplVauMAUedYWzEVXTgVkIuxiubSy5vLVfii2DMlPWWVM
	 PNpFKR90+/C3g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] gpio: arizona: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:34:57 -0500
Message-ID: <20261215223428.3454178-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-trombone-unluckily-f5fc@gregkh>
References: <2026121502-trombone-unluckily-f5fc@gregkh>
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
[ sashal: Adjusted context because arizona_gpio_probe() still uses devm_kzalloc() instead of devm_kzalloc_obj(). ]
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

