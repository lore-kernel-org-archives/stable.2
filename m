Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287659;
	b=EG0gQ5mruWBMtFsK6abugHCzbp2riKEDrxxclIopjgliO8Ya/mR/mkT64wCOkD7cjn79
	 rn+7K3uMc9V4xDybwvCeaHUYadsNBYckXlrYOKA9tyIlxsaOljFDSto5XkJ1BLOIzRqHd
	 VFE5MoA6PA5aqKHP71yB2d/yz0cwBQJDFeR/fOwzQAw14gOh1tWPz6Q4eYy7BEU+MIY+Z
	 6MYOcWNy2etqcxjpTjCD9miP9LjpzECvsQfnVQaUx8qbYrA5B0RBVESbNmLQB5aKuIYH8
	 wkvKTLvhmPUWbPbmOzrUZi8W6Bi52lpzfKxVS3AN51l0mYe7u/15E+7wmVPluGSS6KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hi2XPLmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=;
	b=z/YYlMhUNMsFVFm7DkEupYNfb2nQUOIGbPHgVRwQHRMCcAjPCoUTSQ60+LAQSVYjIR2s
	 T72QRzORYrrbpDXenvzo7dtJdydDTkg5+cSDKUT5dJ7itXcJZSbi0Oowaxtdj+I9bH5r+
	 ylPXZg9us+pw8W7mr7mQg0PFbRx8oe8BOjEiAPFiRjheBW6Q55lIk+UJ7lEBU7smD34YB
	 TjlsYgD1zc1hV+7Uli8ey3IboGGEMm1b/iQrCKUsnDWWKzacu2Q/FpEotTeZSiBGsjmg6
	 j+j4L1gneW3Db48ty7XV1mWbskLkG/XvGJ7wiwSktECLPBuWJbXKRljj+BZV28pIzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=l7euzyt0;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEB0606A31D;
	Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=l7euzyt0
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpFNB21y6zlfgPY;
	Mon, 14 Dec 2026 22:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797287655; x=1799879656; bh=hi2XP
	LmUBWZdaBsg3lmYj0zfVKny0ivIBvX3pwwYuF4=; b=l7euzyt0WsR5WDWeVZr4B
	vBmpgLF7BsXZwzgch/gTnNGsFK6K4hdw6niZd58lGkLks2T9lBME3Xbm6AKKrzzs
	8TVqj5Q1zRzS8nhfzyHe3wpjfXEhxsVScAZeWiAgTTdcynPHcOFz5Zxwf+FZ4MIl
	Z0HTa6zGC80aX0hkjiMGRxWIWbr+TtdcOpTGX4mgz3z2gZYoSE/QhJ/qY1E5Tpwl
	rOGJnyxdIFtSDrusaXZoU7RumSynq6z134VgRm2r3arkUROOOgmtPbpANfBnr/wQ
	yJH06uWT61cSG7MyPzDK25o/FQYJKwOzsfEwT9GPAfVncAonTZJ3Mgsla7MFqO3Z
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id BC5lCMgqAl4t; Mon, 14 Dec 2026 22:34:15 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpFN62YgMzlfvps;
	Mon, 14 Dec 2026 22:34:14 +0000 (UTC)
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
Subject: [PATCH v2 01/23] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Mon, 14 Dec 2026 14:33:42 -0800
Message-ID: <9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <cover.1797287344.git.bvanassche@acm.org>
References: <cover.1797287344.git.bvanassche@acm.org>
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
