Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296520;
	b=VBiNNrv724km4mMN4T8TqLryAzBYXuYUAP3H1EaYXkVNr5xKrH3PJfAZdDser66laD1a
	 L4jJjCByO4PGHmeOEfLj53DANmZhI7m0HpK9tyuMDIkBzwiq/M+Z1TCP2sdVGDw0ILo6u
	 vkKz9j0o9mH10HdMDX4p9QLR+wDCm/mnwphDXbAKFXf3ZiMGWxW+BDwKsKuYLGOSB//Ve
	 FsL3zGE5zPshPTecbIUIv9OhkZmncv1CF1noOCP0m2493Do+aibz00xYsoi6XGQpjclqx
	 2sJlq+TmPvMKPi+5Dwmo/SrbhEyhNvxHKDfthClPb6+d/fNBiyWVhSzdAmSSLvo1BYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296520;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NYm22cC+i85gSTEzbR8nm2uMxEo1pdMhN5YxJXxxtEE=;
	b=DfSxGJy1Afm+pKagwM0dRE4gKw7WxnlVWUc0i0eHRLtB8WsWFUhnsjMI0bfi7M6eyhor
	 tH/evfj8TVQTlkRSL6xIFnSAgC3HYyLqLpYSSM7Cq4nmjvP0BvhZ1xxnztOJMavynayUD
	 E4DxG+WGUsQ0cmRSafUpRod0iQ9O9/JBPhxFkQMahRNzlHHmDGZfps4Bw6s7bc15fAD5r
	 3kf4jdOMnllUs0MHlqjEorRuDyamN8qex/JAiEvqh8zQ1+cxfRcvaZHNSo03/+xW644El
	 6X5Ve8JCA33TAMCezgjLF7GQ5qpfGhxVv1S2iqyChV9Q1NxrWjWkjYXOX0zV9i6oI0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niSD2YWP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A13606A322;
	Thu,  3 Dec 2026 11:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niSD2YWP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796296520;
	b=B60JiA9zqxAqCM/9SVECZF12QFBbzQeZQHTQTwLf0ukz6IVbjqG7kQWehZ7CDJxxZpIX
	 RHyPW0kKysbn/5ggqrtdKXmGH47HFGePa06hRwLmiOIWqYgcO5MSlEIyMdNqU46X+z+XQ
	 9EWU0WU4PIbCEtZaNVujgG+iD/lK236A0dq6dYb9qeAXjQ4wcIKHaMSzI16+HFz7jBA2i
	 IzaSN8y0+AQ/e7KxeiusQlZX5qmT+UnU22R6KjystaAGBVUiprcN8Bn/IZjwSdLNqvFcp
	 RK2xIf0CaH81fJ5keSk6zHrn8aMW9rNco1qMxDkaMAuL0oOJMEfYSWkLKkfYkS4K7gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NYm22cC+i85gSTEzbR8nm2uMxEo1pdMhN5YxJXxxtEE=;
	b=HtuzJ/CDil7zPTOpQqgou6dg27/GmqmcUJ8eV/glk7El2bf6+/pvhSVEXYiyF9i7+y9/
	 hinnMqwLybiHOKUPw0RiFy0O9fTrZRczBKUcDy77PU5auQdHjPVlcpTszFCd25ksheYbz
	 BMm2XOT6Dxr7OMr2qR9Qt0xzb0uqH6GElMtB4BL6ql8ti2KQxuyGXP0v7ZzTos8ZIVrsK
	 sRCPNl4QwfqCANnvgvvXM3y1cKCjmCdoWqsNz1YGElWHxnV6UKPmkK6iGLI0efgoL+YDs
	 ASp1IgGdXq2PA5ByEE6xTjcdRPxuG+kXNM4zPyM2XmW1lJ/NC1R+gzJz4pRd36jFtjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4217A1F00899;
	Thu,  3 Dec 2026 11:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296520;
	bh=NYm22cC+i85gSTEzbR8nm2uMxEo1pdMhN5YxJXxxtEE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=niSD2YWP2txJIqEn2YjRBvUQMaTPMyu1cnM1Tm5p4UvsAzs+P3tp7eRQr7JjCD8ao
	 dn8EzfNLg4AEynXbpcJs2onOCxOkPiXTSTTOAszS5NuaWGkAWp6rMB+ohBglLjZbgZ
	 /zvn7pRJBnSmUDRu0T7HBkXWReG2mpJPF+75tf4nLtU2xU0KGSRgMjm+iLuFCuzLR4
	 iMBS90BHYS/Aok95iJScEjiJ7fAyzBRCuUWTyt+bWbcgFk4HKHT9/zPi8QGYS4Y5Pf
	 cTDUeqHmV10shom25P2h9T8rYeYEm57S3R+JdrxGVdxItz6a+j2uaBaYkFRJqbk3AV
	 owQvNPpIKm/Zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5A544F916;
	Thu,  3 Dec 2026 11:15:18 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Thu, 03 Dec 2026 15:13:30 +0400
