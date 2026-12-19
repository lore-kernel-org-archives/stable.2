Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715712;
	b=N8IvzNKrH/rpPG2lRAq5pRntO+JKuMxKhA99Z0DLfNIqbe5oUd78eF01n8HZ4wj34Zgn
	 3j53vIVoslemT3pz3tB/m47CQmR8WYkjfoQwV782Q0FK5yyZx6Bwd6seasQE06SdiWzXJ
	 /aqK4pl5aOgA2esc9ccSY5a/nxCpHTuQteVnRxckxTZe4/b4AOp6jCgU7s4+mPgaNFh9C
	 THBm6mP3jv0urJ7rywdk/7e1kmyvzn3QUQfqo4VmM0xyGYPZ9+jh/Kg/dveFaPOzp5bV6
	 GVoWDzcYEv4htKBmqU1Gh9acGYmDYHmA4Awt8bvYVY/0xNCtNOoyud8lHcGDVmKvPUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bSXnYIHopZKSVVGe2OV9Qv63oiWNmnz3+MwOHfo6pAs=;
	b=pwybbKbE+L/7wyoSn1PyZ+v2pYnZNPEHCS9t7wmdgQPyfi1d2NQWmFKC9D4FE72anRYb
	 KPx+JjYu1t1H9cW1Km0BbrMN39sPLYFG1V662Gl3TNQjKMKy8BlOl9H117LVbN3moAVEt
	 Knc29GKq3vqvajvTg3aVMVv8ymR8ItioOb0n8R3N2V0uEpMMj0BcUa8V1bPW45hZYVcTC
	 lksmeC9RhV+Njz5/eAQVQOTo/1J79tEmErF/9EJPXIMn9y1hIQKAiEHk21gMxoxjOFB2v
	 z1MDOij8jZHjDiAWQea8HMHF+dg8HY9RxuQfBQNGsjvOeTY/sZurewVLCouvjsT6dPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmd7shBl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3EE2606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dmd7shBl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB161F000DA;
	Sat, 19 Dec 2026 21:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715712;
	bh=bSXnYIHopZKSVVGe2OV9Qv63oiWNmnz3+MwOHfo6pAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dmd7shBlSUOkVFLeASvE5JF3EqUHiWL9mgrNWzZWGK0Dq/lG4RbKN3ga9v1Elrogn
	 80PIkxZF42QZsW0+yArar9MToEc3m7UrYR/jIPJgS9NUQzKVItBnAXzMUBezTp9xaM
	 jG7DpAF8UacOPPLkeKSKaGMh2zZn9wqzk2NxbxNjbnhOSUAt9/ov7pk6ukpNMTmJIu
	 BOme6A5NVaYwLyhWaw6XYKQnFzwDXPjmKWTIrBsqNfsQXuDqxfnnx015W7FiG/d0ay
	 MbZcMozC3CxAydWmmPt3WA62i4sW7+wPYO7IEckumjcUDPFEzFJB9SW1/SA+X2wiw4
	 m3KC9DbojSjZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Sat, 19 Dec 2026 16:28:30 -0500
Message-ID: <20261219212822.2554040-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219212822.2554040-1-sashal@kernel.org>
References: <2026121925-shimmy-lunar-24c4@gregkh>
 <20261219212822.2554040-1-sashal@kernel.org>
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
index d1b2c8cc60d8e..e50cc66acb0d1 100644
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

