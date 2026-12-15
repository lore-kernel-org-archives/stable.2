Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343782;
	b=l4Ru/HU4H1gfMpGHHvkGwjh7WYUS5wEYzybbKXqwVKi+1V1LsXPAtwHfhJlQvgGYxH8c
	 ghLu3Qw9H6J57kL1C0hwglMdXSNHYsOueIKafq00JCDJ6kteipo2guSk+isH5ozqOgvyT
	 r6++HNFCmbexp4A1cEP6bDsW9uZRr9b0TQl5kbXpfpC8geUWyndRNhiQ78oiu1LvZSWDg
	 eHvz0sh4KWLRZMbbxJGPhjk4/sQzoFnNxJNIPGxrdr9uX6RtN71fQTI9qr+XnaTOAHcYh
	 ZyNt9uk2I65EwNomWFfT832P8AbBhhPypHBtMuve66dSRIzYjY/V/iORnX64NjIKW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343782;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Iza83N8kCOkEBqjQwF1tDPkpxVKuflDGhySyYx4ndmA=;
	b=YfaUQjyhFt9kToukXxqtMLsX9TnIiinVvvwbzvZW9lJy3BDH6nE+HSnSgK+zq25wAWr5
	 BxX4syXH1JR990OKIpp4oK/aRA4pAtsCFyWG3oAjjybVhZFHZzbNTC43rmeXy/LqFYwyJ
	 25QaeyPlO0miCGDDy7WEHgn7FCo5/MVfwrqsQCQ3fs+XbdrzHP+oApuwxpQv7S2DCMazN
	 +CnYC1HVKpwCVDFzplzoNjp8CPzCemfDdFKiEKswCcC0jvs0EDoN6VnSjA32/ftP7QjRt
	 TtdVpVQWUktOktzc8UgaBJJen6YMqO/Iu0d2iX4frnSkh6aM3wACWJRVeCKZy0egJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RvEg4hLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AB0606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RvEg4hLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032621F01565;
	Tue, 15 Dec 2026 14:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343782;
	bh=Iza83N8kCOkEBqjQwF1tDPkpxVKuflDGhySyYx4ndmA=;
	h=Subject:To:Cc:From:Date;
	b=RvEg4hLMQIc1LD4QYhDqTlsZcJTbuyXVxAn/nWCy075J2qLwMuwHU8tOjPnUZAssI
	 /1lPd81j7Oh21ZxF36lLki7cXF9dtM04xsBrhhp+o1L4XaFwq3K4+S678qF7SpFw6J
	 h/V3S6yXqxduJnTS8N2dnE2a3kcbGGeI2qMbmQ5I=
Subject: FAILED: patch "[PATCH] gpio: wm831x: Fix firmware node reference count underflow" failed to apply to 6.1-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,ckeepax@opensource.cirrus.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:04:40 +0100
Message-ID: <2026121540-angles-outtakes-0949@gregkh>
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
git cherry-pick -x 6c1b116560b1173598d32418526df872fc77c861
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121540-angles-outtakes-0949@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