Subject: [PATCH v2] hwmon: (da9052) Tie the tsiref regulator to the hwmon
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
Message-Id: <20261203-s2p-lpr-hwmon-v2-1-8d808e44d20e@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2iG0+Aiu/A/DYihTGSOPtIAP0
 n+X4trlSc49dwHPTtjDOVnA8Sxe+m4FvUvANNTdGKVeGXSmj0pnCr0e8DE4bJ5t36GtcpvtayI
 6HWDdDI6tvLbetfyxn6o7mzFGotGIH3v33g5nFb1/7VmhQlPUZGyRM7G6tNVnIknJpMRQhhC+N
 3aC+b8AAAA=
X-Change-ID: 20261201-s2p-lpr-hwmon-fb3f04daaa75
To: Support Opensource <support.opensource@diasemi.com>, 
 Guenter Roeck <linux@roeck-us.net>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Jonathan Cameron <jic23@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796296517; l=3835;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=wIKeW4rDVEvDlt6TMOfuwZb66zMri7E3syMvbEogvDw=;
 b=wXIrWwb8OSNqKvkNcN+bs2ybGQ1yNT4rAh+LMbMHcn1Y6pkieeATm5qKiViZAE1Ju8FtKEuLg
 18K6AqTtmQ7CYOwFJLigRykaKJpCtMTc9yGb73EJFJmIoPAMZH3Qm1u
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
Reviewed-by: David Lechner <dlechner@baylibre.com>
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
Changes in v2:
- Explain in a comment why regulator_get_optional() is used (David Lechner).
- Rename the helper to da9052_tsiref_get_enable_read_voltage() (David Lechner).
- Add Reviewed-by from David Lechner.
- Link to v1: https://patch.msgid.link/20261201-s2p-lpr-hwmon-v1-1-c9dacf93eae1@mbzuai.ac.ae
---
 drivers/hwmon/da9052-hwmon.c | 44 ++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/da9052-hwmon.c b/drivers/hwmon/da9052-hwmon.c
index a795b71c54f6..58131398b166 100644
--- a/drivers/hwmon/da9052-hwmon.c
+++ b/drivers/hwmon/da9052-hwmon.c
@@ -391,6 +391,47 @@ static irqreturn_t da9052_tsi_datardy_irq(int irq, void *data)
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
+static int da9052_tsiref_get_enable_read_voltage(struct device *dev)
+{
+	struct regulator *tsiref;
+	int ret;
+
+	/*
+	 * The supply is not optional. As in
+	 * devm_regulator_get_enable_read_voltage(), use
+	 * regulator_get_optional() to fail with -ENODEV here instead of
+	 * getting a dummy regulator and failing later with -EINVAL in
+	 * regulator_get_voltage().
+	 */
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
@@ -413,8 +454,7 @@ static int da9052_hwmon_probe(struct platform_device *pdev)
 		device_property_read_bool(pdev->dev.parent, "dlg,tsi-as-adc");
 
 	if (hwmon->tsi_as_adc) {
-		tsiref_uv = devm_regulator_get_enable_read_voltage(dev->parent,
-								   "tsiref");
+		tsiref_uv = da9052_tsiref_get_enable_read_voltage(dev);
 		if (tsiref_uv < 0)
 			return dev_err_probe(dev, tsiref_uv,
 					     "failed to get tsiref voltage\n");

---
base-commit: c4ec4861692504bfac647bad458fef66a150d3ab
change-id: 20261201-s2p-lpr-hwmon-fb3f04daaa75

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


