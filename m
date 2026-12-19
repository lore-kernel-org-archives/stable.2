Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715711;
	b=fUzD54w+8LPY0oThZ2cxMcBa/DIc4cLM+qz0iCZf+7KD05XpshZwvtRXjlxj1TE/CSAA
	 Np54OdvFC58WYSh12OgmZSFZo9E9F8mDTX0Hv3g/231FFEQjND7ikacnVpfeH0/J8f2Zu
	 5scdkZHzajvG946FjdtrIyLmo6kls09EED3RyakFW4YYpWuyBqQ4UE+2lqUYNpoOrf3WB
	 zXClvPh3MLBYSa/xTybYksVr9bdIQAB4kB/4vlUHn8wMB8ntobF54lTQduQa0pyVc8lKc
	 wSoJfty74qXfVNhH8eC0nUU8nX5o3uXTqR/+AMCs7uxCmOj+ggFwRq//X6kf7HOiaiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I4yRUGFXO8m/c7m83IpX1dSbb7ZF1J3amk89naIfFs4=;
	b=x7Xq5Pb+u0vL7qN0C/i9LFFedlw0H4oHdK+LF28zRS2W4z3ybSCapFjRQmLoDUMEp2TB
	 DmSt5lqEQCgdeBoJd+cIOBfS39vcVR86Plfi0Z/NmYCkAk6TRAAo9+c1cIWqxekcU4hZV
	 u82GvQtm67seIl2Qp5h2mbD+jIh3U5FnzSfXTtgxWoCc9K8ZDnHIS6paPR2TQarPIcxgZ
	 2NwA2cKPXBjAC187fnO9GlfjUwVLXRmJCdI/JFhNORciT94ofhCIE1Nr6p41h80tF0hbY
	 RCwnnCWCVXHKiROYpa1msHzF7wueziVChKxK9y9q6GL4iBJnLJWUgY0zYfh+oP5y5gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3GD280t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2660606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3GD280t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1431F000D9;
	Sat, 19 Dec 2026 21:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715711;
	bh=I4yRUGFXO8m/c7m83IpX1dSbb7ZF1J3amk89naIfFs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B3GD280tzikcf+0gvNyIc4KaOmWcgFZ5gKLK7EYGGhgf4qMAPaH7EdN13b9rn3MhD
	 CeYLq7FTGDBZnhEbTFuY1768GuL0EWnWnU5ceXVRXy6iFLgAaOBU8KFqwoOQyWXoPD
	 bWjknJcVsQh+XJ/+heSzO5WgcMIjVRYMezFzqCaFBc7mZ9aBzDPTgJPi5TXaHB4dfS
	 Qa5Sqwis3PpxOb/4MFBKx1EMpCXBmGtKTaL+Wq52FyA/b/16Zjj9FK8joqwdzbb3mu
	 FsMnxJFbZprdfNm5En4naObZS+ixooiD2kDV3yYqI8hNLLgR8U+5CXvLDeaFzObHLu
	 91H5wD/THkEpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] hwmon: (corsair-psu) Rely on subsystem locking
Date: Sat, 19 Dec 2026 16:28:29 -0500
Message-ID: <20261219212822.2554040-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121925-shimmy-lunar-24c4@gregkh>
References: <2026121925-shimmy-lunar-24c4@gregkh>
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

From: Guenter Roeck <linux@roeck-us.net>

[ Upstream commit abfb05085177df84125cd93f357e48376a4a68e6 ]

Attribute access is now serialized in the hardware monitoring core,
so locking in the driver code is no longer necessary. Drop it.

Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Stable-dep-of: d6353831588b ("hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index bb390f6c7c3f5..d1b2c8cc60d8e 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -4,7 +4,6 @@
 #include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/hwmon.h>
-#include <linux/hwmon-sysfs.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -198,7 +197,6 @@ struct npcm7xx_pwm_fan_data {
 	int pwm_modules;
 	struct clk *pwm_clk;
 	struct clk *fan_clk;
-	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	spinlock_t fan_lock[NPCM7XX_FAN_MAX_MODULE];
 	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
@@ -221,7 +219,6 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
 	/*
 	 * Config PWM Comparator register for setting duty cycle
 	 */
-	mutex_lock(&data->pwm_lock[module]);
 
 	/* write new CMR value  */
 	iowrite32(val, NPCM7XX_PWM_REG_CMRx(data->pwm_base, module, pwm_ch));
@@ -245,7 +242,6 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
 		env_bit = NPCM7XX_PWM_CTRL_CH3_INV_BIT;
 		break;
 	default:
-		mutex_unlock(&data->pwm_lock[module]);
 		return -ENODEV;
 	}
 
@@ -260,8 +256,6 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
 	}
 
 	iowrite32(tmp_buf, NPCM7XX_PWM_REG_CR(data->pwm_base, module));
-	mutex_unlock(&data->pwm_lock[module]);
-
 	return 0;
 }
 
@@ -937,8 +931,8 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct resource *res;
 	struct device *hwmon;
 	char name[20];
-	int ret, cnt;
 	u32 output_freq;
+	int ret;
 	u32 i;
 
 	np = dev->of_node;
@@ -990,9 +984,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	output_freq = npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
 
-	for (cnt = 0; cnt < data->pwm_modules; cnt++)
-		mutex_init(&data->pwm_lock[cnt]);
-
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
 		spin_lock_init(&data->fan_lock[i]);
 
-- 
2.53.0

