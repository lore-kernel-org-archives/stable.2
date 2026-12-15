Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374281;
	b=MeWuxY92BYzq7QkdnBBXXaOpiBGBy2UjRRE/Lhfob3QzWvLILg448OPb88mLuKopKMJ4
	 pN6jq2YlZsnlV3ab9A3lLYSjZ68eNZSvdcLcDwnGykQKFCgigO7zoSlEAZi0hRsknHEsd
	 xdyL426PPebQIeQ/bN4G68cYia30SpLWZ/rjgmI16ioAfJdUdEi4043BLClsceH54o1zV
	 kqR8mNnKiJpxDVwgsC97PnzPOLe8Ysx7ajgo0Sdfn2CwGdbUxFd0Sq4mzYBPDxgs7HypV
	 1ZfXKZzTQPnet5o2pkSXJWglEio1fcLfmTM5Tx5LRP2CJnWctnvMVQUmiV/LT6fnaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F0vt1xJViJrKXPM7puwt7ie4cYd45/29wCZ2Mx6oyeU=;
	b=XJJgxfrYQoxWLUbKAazBvCLUQ0FouMFSFZBHJvv42vJVSDh50ZTXkjTyzn6V5uUxou6K
	 xYLvx2tQtleF+vAweReNPNdfwY6zwUeQl3YwXeC6zDBipRRYyt9HHu5RYewGcrbbFwCbv
	 z8S90cqpl0pItO6uaMl1RzsVM4X6ElLofSBRo/CuQioZrLLgyFtB+opniiElRqPagDlCj
	 oaODOTfFOdSEdD/12PIX3o07nE6W/0pkGetVZxjNSOk4olGw1yijylqONdmSsnocaMafa
	 Y1T8Tfy/zmGyamseeDil3HBdSkfAdBBPbBYzG9oMxwoyEo3j2JY9H6yP06TWRyycItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzR63E4x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E38B606A680
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzR63E4x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268FC1F00936;
	Tue, 15 Dec 2026 22:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374280;
	bh=F0vt1xJViJrKXPM7puwt7ie4cYd45/29wCZ2Mx6oyeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JzR63E4x7m07W6k9uWUobBXv4422lMuN65bR1K2xs2bfBR8jXh7htLLsBGmDfo0Ik
	 OJ82CRHOxta0/GTtfmigfXTVO+ytKYmv1x1ZBE3ClQa5yZcwmwXKwwsS8W2X4HAOPP
	 a7pi0MOlHC1g55m1Gm84j9ovS5zumRdFwVwNnUxtXs1AYddr4zpL7pomcNc/MwaOai
	 3+9T5fIZjV4qvUkBgGJxNfYpgMhgzUeuKZ9KR5+roxy1KZZum9530Eeo0ij/3bA+V9
	 EJiAylsnjbKm90IEbBp0cXPjCtrDgz6R2lISXSbPEVrRPXylrEAmuZRP8XY0idRDcx
	 6R/c6ASGZaWEA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] gpio: tps65910: Fix firmware node reference count underflow
Date: Tue, 15 Dec 2026 17:37:59 -0500
Message-ID: <20261215223740.3589149-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121550-blooper-each-27b6@gregkh>
References: <2026121550-blooper-each-27b6@gregkh>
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

[ Upstream commit 00fdbd466ed9d96d7e4b3443cf616e222118bc34 ]

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-tps65910.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 187d21580573f..de07954d70bbe 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -111,8 +111,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps65910_gpio), GFP_KERNEL);
 	if (!tps65910_gpio)
@@ -139,6 +137,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;
-- 
2.53.0

