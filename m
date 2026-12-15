Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343774;
	b=09pk5Wu8zFLQsJtrNliDJm+pZQxsme3jxd8yb3RWyn3b7B14k8lhh7YJ+D3tlWcXEzjH
	 84DTkZresnPjdo6YsYhx245vLtYdvnvo3qFEo9dsl/35RRTmiOV5W18yLlWfqo7qHy6s7
	 7xaHrNBw4JvWPUAcfPLVEDDI2x0Oa0FJ+cDSEY4Vtg7hNVl2Yvi/ZVGvaIA8cNqTm3i4J
	 e6Vvscte+2uWjCe6nivNH5ST4G+NFraAnh8rPT7NhOvPL6XuOTp9JIa9llUciemt2Um6r
	 m8/ae3Zzf4kVHsN6krrLny9e9buDPVvQimVVax276HZlxGzKAd34r9igiuXm1HuVBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343774;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zn2e3Rrgy+oLnCq6qJoRuLuwR81nXYY2/9uY3Js0f5Y=;
	b=XN0yQXOmYyYReQVR3ZNPblkHBuROHEC5DNKZ3UHT4NOtdPaO1sHCxUNHlX56oVxEjthI
	 FmsZpWfCbM6ncwzE4fGT5xCA8ukD1rizfQTQHGN/ScyBH/54TbwqBqvSwamruf8whlL4x
	 HUS0Py4Us9Xs8tu7qUEkE4HzFvOG/GCr68KrVRtuf0QtkMa5jCOs+H8Yx/+3/Lioc0vRv
	 1+fLBx/DHXqi9PB53hjBZiX6kPOsMoiQCOOhTarbA7mQvElHZrDZHYC4wOsn8vapiC1ot
	 lGOx6nr1bzAefpzrEI/7urgHDts77+hQ3eEgmbkiRY/loMA33JaFbHmSkBym5DUQCYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCUzZB6E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D9A1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCUzZB6E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8971F00936;
	Tue, 15 Dec 2026 14:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343773;
	bh=Zn2e3Rrgy+oLnCq6qJoRuLuwR81nXYY2/9uY3Js0f5Y=;
	h=Subject:To:Cc:From:Date;
	b=yCUzZB6EdT0THZ6xW42kSIcI81eRA/GiUI8htHqOQLimZ4+oLoJx514p3/1IJVi7i
	 2oiJhfRPKhXEdFsAtOXdkFIkPH85b0ZLrM26lSGzqQ3PEi1fls+WdTRmmvUrAorHXB
	 5geRj1uxC5m5s/Ez23dRRziB4+FP2dVH0UpWVPRM=
Subject: FAILED: patch "[PATCH] gpio: wm831x: Fix firmware node reference count underflow" failed to apply to 6.18-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,ckeepax@opensource.cirrus.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:04:36 +0100
Message-ID: <2026121536-arrival-acting-8b0e@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 6c1b116560b1173598d32418526df872fc77c861
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121536-arrival-acting-8b0e@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6c1b116560b1173598d32418526df872fc77c861 Mon Sep 17 00:00:00 2001
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 2 Dec 2026 22:45:50 -0800
Subject: [PATCH] gpio: wm831x: Fix firmware node reference count underflow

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

diff --git a/drivers/gpio/gpio-wm831x.c b/drivers/gpio/gpio-wm831x.c
index 059deb56d040..da614bf79cfc 100644
--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc_obj(&pdev->dev, *wm831x_gpio);
 	if (wm831x_gpio == NULL)
 		return -ENOMEM;
@@ -275,6 +273,7 @@ static int wm831x_gpio_probe(struct platform_device *pdev)
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else

