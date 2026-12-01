Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153209;
	b=yVuRfSZrGIKqFvrcgv5OEn9tW4kAQRnjOyxEp4KCB2I5PJeCzzmkDRJk5x308KeZNzOW
	 ZB5oGFNihJgDL4fH56LCPOCBKcZC4zu/NGYshrwoFC1OpOTxEl6K5vjReoJIfp61hpkW8
	 Umy7PcwHRp4l7cp9Ud+bCL65SwwbAAjn2EXn0VR6B/F4mas9D53/IVY4SMu995ZG7AkUA
	 BP5LO4xv68w8i/dmC/pYiFXZhsceEB8zagSobupFNCNcvg2IR47VnmN3cClfmX1jTowkN
	 CHPHpSnQ12vt//OW6380MQwm+mzFrvlzwp0L6YYqhotujLlWEsK53vAjaOpeWR1brUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153209;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BBl1Jq9afymZRDq7aJkNTopLyF3bUbq2sjG3hs8xcI0=;
	b=2addtTZB4X3gP8gA+bhgDHdHCNjRm2rcrsT2pLZWWGC7bM98TEYVa93VWv+5Y4LEwGxD
	 BYl9GaJ6WQG4rTmv+YibMVMT+Mrbv9jNK56CTfl9xCLhy72B5oUNnF58HAjtqRSYbAUlv
	 Vd1H7m/8feIoOixPMHE7ZXDU121YtYYjfLsFzIhG13h6DBo84130bY1gXOyXkLqeOKsIV
	 Mmlux/Sgwt2mFHI+pbNncUNlN5xjbRJCV0uMQp9WOL8j74mNyGDkSwxwfQDkjCuOaoG4h
	 IkSd1MuWr2IMAC/NMeV2BH/OC8+Ovfpy47nAzK2FvHjU1QQdYiciTgx5S26vqOt8CFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzDgFI0o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42497606A31A;
	Tue,  1 Dec 2026 19:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzDgFI0o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153208;
	b=mUhhy7lOsEHMFeLzTdhsnyolc+pUr0O95cjZJm1eZujqDg7EedeaqelVM/p2KMJTGqDh
	 8sSOenmirTOrVlf9i0w8Cey0YxO0PHZzjqmtMNsyZwoZyL1ASP3db3JvJyi7uD6+5nPVW
	 sru6Q5tjAMB+432fdDpvAvyloXIDIhCf6kpcASlRg/feIOf9voD8vCr0cDhYXc3EPtIbF
	 oQie8hyfCdJT3cHHdO8YOMW5u6eRyGAZgdV91xklDe1PD3/Zkpgl5tRQqUrlO+4HYPinP
	 bhFMe9zHLlqTOShk0+LnUsa5GCHHl409Sy8AGq8hG/vj8ZTzOW5CKu6g8MkyQv4BlwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153208;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BBl1Jq9afymZRDq7aJkNTopLyF3bUbq2sjG3hs8xcI0=;
	b=03yQEwdKjVMIif7//Js8wwGGjQ/5WwEf5vAtdoHucNEqJKRHB3yruwKC7dikrhe/0DPB
	 mU6xRdJZtNp40EH4fz/LFt8mJoyW3uaNmuDoKEJqlJQo5Ju/pxK2pGFQmqpvY+pgF7iRy
	 oGzW3GEZEQWTDHtnu8jpYBGbB4D2EPQ1DPCCJsEa8ZF9+oo6eCo9mvYYSfi5NsqZyiRG6
	 Ofmd8OQbB5T/bRDZovSADAybEtVn+u9gBiiChc0jbI3Top9DdOyJQB2qU4u9xhJGUmEoM
	 Od/2E+rlLg4zonTG+7nkfu/YwSQzCimPLK77g6aaC3x5FxsTZwBbjvYIyBu7sOrWImQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AB701F00897;
	Tue,  1 Dec 2026 19:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153208;
	bh=BBl1Jq9afymZRDq7aJkNTopLyF3bUbq2sjG3hs8xcI0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZzDgFI0oNuGxt7biJIO8z6pQZktW+H82G7CKSogGZwgHHmTtPBXRYL6HClh+SXoVe
	 lBC+IUmHcAO5i203Tc62YP2LdmVXQ2inGPq0DuNw+AqY2e4BOHh2u8/fq6WtprqnMy
	 lXVFm3Vj2VZtv+FOljVZwPNfuOhHnnPP79gBIVK71snjwFLTVyQX8RoqpJeLdmeisY
	 Zq7eRwCWMLjHWTZ/BvsgBde9x8vUvI3WFI2tCD6pTA8iDd4MfU0ld21WIQp8WxGIAs
	 xB3vFOuBYkH5PqaPezUW636o3wFFR9hX2YJoa0/eG3VKxewXo85IVCTNbbeM4uvsAn
	 B/LFX0gtXwIvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D00F24EF3F;
	Tue,  1 Dec 2026 19:26:43 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:26:40 +0400
