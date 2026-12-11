Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959080;
	b=tjtZNxbI3KMQD1itZ1zqIL61+JTUG7YVALbV93xR7M+OD0d4t5IbrpYQTf9tNh2lFlJZ
	 YSOFENFMqzqjlYY1rrtVxm2uyxaiaZJ3RieEyaMGGBuWG6Gex89Wab9h+xLUvntI3CjTf
	 mDPgX8bMIqAXaDC2a0b1B+BytX8N1TrNIL2OsVcSfXntI860An2k7ymMbfKevfi6Mh58w
	 JxaKcmvVMV+8Y70eh6kAgXy5aHNaarC9y9fzom8c4bJHs6HZpz5teO4ePY4oYBM/H2AoE
	 7kUIqtdZ7ZA0jOWxaQnFknEZLXeG4Rlcb88IBWbLBOzeegmU1n0QXYCZq+Rn/Ek6zfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dSwvO0xtIKBcT10EUPa3aUujtNZVGtYJGRq552GUoMQ=;
	b=L9qVT/9xY5kch7zUD/HYDgut01VcrPs8QU/cqrITz/Un9HxQAOcV8sGZ5InCvOkLuyQU
	 lewZrBtz/Cq5AxOgfNuWQGYsazisghJbswpXhaBiKGttLmrlkw6T021twMcvRrviR5iWi
	 6yo7c9GmOhLjp5+kyJs5+JqXGehnoBld0//mWo7d1CUuuxmRw8JI+uCCotafS/HPex8U2
	 ajZ2MBVUwj66h2OZeQJvb9Or2hRTNmU0kzc7PdmsINny+A5H/45Q8qIha4sL7VVyBL+5Q
	 FSyVnaOFVjeUSPtv6hnlGO0tMnYaEoMjvVIbL1KTvhArsRnq4h2/vmAblbyDZSs1ljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yDmMMLAe;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816E1606A31A;
	Fri, 11 Dec 2026 03:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=yDmMMLAe
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jlvsL6l4Nz1XMfrb;
	Fri, 11 Dec 2026 03:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1796959075; x=1799551076; bh=dSwvO0xtIKBcT10EUPa3aUujtNZVGtYJGRq
	552GUoMQ=; b=yDmMMLAefbrUL1n3+K0ZuobyaBZ11FBKm/V3PdHE45T149Xz0z2
	79hm7kZFnQSlb7IsB+RKYgQWnMlKwcRk4wPcYptQRt1mHTqHxkgnLnIac8BrH0nN
	Z5laPZadZCTtQAkqfaEeX8yTn0PiNb9i4YWlc+X1egUAtaCGSafWpYRCBTVrQPOL
	IZFCPe0euN+nsbzmnbJusinw4ELrZmEyPuTrLn97EvNPWQFLSfnFn9lkXmgEpNki
	d1xE8IrI7I8npYcYruQAPWIY/eCVFvssb7spjWn17S5xiVGlcKDWggCbeYFpP5Rc
	5angxXbJ5KuGwCcZEltamqgfODfMwTC27zg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id IkCWEecUS4sm; Fri, 11 Dec 2026 03:17:55 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jlvsG4cJlz1XMfrZ;
	Fri, 11 Dec 2026 03:17:54 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-hwmon@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org,
	Bart Van Assche <bvanassche@google.com>
Subject: [PATCH] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Thu, 10 Dec 2026 19:17:44 -0800
Message-ID: <20261211031744.1496331-1-bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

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

Developed and verified using Jetski (KUnit KASAN/PROVE_LOCKING tests
on x86_64 QEMU, plus arm64, arm, and x86_64 builds with W=3D1,
KCFLAGS=3D-W, sparse, smatch, and arm64 checkstack).

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Change-Id: I5f234f7ffe0ec9cf924ef1d691f0fcafee4c0edf
Signed-off-by: Bart Van Assche <bvanassche@google.com>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-=
fan.c
index f41fe7587f81..c8686bbd10f2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -937,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_devi=
ce *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -998,13 +997,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_de=
vice *pdev)
 	}
=20
 	for (i =3D 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
=20
 		data->fan_irq[i] =3D platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
=20
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name =3D devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret =3D devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret)
