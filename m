Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716013;
	b=EdnE2bNIfrSQxXeWBVBzRGi92E0sZkXqHbnQz7JHQFS3LjTRSv6Y1HGInpNk+bUbLlUY
	 Pu13btoJmaVGMq80oRyKmVzb71c62i/hxOu6p1M0cGLgVb2y53t9hTgNhFu5TaiXHgeen
	 3udO50NmTwWyj5E6e4KaKoZ+0BPsHG+XgKh7HqTEHyvzr7yRMByfW+BoD8bUV9woc6sYM
	 vx02i82y6QMDwKOpph0Y8CIAGx6ynAq/TaLFHYLOCaI1gU9ywRQEstfb37Z5GZfPSh/+3
	 300A0nC3wC633rW0HDVr0k4ygRtQ+0QACZEWCE/4quMZtr0Gtmg0NRyIN6SGY0T5WnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TP/bMPrm3Dy2h5fn6e9jl5W7rsYe+hj4V3jd7XtEym8=;
	b=Lq7hUt//rI54sujD0tA/j8+qYU01c5wwdDXI1GdKjp/pRlaDqCyIQcroy0aK6cAgXjvn
	 myCPVA0ft8mZxTBN6w2U8vIwK5Nf5iQi4UG0XzQsW1In0fJdX/yeIddL45HEgJ0Bnt7fW
	 b0/48ymK8/SdQFYrbNs5d4poi15RBU18S3h4TG3442LAH15BeH5urSULejylUSGJXqnCM
	 x2YqIp1qpUG1yKqp4l487RB9kfN4gXE8I2hTzKvf+8GnFglaV8mIWYxvf80zXurgpePLY
	 sGXAhgwzd10iOx3ZdhY0XWpTXwZSMKpu8ZlvdZPx0F11QoT5CJlvxP1XRYpvZjyR4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCx+6UBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AD8606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCx+6UBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40151F000DB;
	Sat, 19 Dec 2026 21:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716013;
	bh=TP/bMPrm3Dy2h5fn6e9jl5W7rsYe+hj4V3jd7XtEym8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCx+6UBKTChPIlwi9bNYnh1vdzJTrCHIQLUGB6wKvxp2VqoHhXFRtTg+0D4GoPOTt
	 j78pvU9b9FM+kTvZFfj3h8stBkf3p7MVv4JBebvQv49QoCejtB+hWNOAAqvfhBysre
	 5yVLkSCeT4mrcSSoXE6gffXhpXtGfWWfj6+kMaMWrv4lywqqGCeG/1dY1qMteYEDzn
	 41IdKE2bO6qy7b5CU3TXOeKZc2PKtVka87YEniZULBgAA3KfzL8d0Apsa1M+l5j813
	 cZx3G0HM6+p99/kZJZqQMcJJG2aqMZT3X9h1z6Q2ddMZbJhPVAlx67YV0KkRsu9th8
	 UId30YLapxARA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Sat, 19 Dec 2026 16:33:31 -0500
Message-ID: <20261219213324.2798189-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219213324.2798189-1-sashal@kernel.org>
References: <2026121943-gumming-crease-ea57@gregkh>
 <20261219213324.2798189-1-sashal@kernel.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit d6353831588bdc225e0657a2c7b39e540c36dfa1 ]

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index 5c49ff04281bd..b5f7caba32c57 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -930,7 +930,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -985,13 +984,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	npcm7xx_fan_init(data);
 
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret) {
-- 
2.53.0

