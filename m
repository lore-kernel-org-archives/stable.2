Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687503;
	b=ohOgeenotGcJ13/jiAIPPs8EYJNazUFOdPDDStaaklWHGR3z9VeI3V2Ef0LBXckAVqui
	 QiDWfMdYkO8FuIXononAhvbEaz5P+Qyq5t5uKg1AhKYWfzE+OeM/RYyZ9Wj4iKaauHEio
	 m3iV7UHtfH/6EZQi0LmJ9xJcVjgLuXbJ85GdWPaAc4JX0oEvpZIKKMFKGet3GEJYD9z9y
	 rnAeTExTl/4nI2LZPBB2eCBAEf3VlRVZc+pfapqo56UhA76SLC2OQ/LiYK3in3/EEyfE7
	 fkC1UNVvhuOS2yZMkK6UMcwvtjRRxlCvkGR9tgcA9ki1ZwiA5+MV0MPxj5So+7rCkfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687503;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wllubyNl3opcHfg4vwXtYua1c06g+AhtZmOkbMJtHRA=;
	b=Ojd/3zGhuwWHkgmRoEdp4iVdklQW+rGhUcvMU7puEh5xl/IO4AjZr+Sf6djz2tvRnlhW
	 xLDqPJJozF1756b5/tdWSuikM759z4SFNaNNbySe1v3Rzup1izXgcuhXYuNJBNt62JJ1G
	 +MaBrw5raTW50ZKR4049Bj8yJPxFNvQBh1N14XPQOzTO+WRBSY8FpIPoRhWFF24bSEibC
	 gCKMLM+0nF53L1rWSXWgP0Wr2RWvTTtIZWedsre/dN9wDMEZRIpoMPVYXmR3WvPyTGAhs
	 8E+LCWgGSNg+JF6bwkfTA6l5LHa8J5IUEmDHDZW12v8OsHcdocg8KnD8JpEwE8vgcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGvGtOTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E0A606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lGvGtOTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BBC1F000D9;
	Sat, 19 Dec 2026 13:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797687502;
	bh=wllubyNl3opcHfg4vwXtYua1c06g+AhtZmOkbMJtHRA=;
	h=Subject:To:Cc:From:Date;
	b=lGvGtOTRYJE6otpGQA7EqY5SGyot9umtDnVTR+7pbHdPdNn5511gUrx4VpBCFFLRT
	 TyxRgzf2rogMo0VA4OPkOzzE6zQoWxIYavRrKU/ZW6Cc2qoxAQpOm/v3wXSRpn44h9
	 aIYvWUqY2alsdyiUz7mHXjhN+V8DuUh31eCw4SDE=
Subject: FAILED: patch "[PATCH] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to" failed to apply to 6.6-stable tree
To: bartosz.golaszewski@oss.qualcomm.com,linusw@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:34:36 +0100
Message-ID: <2026121936-joyfully-divorcee-5a95@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 3dd6e974f19ac5b5503fb990daca848e2d9320af
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121936-joyfully-divorcee-5a95@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 3dd6e974f19ac5b5503fb990daca848e2d9320af Mon Sep 17 00:00:00 2001
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:14:09 +0100
Subject: [PATCH] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to
 user-space

Several GPIO drivers return the kernel-internal -ENOTSUPP from their
direction and value callbacks. GPIO core passes it through unchanged and
it ends up being returned to user-space via the character device or
sysfs.

Convert -ENOTSUPP to -EOPNOTSUPP in the gpiochip_*() callback wrappers.

Cc: stable@vger.kernel.org
Fixes: af0a33e26c1f ("GPIO: Add driver for 74xx-ICs with MMIO access")
Fixes: 1736f75d35e4 ("gpio: aspeed: Add banks Y, Z, AA, AB and AC")
Fixes: 380639c7cc78 ("gpio: add generic single-register fixed-direction GPIO driver")
Fixes: 856ed97af5cf ("drivers: gpio: Add support for GPIOs over Moxtet bus")
Fixes: 57e30e00bd5b ("gpio: tps65219: add GPIO support for TPS65219 PMIC")
Fixes: 6219132cad6c ("gpio: pcie-idio-24: Use -ENOTSUPP consistently")
Fixes: 8d1e84ab0176 ("gpio: regmap: Use -ENOTSUPP consistently")
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 2ac8996ff009..4c550e98910c 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -426,6 +426,15 @@ bool gpiod_is_equal(const struct gpio_desc *desc, const struct gpio_desc *other)
 }
 EXPORT_SYMBOL_GPL(gpiod_is_equal);
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+static int gpiochip_sanitize_errno(int ret)
+{
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+}
+
 static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 {
 	int ret;
@@ -437,7 +446,7 @@ static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -3020,7 +3029,7 @@ static int gpiochip_direction_input(struct gpio_chip *gc, unsigned int offset)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -3037,7 +3046,7 @@ static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -3128,7 +3137,7 @@ static int gpiochip_set(struct gpio_chip *gc, unsigned int offset, int value)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3479,6 +3488,9 @@ static int gpiochip_get(struct gpio_chip *gc, unsigned int offset)
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3541,7 +3553,7 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3912,7 +3924,7 @@ static int gpiochip_set_multiple(struct gpio_chip *gc,
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */

