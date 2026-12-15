Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343789;
	b=ARfwBOB5WG4TieyrZY4iQWXl3M6HFZlpnq5e/436kYm0c/CnxNwQ+ArP/Jok70Nk8Zj/
	 pB9yKb4FbFlCRph/aBPrDwUY2R7OfNKT09vBW8LK/lGd3MDwHhedB0bUjulLP7R19dzSP
	 8CxpIbjnSTFVpH6NuN/kDeIIYibwyMUb46Sn+x4JWN0fKYu5AjIa7YHExgfMStlkju6Yq
	 l3rpkGsy3pJncPLqu4aSWy3/WztienGIxSZuPIE+pQJanIX8ks2ye+Hqt2HMJ8PD2xzT9
	 Fl/xYK1OCBfZBOq7edYQH9ATdVfM1QAvFZkOnt6UmbVQN571zTv8rTpKlBYcxNQuKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343789;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FH/lbczBXXMEexqStm2cjFdgAeunYR+zQGbeSoVj8zM=;
	b=fgDStT9uloSvIDVujzC8LhuJLzAMLLd5C4LuiBLc+vZGOFnTRnokBe7Hmq4Vxb456tFV
	 ycCHpfBJvekJaM7EUrZ2OzAE3oifuGRmLpBE/BVWypU+4lNuX4xb/qnuq/hip7c3jff8M
	 CUfb9y5eW11iJjbVEAbjcNLzniSKRJ7ru2oQN0JoxenvaiN6IOTf0gwPtYpAfg/DV/EF0
	 fDfEOjQydI9DRgyHbb1YdGxgzQxdGhegJMDqJ9n/G6oE1xxoBCqxJ498qzWFR+4D2GPPE
	 ZnKoq1V50eZyVwH4o8KLs1vc8GmZdgPHmhSpQZIMg81M38YEfcWKAb+iacCxS1kZQHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvUVmHTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1069A606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvUVmHTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146E71F00936;
	Tue, 15 Dec 2026 14:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797343788;
	bh=FH/lbczBXXMEexqStm2cjFdgAeunYR+zQGbeSoVj8zM=;
	h=Subject:To:Cc:From:Date;
	b=AvUVmHTPtQZGFwiKkgAdPPgV/keS3qN77ywWdNu/gV5iZQJX1uJnaW/ElZR02r6ac
	 eO2yS4kzeECNKQQPhkC5kpqBeA76aUVwBcXg3WG9r4ydzZmFo7bHfMuHzjX2YQ3cTj
	 fLPsNw9DZf0l2X12r+23qyt1frTkyBJ5DwAzJ66s=
Subject: FAILED: patch "[PATCH] gpio: tps65910: Fix firmware node reference count underflow" failed to apply to 6.18-stable tree
To: dmitry.torokhov@gmail.com,andriy.shevchenko@linux.intel.com,bartosz.golaszewski@oss.qualcomm.com,tzungbi@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:04:49 +0100
Message-ID: <2026121549-underwent-pacifist-cc24@gregkh>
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
git cherry-pick -x 00fdbd466ed9d96d7e4b3443cf616e222118bc34
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121549-underwent-pacifist-cc24@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

