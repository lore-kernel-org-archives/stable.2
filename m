Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713802;
	b=KYW4EiVXq5HKsDHDH1wBldvm4GyyjiU6eMAe17+VG23WHSteS2sKGbkMzeoHGPj14kik
	 Yks/JqmcshGNNU6gLQdy2L+X1AoXrz2rL3C9/GW02HwkpbH+eGpc0aO/i2fUlPHxf1ywt
	 imreOZMD5JYiy3ZcIXJLO92duj6XXRok5NqsGxOgCYmkkV8K4hOPbYXf5oafT8BiE/IwQ
	 DgzsGDzljJIcmOC0YEcJOUnqjI4/m3E3RalAeBSzAaE7G+GJAPorUiOJSG6tzWvBSJm6X
	 VGz/UAffQtxwWiGoFcBPz6OwbHoKzgXj0/pdRXvYl0pyQyHyV5ddwzjV225o7ga/icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GwKWCxY0Ic3Dw62aIwlnYQJC9yzvq5q52kGL4K1MM0c=;
	b=lN0nEqfKXFDZBpe+MUH4XLG8Ozoolz0CqXCzKqa02lFd6kmxZ91ewEJ64LYKHF+CssQ9
	 lde8mHahPdREUviEsO09vdU6JrTVjM/Nph7EkUYsx6KhXAfXPKXPl0drLA0S3igRpC/qW
	 9HOD5Og3JXhAx5eWF6RFUjRqeKKvQoU9BVJFWcOkrBHc8dVzZx1Vac0Y0TOCQfIQ+mHhY
	 FnaGiRBJ/elHsJiEVOdK1vNLgWJsqQj6zK5J5d82DxIStnWc2IRMdruSAOKJmR34AzVEC
	 6nMPJhjOkDWmigdbK/ovjhtOrUhNJkC83/xbAUBBMdZAvPSNRKsqvygbLQiooWwUsVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzVMmpvu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E86606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzVMmpvu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 478C51F000D9;
	Sat, 19 Dec 2026 20:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713801;
	bh=GwKWCxY0Ic3Dw62aIwlnYQJC9yzvq5q52kGL4K1MM0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KzVMmpvuKGIRfEVNvN+rvPSW0ibFr038II62XZy8hy6WAgBsoeXPpXl+i/8ALivEg
	 UbXUI2SxMemgvzOMJGGBGBam9jIfOtb59QlJt4DZ5xksP91PFWpUBiJoWZq1sIdyvU
	 BVbiuhMphX2dYeotcTASXBcCyTkcBunASm5nCC4TEt8CZT1+1WTpOubGvFp/2EYQ4l
	 ybGECCMPzE6i01gCgDBgj0y9GlC6oxVUVgEQlEypeAU8veYvzI87xUIrbN92MN0m39
	 bL6qQ1DVNS67c3Rd3kIaA4AO1W7deszkj4dcwz+l85oTSwuw/Veik7PkY23vCzAI+Z
	 Sqy0y3erIpLyQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
Date: Sat, 19 Dec 2026 15:56:40 -0500
Message-ID: <20261219205621.2050749-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121937-datebook-sloping-09da@gregkh>
References: <2026121937-datebook-sloping-09da@gregkh>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 3dd6e974f19ac5b5503fb990daca848e2d9320af ]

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
[ sashal: Applied the changes directly at GPIO callback sites because the upstream wrappers are missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index aa215a872243f..b8d4a13a70887 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -231,9 +231,10 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	if (!gc->get_direction)
 		return -ENOTSUPP;
 
+	/* Don't expose the kernel-internal -ENOTSUPP from GPIO callbacks. */
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
 
 	/* GPIOF_DIR_IN or other positive, otherwise GPIOF_DIR_OUT */
 	if (ret > 0)
@@ -2324,6 +2325,8 @@ int gpiod_direction_input(struct gpio_desc *desc)
 	 */
 	if (gc->direction_input) {
 		ret = gc->direction_input(gc, gpio_chip_hwgpio(desc));
+		if (ret == -ENOTSUPP)
+			ret = -EOPNOTSUPP;
 	} else if (gc->get_direction &&
 		  (gc->get_direction(gc, gpio_chip_hwgpio(desc)) != 1)) {
 		gpiod_warn(desc,
@@ -2362,6 +2365,8 @@ static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
 
 	if (gc->direction_output) {
 		ret = gc->direction_output(gc, gpio_chip_hwgpio(desc), val);
+		if (ret == -ENOTSUPP)
+			ret = -EOPNOTSUPP;
 	} else {
 		/* Check that we are in output mode if we can */
 		if (gc->get_direction &&
@@ -2622,7 +2627,9 @@ EXPORT_SYMBOL_GPL(gpiod_toggle_active_low);
 
 static int gpio_chip_get_value(struct gpio_chip *gc, const struct gpio_desc *desc)
 {
-	return gc->get ? gc->get(gc, gpio_chip_hwgpio(desc)) : -EIO;
+	int value = gc->get ? gc->get(gc, gpio_chip_hwgpio(desc)) : -EIO;
+
+	return value == -ENOTSUPP ? -EOPNOTSUPP : value;
 }
 
 /* I/O calls are only valid after configuration completed; the relevant
@@ -2662,15 +2669,18 @@ static int gpiod_get_raw_value_commit(const struct gpio_desc *desc)
 static int gpio_chip_get_multiple(struct gpio_chip *gc,
 				  unsigned long *mask, unsigned long *bits)
 {
-	if (gc->get_multiple)
-		return gc->get_multiple(gc, mask, bits);
+	if (gc->get_multiple) {
+		int ret = gc->get_multiple(gc, mask, bits);
+
+		return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+	}
 	if (gc->get) {
 		int i, value;
 
 		for_each_set_bit(i, mask, gc->ngpio) {
 			value = gc->get(gc, i);
 			if (value < 0)
-				return value;
+				return value == -ENOTSUPP ? -EOPNOTSUPP : value;
 			__assign_bit(i, bits, value);
 		}
 		return 0;
-- 
2.53.0

