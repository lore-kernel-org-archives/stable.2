Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711027;
	b=a7a6ZSRufxW4ECbNBz223U/J4rRtavdMlY1UPw6hmyPVe+C7XFMWCTSIpBfnFdgEK/6c
	 cPTrxqwvi9VszUOoHwnzFcYZeybfYPcBRAaeBr2HkY8ZzEAPX1BbjDuIYs1SspFfXx4+I
	 A6HME6sMJZlrf8YnVW4FPOCyILUIL6xNIAZKl8GxI6cID4tTtLeiTFMnzBulUOJ0RG2IH
	 mqaXTjAJjr9tiIY40Gd20nzjbf4m9TEBYLyKOc88Ea6MhG0ZCmYNoR0whQdZe2iQqM6oB
	 bgOXOV3Uzm+kUoIUYLjqmjKpLptzpKNS0CV5YS9nYfkoaZCGyOq8/T9cUuDpjfLMABA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NcNAxleAjBjWE80PBtmLckavfcB7gwMu0BTjrA8bigo=;
	b=kJ+zRJz1+NkXI9qjtuBaXxInlOc8ZralIwfU3udQil/J7FjRDF1p7iOCrlyPrSV4BQB8
	 7oPrtd1xWSYKp8PJANH/vEprm95jfF00EB5PkAp4eXo2SrA5pNBS/aZx1IbqlrsIObWCl
	 oUVY9BZmIULYUOJEjYqEVv5pv5BVZISlha2AaereKQtRUqrxy64kmQo9hgnzq1h6B9QG/
	 Z60BhzeQG5dDuRfXsj8HuwZmhgr68RXIzI1sLCvCdb1oHbrEESi2CeLS8mrVI99swsp8d
	 KyxkFMl09f8Z3Yred2Nelp71eHvdFFV7XUqSgyFx/u4qLXKxFZi94ki2GmkmnBZ8Ksg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtaWryFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73045606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 20:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtaWryFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C8A1F000D9;
	Sat, 19 Dec 2026 20:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797711027;
	bh=NcNAxleAjBjWE80PBtmLckavfcB7gwMu0BTjrA8bigo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YtaWryFwjcT//xAKYVg3bjKyRZiLfMbpRSpg0zYxbkk5RxY1wtCXHWphCF53ZFHv5
	 cNOGeu6d8v6SjZx4aIBJHXooyuKBc0CHXsDX9siZLHbiOAmX9QY/chXqs+l/wqPIQC
	 snaoVNl1NDVG/lQPuOtq6mNryPdDODPiXeM7oKDeUXTlcG5lfDw5SiNH7Ri1MU6vN4
	 ekInyOvwsVEicveC2+cUGKbClVtK4XwsZ2gAwMfo7rwFroj3dptI/R8QiTKiwwfVD6
	 qDy6GA0Teggcjs8ILknlr2c0HeH0T7D7vJUX2ElsCky3pvPp1L5Kjvb94vi2DUjpAx
	 +RrPcU/PkH0uQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
Date: Sat, 19 Dec 2026 15:10:25 -0500
Message-ID: <20261219201005.1753594-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121936-joyfully-divorcee-5a95@gregkh>
References: <2026121936-joyfully-divorcee-5a95@gregkh>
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
[ sashal: Applied changes directly at GPIO callback sites because the upstream wrappers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8bd75dea223d8..285d1b75ca47b 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -293,9 +293,10 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	if (!gc->get_direction)
 		return -ENOTSUPP;
 
+	/* Translate the kernel-internal -ENOTSUPP returned by some drivers. */
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
 
 	/* GPIOF_DIR_IN or other positive, otherwise GPIOF_DIR_OUT */
 	if (ret > 0)
@@ -2543,6 +2544,8 @@ int gpiod_direction_input(struct gpio_desc *desc)
 	 */
 	if (gc->direction_input) {
 		ret = gc->direction_input(gc, gpio_chip_hwgpio(desc));
+		if (ret == -ENOTSUPP)
+			ret = -EOPNOTSUPP;
 	} else if (gc->get_direction &&
 		  (gc->get_direction(gc, gpio_chip_hwgpio(desc)) != 1)) {
 		gpiod_warn(desc,
@@ -2581,6 +2584,8 @@ static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
 
 	if (gc->direction_output) {
 		ret = gc->direction_output(gc, gpio_chip_hwgpio(desc), val);
+		if (ret == -ENOTSUPP)
+			ret = -EOPNOTSUPP;
 	} else {
 		/* Check that we are in output mode if we can */
 		if (gc->get_direction &&
@@ -2841,7 +2846,9 @@ EXPORT_SYMBOL_GPL(gpiod_toggle_active_low);
 
 static int gpio_chip_get_value(struct gpio_chip *gc, const struct gpio_desc *desc)
 {
-	return gc->get ? gc->get(gc, gpio_chip_hwgpio(desc)) : -EIO;
+	int ret = gc->get ? gc->get(gc, gpio_chip_hwgpio(desc)) : -EIO;
+
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
 }
 
 /* I/O calls are only valid after configuration completed; the relevant
@@ -2883,15 +2890,18 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 {
 	lockdep_assert_held(&gc->gpiodev->srcu);
 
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

