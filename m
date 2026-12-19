Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716013;
	b=Ep/AG+RCEqimnVB9Tl6g6tMgJ0z4fr+b63vsiEP5XtOvLF1ZHP0TyHwKx6KzB/1RJcC3
	 ctYTCEDTWyte7wIfTTOH7q4ibrXRVeWLqUHctv+SEB6ywiWdI6qVtMTWJxt4tu6J8fdtg
	 YjE9ks2JOz8R+QrDkG/NxFihCzuy+fuvd+KHZwINXnGR+jsdyyCf+gfzOPyZVkQpZ5kOI
	 p1/KPTM+ODZYZWa4O7QA6A88jxncrKHE7JFMJ7FUfFQRPw48ia3LWyW6hPbY0FnsqpKcv
	 SKEJMG9VbYDcgwI/MwAFgE3M99Hn0FNsQimFRVotE4P25/DiLkfXbV7oe55O6lRmc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WGJ9u2jxVQCuDQ99MOoa7yFxky7Gkz5bsLGbMfE3ww=;
	b=DBZiiOxyEWBp3maz2YziewRrVG2cDjxmhueG1iz3XhQGONle7b3kbRJ4BHFrUsxPo+F+
	 9BYEBywihjXposqGSB0Y00WmMq45XT6bJcLcQzyl94FeuLLfQAbneO+i/pGMs4QtXjjNE
	 QkdqXrcXdXWdH9wM+AnLqYRhXDk9Wco/LEOdhZFzp3bN99QGu8OPAvEHtpyDlAEcim+ti
	 C/XTWQrNAEPqvUJuO/jaPTw2JiPdgCGp7a11Lgo95R6ZFkHu/t5zhbCrlZoJ8KQTNGWf+
	 UdgRremi2jq1TzXdK74uF29rBVnX1D52hhAFqnO6xtD0WRL+CkAT02lnhI3iwfVqPfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6TkrDlk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E41606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6TkrDlk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB9B1F000D9;
	Sat, 19 Dec 2026 21:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716012;
	bh=2WGJ9u2jxVQCuDQ99MOoa7yFxky7Gkz5bsLGbMfE3ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h6TkrDlkIN4jLbhvGYm5TBLgMWbcQ8m9P5da38pOk8AAcij/oxWqnLDh3NKrI/3La
	 XLhPWQuDZXIRajvK7yz4NI9FylE7S87GGnbAifOPuBZ272OGVZ2iJ9Z4H8qb94IfrS
	 fhKJXDsmhhCIoN2tSzayZ2I5TA/FHcdWKdmQjTnCR2YLo4Jk2SsWgmI/qeI4l4RNYT
	 DR6fkIdEavt0cDLhSQ/ZoJo3VnDBOSJFNv7Dy+CHyuJGnCIVhpCANoFle4kp+GEx9/
	 Mk0ah1c3WwOKgbi7yCdwYhiz0AVxjOMpqCDtl7NvtQK8atIooj74bkjo0qr3pUsLnS
	 2Gr0zU0vMIMnA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] hwmon: (corsair-psu) Rely on subsystem locking
Date: Sat, 19 Dec 2026 16:33:30 -0500
Message-ID: <20261219213324.2798189-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121943-gumming-crease-ea57@gregkh>
References: <2026121943-gumming-crease-ea57@gregkh>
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
index 84d67157c99a1..5c49ff04281bd 100644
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

