Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374705;
	b=wyAetut4yHRNYPzDudi9gYMAXDiKyrE8G/4Oa8qY7rwfX4KSFlySkfLM86CbKeXwp/KV
	 O/+vjpFByV5MoUV6pfJdCoDSP/BIXe+8OUsABL1z6XldP17LoYFmOBeQy38X+rqbWbFc+
	 bCdAN8E82bD8cbC/OOFbIVOrdEjLZPQFIYxb8wKR0xsaZEGwZlu/848LkxlrJC2DolRo/
	 7I/K47Nt4CmJxU8e2amt1RuwkX09swBaw/lE25ZO6slSObmM+4OyUZNXmUWkGkGxnyaSf
	 daX3LX3TzMTVTQDxbntIeKnIc2dqx+bot5hmy3IS609PBDPHNmvQVaS1hqgIcA6O7XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V7fhnWWM4KInG9acOMw1VEreRA+eitPe/Lq+ybSWDNY=;
	b=rSBonpQd4lh+KejO7tp9Qne1xkPHDmeKtT2TMaOJZdPgvUbgHpAPlulMZqtK0VHRGmAd
	 naXSHK1ZoKpxFQo+VduA9l/SCHLS8Im5RXAc64Tq0ZrBUFkBmKYMD5Sq5camJ1TkdQupH
	 2ezY846P2UnZ4h1vAh6NiUW0s4sVGBXobZ5yC2FG33eHeug0n+AmLcVEfGIO7o9m8/h9c
	 GWrIBWjdJWIh0q35PmXgd7peXrU1nTccohkwMvdT+PT9PR+5QzUwZXmonYKIFFobHm3Ul
	 d6cajH9e5Prf7xdhoZyFZOovpAjgc12Veu/7mJWHQB+CgwrNj1xptMZrc4m87Vq6UIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLxLYH9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C28606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLxLYH9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09DA01F00936;
	Tue, 15 Dec 2026 22:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374704;
	bh=V7fhnWWM4KInG9acOMw1VEreRA+eitPe/Lq+ybSWDNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HLxLYH9uWcurXGK9SbYjX8eYiDct1fXJZCHNBmk0RIIDbySrHFgoQHuzXQrhqKZeD
	 /i9NIRNhIhdlaqtI194HVzVa34D7q2CSWUh8DKVCmrkStqgYL/abrAsI87TCcxcMhn
	 yT3atIQw46c0h1Zle7s7wG97s234hm4qwB1RN5kEphYgsgFMlzpV7N2l7t+9HxTIzM
	 KYtjn9sBLgvfPTMOJ7IV1OyT/N3/avf81oTFYq8PF++RgH0ot0vJKkQSSWHwt0CctM
	 d2h3/bbxy+r+fVNTUbg858SzdAfVa7cq7lC8p6AgLj+O8aBxMysXn87HPKU7VwKIq0
	 4Rryad7M8Opfw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpio: arizona: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:45:02 -0500
Message-ID: <20261215224442.3667668-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121506-dish-undress-3b57@gregkh>
References: <2026121506-dish-undress-3b57@gregkh>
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
index 531f85c19be8c..823ddcdf81f95 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -154,8 +154,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc(&pdev->dev, sizeof(*arizona_gpio),
 				    GFP_KERNEL);
 	if (!arizona_gpio)
@@ -164,6 +162,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:
-- 
2.53.0

