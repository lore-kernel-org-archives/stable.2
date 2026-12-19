Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708874;
	b=iOHgiEiaEu9D6yIJQlAIRvA1YcpL9IbI/ECfe3xM8wp4DbeDACTXK+a/1YTgIsCboCx4
	 wE+fJMvb6ETBiJIqSk2bDdxCZrHgdYcKHcsh8AXzROdNDjBHBv7BRQW7uRYURBfEjRXSx
	 PMJ1GlSmvwo6imlRjOHw6Wx14/nCjknpAJ3FK8DTaP1oT80xIH3UijQpOtP+u80KRddfO
	 KaLvFoN7nDfCRT2JZfyqUBxjqAJgc3QP49qyHRbQ2DVP+Hm6geBWJzwXy3QPy5pxtx3cA
	 4O7FMuiwYjcpGC+G70NEOJxn8rDyGOi5CXugHg+KWkxta9fjgk4LS4UXbyM8SVi1Tjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lPqUfyzT7vo8UK87bciLWsIBPsfzUPbCZhsy91+NDTw=;
	b=3RjJjoGHnlpghX1QYRvALKnOqFxnDXYef1SQM0L6M49HFnFnLdHnUPLUxxoJKU/5hJ8s
	 luNc4PXgWQ+7HE3X/y7GEQ3zyB8ru4sI7GE7r2P1oPs4PDqn1h33juKSahGIQycdn7B7X
	 H5v/o3khZ+da6v1RUMZxWia+al4yPqYw65niQYiQKuW9KyT0wgwQBBMl8/B2lNkzdhVGw
	 TqkL2ysKlnaft0mtRVnMGcEDhqpB995hz662VocxylJYC+1aleD4Pi/lZPDhNNB0HT9pQ
	 sWL7jZooEOJmB9mWE0Rmsm/6mExmWnxEQ+8zxbOpjx6le9pgO/d/PbqmV8dd26dtXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsJySdQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333F606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 19:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsJySdQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ACE51F000DA;
	Sat, 19 Dec 2026 19:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797708873;
	bh=lPqUfyzT7vo8UK87bciLWsIBPsfzUPbCZhsy91+NDTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IsJySdQRJx3UdfAgE5NUgxTupViPx2YLTmMMoAO/Y8ZjwwWSJ5xdXjEB4gbGudU7s
	 vHHISb5ZNLe/wkOoPfk4a+Bbhj4hkM8IXmWOEEFiErepVJwF+hYcbUT+dzAuEk37E2
	 8WGKGozCZFJ57SqwLbfQOBeP3W3P1DFbQR+HRggvSu8fS7x/fQHZQik37MIOqM1CUL
	 BlYYH+2kBGOu2Vi/Xxj4bkI2l5bXkDQrZug2CGgduY2BiklSSCwCqDfvfmUxoXOrGE
	 MaG227QZuZUR63ZdTGtluXy6LODEtb7ij2yIgS5Mq9DOCQ3ZVOc4mKEZ8s3ASxKrff
	 bO2ASnXIPHcPw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] gpiolib: don't let -ENOTSUPP from GPIO drivers leak to user-space
Date: Sat, 19 Dec 2026 14:34:32 -0500
Message-ID: <20261219193414.1573409-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121921-childlike-pushy-1289@gregkh>
References: <2026121921-childlike-pushy-1289@gregkh>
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
[ sashal: Used a single-evaluation macro at direct GPIO callback sites because the upstream wrappers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index b2ffe78c6bf72..59395d7e8f31c 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -345,6 +345,16 @@ static int gpiochip_find_base_unlocked(u16 ngpio)
 	}
 }
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+#define gpiochip_sanitize_errno(ret)			\
+({							\
+	int __ret = (ret);				\
+	__ret == -ENOTSUPP ? -EOPNOTSUPP : __ret;	\
+})
+
 /**
  * gpiod_get_direction - return the current direction of a GPIO
  * @desc:	GPIO to get the direction of
@@ -387,7 +397,7 @@ int gpiod_get_direction(struct gpio_desc *desc)
 
 	ret = guard.gc->get_direction(guard.gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	/*
 	 * GPIO_LINE_DIRECTION_IN or other positive,
@@ -2748,6 +2758,7 @@ int gpiod_direction_input(struct gpio_desc *desc)
 	if (guard.gc->direction_input) {
 		ret = guard.gc->direction_input(guard.gc,
 						gpio_chip_hwgpio(desc));
+		ret = gpiochip_sanitize_errno(ret);
 	} else if (guard.gc->get_direction &&
 		  (guard.gc->get_direction(guard.gc,
 					   gpio_chip_hwgpio(desc)) != 1)) {
@@ -2781,7 +2792,7 @@ static int gpiochip_set(struct gpio_chip *gc, unsigned int offset, int value)
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	gc->set(gc, offset, value);
@@ -2811,6 +2822,7 @@ static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
 	if (guard.gc->direction_output) {
 		ret = guard.gc->direction_output(guard.gc,
 						 gpio_chip_hwgpio(desc), val);
+		ret = gpiochip_sanitize_errno(ret);
 	} else {
 		/* Check that we are in output mode if we can */
 		if (guard.gc->get_direction &&
@@ -3088,7 +3100,10 @@ EXPORT_SYMBOL_GPL(gpiod_toggle_active_low);
 
 static int gpio_chip_get_value(struct gpio_chip *gc, const struct gpio_desc *desc)
 {
-	return gc->get ? gc->get(gc, gpio_chip_hwgpio(desc)) : -EIO;
+	if (!gc->get)
+		return -EIO;
+
+	return gpiochip_sanitize_errno(gc->get(gc, gpio_chip_hwgpio(desc)));
 }
 
 /* I/O calls are only valid after configuration completed; the relevant
@@ -3140,14 +3155,14 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 	lockdep_assert_held(&gc->gpiodev->srcu);
 
 	if (gc->get_multiple)
-		return gc->get_multiple(gc, mask, bits);
+		return gpiochip_sanitize_errno(gc->get_multiple(gc, mask, bits));
 	if (gc->get) {
 		int i, value;
 
 		for_each_set_bit(i, mask, gc->ngpio) {
 			value = gc->get(gc, i);
 			if (value < 0)
-				return value;
+				return gpiochip_sanitize_errno(value);
 			__assign_bit(i, bits, value);
 		}
 		return 0;
@@ -3433,6 +3448,7 @@ static int gpio_set_open_drain_value_commit(struct gpio_desc *desc, bool value)
 		if (!ret)
 			set_bit(FLAG_IS_OUT, &desc->flags);
 	}
+	ret = gpiochip_sanitize_errno(ret);
 	trace_gpio_direction(desc_to_gpio(desc), value, ret);
 	if (ret < 0)
 		gpiod_err(desc,
@@ -3462,6 +3478,7 @@ static int gpio_set_open_source_value_commit(struct gpio_desc *desc, bool value)
 	} else {
 		ret = guard.gc->direction_input(guard.gc, offset);
 	}
+	ret = gpiochip_sanitize_errno(ret);
 	trace_gpio_direction(desc_to_gpio(desc), !value, ret);
 	if (ret < 0)
 		gpiod_err(desc,
@@ -3510,7 +3527,7 @@ static int gpiochip_set_multiple(struct gpio_chip *gc,
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->set_multiple) {
-- 
2.53.0

