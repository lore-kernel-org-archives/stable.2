Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343806;
	b=TBRU6ifM9euXgST2gLwGX9wbkJJYOtvYctqkGuS0wG7swC6FzcXy96VcxW4Q745X56dO
	 b7gqtLqraLWsmsOA9VU6MMLHvvTsCc4T7pWMCA3jmcMLEwPzBHFkF9UTw9lb9O0Yr8isB
	 lQfR7OmalKAAlaLKBOulOvGOSNU1PdFQoMKod6JqvC9VAK98kGkysvfkSv02aGHOHAP4p
	 CBVS7KMO9PzNDOelyd15NtP13Eh2edoS1wCvJynHjrZUyyPqS3wNaLWA8jbPcGKQkuVaO
	 zzw/pcdQQxlIRRLUncCgqwWUgPU5MP/26dm92mL9z2ls43yqfVWR5V0tdQ39jm2LSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343806;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V6Q9jYDxo3LC5v4paa4FTeFp0VzJeObxY1FK+jUXqCU=;
	b=dtPs0JFH8gXFYC9wgPFWDH1yhvGGYLdTzuVoHNGrav3KNRZaAWn02XJQ5SSa8OJ0ZOae
	 20TSk2jedWw/wnLJhKbP9qSGqL03fMN8ghCJzKceGZMDT2B8+fOLILn6vV3wxRO3/vyEn
	 z0PJwIMdbrd2SdWsX5TLEophPbITXMvYDz/ef5D8HU0x7rNrlk0441DEXlMi6YS7v1+mq
	 lTMw5A08PDSd176owcrHmBW3MiKIBFdN1S+FSACI5oV11sgt/dl1JYnF+wjKRvLGwfE+V
	 5frsiO84/Ejt/GIQe8pIm1LvhRbcDzAYkONQgDvVEv3PEXMGTyo3Ec87PFTlorDc+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ve5JBxH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654EB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ve5JBxH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86EF1F01565;
	Tue, 15 Dec 2026 14:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343806;
	bh=V6Q9jYDxo3LC5v4paa4FTeFp0VzJeObxY1FK+jUXqCU=;
	h=Subject:To:Cc:From:Date;
	b=Ve5JBxH4Sk3fIv/M20ETbLU+gzDp3jrUGPNwov5c41zu8KSyigZwqqjtU9kurULXB
	 xqZsitLEZHqjQ5PbUbQsb2GJcIbp8u7gimFisxjY/+y/XRTMlnwFVOlOIOVtFcyZwj
	 eBEC9zC3q/4vmGiflJHDJTGa1ZaDZx3HofVQcpfw=
Subject: FAILED: patch "[PATCH] gpio: arizona: Fix firmware node reference count underflow" failed to apply to 6.12-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,ckeepax@opensource.cirrus.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:05:05 +0100
Message-ID: <2026121505-pointless-prodigy-2245@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 8edce2e7f1d290d35a51655346ac688586626085
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121505-pointless-prodigy-2245@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8edce2e7f1d290d35a51655346ac688586626085 Mon Sep 17 00:00:00 2001
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Wed, 2 Dec 2026 22:45:46 -0800
Subject: [PATCH] gpio: arizona: Fix firmware node reference count underflow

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

diff --git a/drivers/gpio/gpio-arizona.c b/drivers/gpio/gpio-arizona.c
index 5a6182ad804b..a84360014a16 100644
--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc_obj(&pdev->dev, *arizona_gpio);
 	if (!arizona_gpio)
 		return -ENOMEM;
@@ -162,6 +160,7 @@ static int arizona_gpio_probe(struct platform_device *pdev)
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:

