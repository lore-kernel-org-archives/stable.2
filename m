Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343791;
	b=Y60LlbPIxf0J7NjMLcOHXG9SYc/YXBosjSTMQordyPsKXRPPW+uAMPztCEQJxCnLFJRW
	 112ruTt3z+5a6WEB5PhzH63qcysMWM5/2AcaLT8KLZjIqYRtaXEGpraR+Bz473j0S3acK
	 gvb/aUfWaRFwvOEVTFHkymAZl2GZac6CTcVwJHwHC6cfdky5aVkOuDFnRH1VkIakD1CEn
	 iqpTQsRnoBqgxndt1OgyVFBT1vE1CbV1zFq/Ykz3kkGfEYfwJWvZTknrJanbCcUivcScd
	 CGqapEOLz7qwjFAOjKSEMZbC6N2KZN+PUIUWox40p1K1SLDEObuua9OOBJJNQmu9zog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343791;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NkMZ3WJa4z9M6qsPjpBuiCyhFyupxpT0X+AOL8H7IoM=;
	b=NpH3VL+HiZ1ekGKrfTMX73jJTtjX1w+xfFNKPuv+GxFkLpE1aSxpvWJ22fbdFH73wxo6
	 rVZvjCNZlss/ViGFggOX+fAIwmp6s9bZJjzC+Knl3gnBuPIPu6EzjUmzlXhenJnCB+Hv8
	 Ss6bgyZvEASjABiqtkWhma9Vf1UEZadjxH5yAZdRZK9Adk9rK8nPkTmff/FVdHROiiCW1
	 IlcxC5/oywbkR5Zs9MfeEn2WjrsMU+rZ5MMSlhtpRcmHWB86fHhQ/gLhlFdEbSUufLJOw
	 pI/E/es/uupz9uzGmjWL/jlf0vCo3IS6g/E4SU0e/e8rv7W22cXJoFJMjPQfmmBoWnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ac5UdBDD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89AA606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ac5UdBDD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D5B1F00936;
	Tue, 15 Dec 2026 14:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343791;
	bh=NkMZ3WJa4z9M6qsPjpBuiCyhFyupxpT0X+AOL8H7IoM=;
	h=Subject:To:Cc:From:Date;
	b=ac5UdBDD/SEC83rrht9565eOmhmxKS1+SgYNdyOpgtMMMwVAn8i3Tl2ydoPNBlbSx
	 SVex+YeP5cQSO84lGMm0Q8VJP1rxLmIilwIvHpMW0Se0EMAN2NuIYc0J6kXqoI6wvN
	 /7CJtZ8FOFwpYBfm5cbJkGRHUJhN6V8W6LbpLpwI=
Subject: FAILED: patch "[PATCH] gpio: tps65910: Fix firmware node reference count underflow" failed to apply to 6.12-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:04:51 +0100
Message-ID: <2026121550-blooper-each-27b6@gregkh>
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
git cherry-pick -x 00fdbd466ed9d96d7e4b3443cf616e222118bc34
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121550-blooper-each-27b6@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

