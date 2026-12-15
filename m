Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374484;
	b=d6+OumuQhu4b3VURjpntF67G/bq1ovVWREwmV31PYs30Nb2qB03hTaGq44RHqFD54W0J
	 zNM6iOqeOmBunnvKKjkaUVttPrClHXTgXdeeIVs81UoRPFEBYalRc4Mu1XW5DSewUvnFq
	 WKLoJqquWkvGp9rH+R1Aumoh+gG84Ha/QA9F639fqWqIZ5G/ZbpJG7dAWOFnUHTyhY74F
	 tCSBnbufiVUi3oVYWJ5zhRhDuZqm/uzwZoAQ8VhFCgnILDPf2GgwR2qHo4iNQ60F6ES6F
	 igFDUWls9EHDqCweitaSPfFbihqHBk0CB953Dldz/rwN7SxiFi+vr9Eq2jkaagitjFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AwKZBGeHkMvWDM8wA+ghRn1Mye9bvRHMegEls8M8qEc=;
	b=ec3t3MuVE6+twZe9feesoOLMh0CWEHTnSUlka6IjeMbiTIKCIrHmWzyYLSfDFzrT0KZ9
	 XQ1j4awKrGyxcR/8Nb/82mlQdFj/lgtecRf7Pj5pnF/uurQhOuJB+S8W+k3xwPWsfDqVO
	 F3howDFwBqYxQ/UOpd5xyAYdKjloEFosQUVReASQyD0x8jNXdHh+8UgPbPqp8/m5gr6Mk
	 GnpptTsEPsap7LjMbK7kA+MozuQFDiL7qchRJRLO6YbYn+vICOZSsTnGBxeItDEbEVlMe
	 JEwjTjQs2d9SmGyBG34wuwBHZd/pNZkxAkMlhblLSZMppibzp1wnm0ZJwF9ndNFJOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKcGkFGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E762D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKcGkFGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7161F01564;
	Tue, 15 Dec 2026 22:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374483;
	bh=AwKZBGeHkMvWDM8wA+ghRn1Mye9bvRHMegEls8M8qEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RKcGkFGVUFovMBI4nQwI+8VAjXdQ8XNfGKbKyh4D4e/dC8YL9G/GFX6TVXxYFCcQc
	 FFNK31TqggatWT3dyOf0W7VnJD7P2BdUKMW3OdC8de7aK7HIlg0EnZ0UKhHypt5QmK
	 hEtGJv1unGHKe3LVqmjg3/9P1ElnWqWWurrkUvQ7ud9xyrGXwhOcIEFHNZNtuEEbEM
	 4LHckTqINd6MYGkMpojYCi0lK8+qR7bwYZuYxRy6SImwvy/pRcGZ45CTYnnZVacb9n
	 YXc2CArJc0W0xKtBTVZxBhIa8xTtEKZ3XYBRl6UqO9CAFclBCZKKYUKXu4lcOWTbic
	 QLQ32BurHCpMg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] gpio: arizona: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:41:21 -0500
Message-ID: <20261215224051.3620686-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121505-pointless-prodigy-2245@gregkh>
References: <2026121505-pointless-prodigy-2245@gregkh>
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
[ sashal: Adjusted context for the existing devm_kzalloc() call instead of devm_kzalloc_obj(). ]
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