Subject: [PATCH] hwmon: (da9052) Tie the tsiref regulator to the hwmon
 device
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3WKjAt2cgiLdjPLc/DzdtCTjNAOTlMTERHNTJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaALcZVb1xAAAA
X-Change-ID: 20261201-s2p-lpr-hwmon-fb3f04daaa75
To: Support Opensource <support.opensource@diasemi.com>, 
 Guenter Roeck <linux@roeck-us.net>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153203; l=3185;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=b1HxyKd4eBWdNyAEK9wLgp/41/lir4pmkJUEpmwPVws=;
 b=zpWRajRJFX4ZP7PWMbT9aLQAIWnB6c6PIgUvuo5HsegkNB/LW5+rMIwWc0X5sfsKubCNC8DQe
 9YkxIxrzjK8DEvArfwejrQaOn6uOOkoXXcGYewQfURjokQWBm/x9Y/t
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

da9052_hwmon_probe() calls devm_regulator_get_enable_read_voltage() on
the parent MFD device, because the tsiref supply is described in the
PMIC node. The reference and the enable then belong to the parent and
are not dropped when the probe fails later or when the hwmon driver is
unbound. Every new bind enables the regulator once more.

Look the regulator up on the parent, but enable it with the plain
calls and disable and put it from a devm action of the hwmon device.

Fixes: d72fd5228c9f ("hwmon: (da9052) Use devm_regulator_get_enable_read_voltage()")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
The tsiref regulator stays enabled after unbind or a failed probe,
and every bind enables it once more.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.
---
 drivers/hwmon/da9052-hwmon.c | 37 +++++++++++++++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/da9052-hwmon.c b/drivers/hwmon/da9052-hwmon.c
index a795b71c54f6..428da8022695 100644
--- a/drivers/hwmon/da9052-hwmon.c
+++ b/drivers/hwmon/da9052-hwmon.c
@@ -391,6 +391,40 @@ static irqreturn_t da9052_tsi_datardy_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static void da9052_tsiref_disable(void *data)
+{
+	struct regulator *tsiref = data;
+
+	regulator_disable(tsiref);
+	regulator_put(tsiref);
+}
+
+/*
+ * The tsiref supply is a property of the parent node, so look it up there,
+ * but let this device own the reference and the enable.
+ */
+static int da9052_tsiref_enable_read_voltage(struct device *dev)
+{
+	struct regulator *tsiref;
+	int ret;
+
+	tsiref = regulator_get_optional(dev->parent, "tsiref");
+	if (IS_ERR(tsiref))
+		return PTR_ERR(tsiref);
+
+	ret = regulator_enable(tsiref);
+	if (ret) {
+		regulator_put(tsiref);
+		return ret;
+	}
+
+	ret = devm_add_action_or_reset(dev, da9052_tsiref_disable, tsiref);
+	if (ret)
+		return ret;
+
+	return regulator_get_voltage(tsiref);
+}
+
 static int da9052_hwmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -413,8 +447,7 @@ static int da9052_hwmon_probe(struct platform_device *pdev)
 		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
 
 	if (hwmon->tsi_as_adc) {
-		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
-								   "tsiref");
+		tsiref_uv = da9052_tsiref_enable_read_voltage(dev);
 		if (tsiref_uv < 0)
 			return dev_err_probe(dev, tsiref_uv,
 					     "failed to get tsiref voltage\n");

---
base-commit: 32a9f95f4fd42a0b7c0b750597e68175948fd3d0
change-id: 20261201-s2p-lpr-hwmon-fb3f04daaa75

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


