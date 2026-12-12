Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034469;
	b=OMTwEGFMSxdjzoxHvh1e4XiNtO5/WFNhRpsNs08OM2/ipVQB2NZ92QOBiIF6I8Q70Cb5
	 Z5491g13AX9Z7mzeQkLsDeeGmGCn6Qhram4CZyT9dgWpGsAWmIIneaTJW5GeiAVURZ6RT
	 o/PCExgo6AC1g7B6Jl+Qyr12KZCXlNjgi9PlCWT0YlDkpaPupM+cZqE0RGbs30fEZ1MKd
	 +oKbjNNn4HCYvTvy9emUuf5rg94k/aEsgJaolQKZF1ZS3WX85MPZphGrcPZCt897a1I9j
	 fbkjpbzl/lMvIyl3rtAJUUDgf2W7ZWjgHFZs8tNPUmqOdJZu156vUWYmXmvEKL8q7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hi2XPLmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=;
	b=eTLzmL9L/BqODPns+NO8XIcQ/53q1+ZBzL8g6uGkzYswBFZUFvJJm/TSzojZ3/vp+nlq
	 7ru6ylJ7nIlszMeTiX/p1I6lcmVen96TT5tSzU1BQJOgNd6dITFu8xDdWOXUDtpKUsfs7
	 fEE9+cBNSdcpXGtWGmfc9yiQC6GWb2WgzjyjYBPANU2f7lKpvFHOfg4pAzX4mZMUPuBfn
	 /2cDar02yFUKGzYefY2gwPOUGCF88xs/h6Q3AQJ4pDRlqwSQhox7Yk/BMHipAof2w8L/x
	 HmadE0dYTQ4a2ZE5OZnREL4ic55ueCLWE/xHqNL+be5vm/Id7ExU3+OL+tgiELcm+nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cjMm3OBR;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6AB606A31D;
	Sat, 12 Dec 2026 00:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=cjMm3OBR
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jmRl22P5gz1XMlX5;
	Sat, 12 Dec 2026 00:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797034458; x=1799626459; bh=hi2XP
	LmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=; b=cjMm3OBR+xp0YA/n/2Ol9
	WiUEdAYNgtCrnK7pfLba+0/DBsh4rw3R86KLscPiXJjKz7mTPcByjJbYyQvgD4Pt
	qVYmlXhMVkpu4ue17eQ78lefKlW3TiZLwgzvJ4BE2ZFdmGBLma7rgzecfNzJpBNc
	47S2RgWVXi5L0C+j5v3inL74Cmj00v3W81Lw9OjRT9Ph3SaDUEEsDANgVaLJ0AlK
	VTRKFXCVTmBHqR3ZUOitpeEPw1DyxU8HAlZCteEmh+sASneGH+dXHdnOhzN6mYTW
	xtcZtcQqI4qkBzLMACM3zhmXbKdD/N9Lynbs0Qc/b5BI5uSSQr2AB03BB7ackBeo
	A==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 7d0TCA_l_rPW; Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jmRky17lJz1XMYJN;
	Sat, 12 Dec 2026 00:14:18 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openbmc@lists.ozlabs.org,
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org
Subject: [PATCH 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Fri, 11 Dec 2026 16:13:42 -0800
Message-ID: <a069dd5c4cd061ec1a7b8e5a7380decf3152f0a5.1797034230.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <cover.1797033821.git.bvanassche@acm.org>
References: <cover.1797033821.git.bvanassche@acm.org>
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

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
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
