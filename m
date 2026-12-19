Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717593;
	b=tZ5tJfLwDNTSycac7x+yMy+I0hYgksbqpz4cuaj5xMvZxY5W0z826KRYtF/92TpMbejE
	 a3lhZr6G70/kI3vXnkeqvAnqDOaESUXSumQyS/3flht+pl6UWbnH1r8zf2VFq0Xnn5jc9
	 oDwjD28ktlOXb9+p59nslb5Lxzz/mrg/8rh81mOpSqgIAwXDmbL+//HIroazyU1iROj5Q
	 z7/FvmSYk8nyYxmkQ9rPDdkO17QKfmHek3poTUb/CN0CrcqBmtm7OnFB1ycFcHLcpweVm
	 vicaKN1VNKPD3tKqI11jKCP6ZbrZkZxHigvp/fYczWghKXBI8W+OKyShLSt3ZFfo2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/tO6wdF2RGTqHRy3yWdr82Avz69ytx4f9vYE9BGYuVE=;
	b=T+v9iXTRiAaDJHreBzgz6XduWfacsp/JvG4PjCcbLES0ZYCwQnSYpJmzhcy3pU/c63zt
	 OeM3tRJVGpyPbmYKG69Hy4IAF203eaeKjsY/76uTIybsTvja7Unjr0J5BxSPLrczvyhEe
	 9QfsSHRnrccGY2Z2HIWN1HDCPJtTPmizQC5ED36YgV4MrkrTj632LJy5Br5h/9mjvajjx
	 yhPpNAOuz9xAxsnTNWUmD8gUyKPwTCUZn5vzlhaYM/WzQzdFlCPYiw7UPI8RByTRoouVL
	 DB/wQlF+vFDZOaVVyOwHPXBweIQLRsNZe/slUb2QPF3RU+nuSYaZxhFg0jGwG65oRLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcOBqRNu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8DE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lcOBqRNu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35E41F000D9;
	Sat, 19 Dec 2026 21:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717593;
	bh=/tO6wdF2RGTqHRy3yWdr82Avz69ytx4f9vYE9BGYuVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lcOBqRNudilbKmW0obxTsyrux0mQHqlUqCduXtEhOADzBPZv7xB7QNcbdLE/qoe10
	 qSe8u8kCTRe87/WP8blZ16xe0AojqV2sNXJaVGe8vSQbmxaT/V3ntSeNqOn0d6rF8x
	 WwUNxP60y1tdUwHue4hbB/AkAvSfvF589vUnh1O8REaakqCJJ1oi7jzSvh1REuhzsH
	 SmZrUKZ0RnQ/KaqEAGmVztN2DCZ1fpUx0kYnmowvZ1hlsQg3LX5YidRY7RFUm1L41z
	 v/M2bKu99uCpVJWaqyq7nGF7jiLxaedWSq8HBkLJB9gmxikn4OWi6Mciu/CORCuN4T
	 hQeOQviJl35fg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Sat, 19 Dec 2026 16:59:51 -0500
Message-ID: <20261219215934.2807661-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121957-gauntlet-igloo-4d59@gregkh>
References: <2026121957-gauntlet-igloo-4d59@gregkh>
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
[ sashal: Preserved the cnt variable because PWM mutex initialization still uses it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index 5c46afe410940..37660fbc18711 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -917,7 +917,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	int ret, cnt;
 	u32 output_freq;
 	u32 i;
@@ -969,13 +968,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 		mutex_init(&data->pwm_lock[cnt]);
 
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

