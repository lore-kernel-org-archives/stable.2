Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718399;
	b=uOzTWnCfFI0LtjuynpPFZGPwlvKPhZeCl7EwOPt1SoGdum9W/my9savmPK3k/j7/IRPN
	 N2p+6W094Uf2J7Ycy37Kgu86BivH3a/5Ym9UQ8UH8nnBOYhok6q1pEM/FpuczoncaFneV
	 R+HCRosiRhFf+7GfQgHuuN9ervdnIRvwptC7dmpEdE1VUiZnNZnsmrZjoFd8Cp9kpBuEy
	 fqb22pBCne3tiI9cucGfCHKQTDwo6DO9Ikw/2kZWdVtSeXgi4vN2mZ4CioAJ4y+4jqi4O
	 tCg1o822LQ6DLkrauopPWr9hZYCQB9dSEx+lWg9gzxdr+IUvQ/pHyDdBHWItq+uto3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZYov561heVuIbTzGdpOmIZAp1NHP9w4qm++gE9/W2J8=;
	b=fjGydIAj4vQjjgV5bmMvqukj5ZfTU83YyZBh+YiqtvX6V9lTiYqRDO6QXqjRDPsIrunh
	 yzDLpjyrj/lyPQ3RvGz9h0x6fmJ/hbSaeqCW0ilvIplicTNlZbeUn83oPaRKCC62o+Il7
	 j1NDGZ90AYfBoI+aoj43sXK13q1PcoEUzbzP0bxAxhPKzMZ8ZwiLRATD7TRlsVfxB93KG
	 OX4uF2uLdHKOXIOUl6bOoWnIx6JiTF5L+cK0F2UrFMe/nJJQ2XmMoIlZ2DtkXOaXQQUrG
	 TDimeEfL5snmPSDpsO5N3KRAB3CvvbpPr8qDWY6RRxgLjTuaFmJ+nuBZTUWMfsam55Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD6U5cPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02D9606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AD6U5cPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9924A1F000DA;
	Sat, 19 Dec 2026 22:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718399;
	bh=ZYov561heVuIbTzGdpOmIZAp1NHP9w4qm++gE9/W2J8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AD6U5cPHETlM78EVg+WT/2/AXWTJgzyVKK/VDspSFkq1zTSJ5NT7rNpIOG1t7vlbe
	 vBe7AZP/p2xLksaq1kXg/wyNH2uAG7H7qkRx+bhTZmR40wIUj2efIx4C2ksccyJHOW
	 xA7tuYnmK23e6dOsof/rTiykFwiTM0P9mxszvFEIK/vQK+bf7kM6z3+XAdQ+0DjWr6
	 aeDvN6mCwmy9+iLRp73bDzrRpCMej6f7DmwAef8uz9V1u354p5VAbVLkW/qxY7mye+
	 +kJaxZ8MDM7tuIIZthbq3sv0xJZlKSx0Y23IlYzgPUqUHiIvpOoYpQmysFwCL/EMpz
	 +5u0x0/dy5OvQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Sat, 19 Dec 2026 17:13:17 -0500
Message-ID: <20261219221258.2988960-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121909-driver-geologist-7ec3@gregkh>
References: <2026121909-driver-geologist-7ec3@gregkh>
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
[ sashal: Adjusted context to match the existing layout of npcm7xx_pwm_fan_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index aa81ea308f80b..03123357caea2 100644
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

