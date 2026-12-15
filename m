Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343797;
	b=hD9FbDI4nmP+iCQu93Oo5r7AC3sH9SWO0MK6OzSnAKdXTnhxyl9MYOIS66EIBrdvHvWG
	 Ztwo2N4+9M5YzFwgChTqjQAVfQfejhaFJNGyxiVWF51ewJg7NOZawYADPPYWjd3X6Bw62
	 5N38jzWSM33gb6qUTX3xNIGvNkb6i6nc4b96uTRSRFEnGYDxoPH9tNJa1SzGSSlAyoOV6
	 lTsOnfdbsGhY1H1esYwPlDtSUloU08ZAtgstREZtXMUpYSL0DMnPy41835WIq0NMQ8eIX
	 sD+sUbL6+2GbBfw4qW47g+i/gjmMBBsw5b96AmvgbhGYXrJpPSay0iu3/VXUtyZXBVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343797;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m2eksQ695dVPIhuzxG636COnLEctcCwrtJ70qHNIQtE=;
	b=wXfAyUkoVk489eyW9Uxwc60OBCjEnCAMyoAholKrKoDPJyFoXOBUawUGDtfGUSRYTqdt
	 77jCBVJYvlidUCoL+gbx3vatY1wRRGmLUjdpSlN4gCShBqlHdsSXpuMoVK/LVtgc8zhUL
	 ScKfjU5KzIJrlp5JOC9BTnkeP1g/zqp/+D0WhU6vLjQ0G4GYyMyptMIyZFX3VKvOisTCJ
	 OAs1RIOWDQ1Wt7yhxkWJ3thXvrvwki8uRAqS2d/bB4Ci+ytDZdfV1BlddUhz6F0igCQTi
	 t4DgNes8QBK9I+M0opotFXpqnpRzA47rJBfCxgy5NSZEKMQbGzhqMG//IayOSYND1Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=irCfmxRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BC9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=irCfmxRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D451D1F00936;
	Tue, 15 Dec 2026 14:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343797;
	bh=m2eksQ695dVPIhuzxG636COnLEctcCwrtJ70qHNIQtE=;
	h=Subject:To:Cc:From:Date;
	b=irCfmxRiKWlHltNbmjknxsLoY4llhaH6OewDl8PFIRl5C0wrlUNpDjoB4U6SsvsAx
	 6NsaAo66FRdaI3qBfr5mXlEtfcx9zxuhK+jULE2VxPj8w17ujZAetAyZZimyHxDu4h
	 /pyt2eAaGSqJ7yggOm8VI77k1g25IV1u0jeY9RYo=
Subject: FAILED: patch "[PATCH] gpio: tps65910: Fix firmware node reference count underflow" failed to apply to 6.1-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:04:53 +0100
Message-ID: <2026121553-crawlers-preseason-d932@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 00fdbd466ed9d96d7e4b3443cf616e222118bc34
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121553-crawlers-preseason-d932@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 00fdbd466ed9d96d7e4b3443cf616e222118bc34 Mon Sep 17 00:00:00 2001
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 2 Dec 2026 22:45:48 -0800
Subject: [PATCH] gpio: tps65910: Fix firmware node reference count underflow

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

diff --git a/drivers/gpio/gpio-tps65910.c b/drivers/gpio/gpio-tps65910.c
index 884ef70a1301..ca12035f452b 100644
--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc_obj(&pdev->dev, *tps65910_gpio);
 	if (!tps65910_gpio)
 		return -ENOMEM;
@@ -141,6 +139,7 @@ static int tps65910_gpio_probe(struct platform_device *pdev)
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;

