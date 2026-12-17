Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513944;
	b=uHqcrhUlY2KuM6xa4u3EtKENjUDA1RFZw/5kgS1umr8QpkcBlJOqeFo6H+IOdzdPR0IS
	 AA96uqMK5axEomdZaTUoMl6ttwL8odsy1mjgEcx7IOWp6CJt5dPOfm8gnudPx3mFpvFvc
	 F0h7BHCdtHDcNABl0bGHcVojuFLok81o1E6YeckNKwuK+4DA6RPkNUNTLMAEujJXX+kQX
	 1p1A/RXoyJpzWSh+0OEdn0y5joyHC4pauMU3JhF8x4hS+PAul3hkB8luRkTn2gWKL/iVY
	 dwozTEw/+mR5QOr7/UzKkZJuDI1V+D9iygu5O0+itVD7t0OyYzLIXeEIIfFQNBSNAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513944;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8sbFufyLpvro5WLLvOeZWaeTzbVge78mWu4Ppczn228=;
	b=psG7md7LA5cSuVUkqVh+41QlXIywzFSnLhl3MJcZTgyJZGezA8qWWQbPZzKlQpJYYKce
	 8nSOoWAmI+16AVXC4+K3DKtjrRcy39fLdhpnRVJDqGIMVMsamGlEQ6XlUH0kvrVu8CoFa
	 V+NbnmInqHShFJYwW2a/cmsbrQ5so52Ni+kTQ6+j/c4Tw+buMsRxHTCPJprVO4UkotOMi
	 cFE497YdKiHS0p02VKvHCtCd3tNRK+gwYiWNtl2+lortT0q2eeW0yImYO82Q/l0GqIhhA
	 Ua8OquC8f5JNKxmucG96DISKylidf2nNUJ1DgaZ++w3kE2TMYDpIg43OUhDvyJx/LVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahEmbXeK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC77D606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahEmbXeK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49D31F00936;
	Thu, 17 Dec 2026 13:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513944;
	bh=8sbFufyLpvro5WLLvOeZWaeTzbVge78mWu4Ppczn228=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahEmbXeKDB9t9vXWJAQBTy5xvi0TPxYGl8kl51DBnzmh9IgvUwhD8u36vVX6/e3Dk
	 q4l4hmgbSBSxfDd2fnvPTKX4oVbr06e3zKMyHclkwpb6wdz1n4c8vPoB34Zu5NSI3M
	 JFHkWoOe6ARB/wlM5tPjltUOlje+s7MrrR/VFb59gpjSTc3bar2kt517MMqSjb8vM7
	 K78vWFK1UWkFU4jpBQUV1rZIdOnvnaBdJfsVmyDoQFrtLXdw3irpgNUt7FEbbhV0HJ
	 +wQ/kG9IpqR8yvtxMAb2LdIAo1goyLKj6Ew3lthXcFjswKqa+o9artKuQbxNUyyYDl
	 XCpnYl3edZ+4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] Input: ili210x - convert to dev_err_probe()
Date: Thu, 17 Dec 2026 08:25:41 -0500
Message-ID: <20261217132450.2787385-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121625-aspect-bounding-4b64@gregkh>
References: <2026121625-aspect-bounding-4b64@gregkh>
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

From: Marek Vasut <marek.vasut+renesas@mailbox.org>

[ Upstream commit 05c7f348f64281e62da38da20a8821da2df9b9d6 ]

Simplify error return handling, use dev_err_probe() where possible.
No functional change.

Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20260117001215.59272-2-marek.vasut+renesas@mailbox.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 08de403f0d57 ("Input: ili210x - widen the firmware address types")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 31 ++++++++++-------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 260c83dc23a2e..f09e3d3d1e660 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -942,15 +942,11 @@ static int ili210x_i2c_probe(struct i2c_client *client)
 	chip = device_get_match_data(dev);
 	if (!chip && id)
 		chip = (const struct ili2xxx_chip *)id->driver_data;
-	if (!chip) {
-		dev_err(&client->dev, "unknown device model\n");
-		return -ENODEV;
-	}
+	if (!chip)
+		return dev_err_probe(&client->dev, -ENODEV, "unknown device model\n");
 
-	if (client->irq <= 0) {
-		dev_err(dev, "No IRQ!\n");
-		return -EINVAL;
-	}
+	if (client->irq <= 0)
+		return dev_err_probe(dev, -EINVAL, "No IRQ!\n");
 
 	reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(reset_gpio))
@@ -998,28 +994,21 @@ static int ili210x_i2c_probe(struct i2c_client *client)
 
 	error = input_mt_init_slots(input, priv->chip->max_touches,
 				    INPUT_MT_DIRECT);
-	if (error) {
-		dev_err(dev, "Unable to set up slots, err: %d\n", error);
-		return error;
-	}
+	if (error)
+		return dev_err_probe(dev, error, "Unable to set up slots\n");
 
 	error = devm_request_threaded_irq(dev, client->irq, NULL, ili210x_irq,
 					  IRQF_ONESHOT, client->name, priv);
-	if (error) {
-		dev_err(dev, "Unable to request touchscreen IRQ, err: %d\n",
-			error);
-		return error;
-	}
+	if (error)
+		return dev_err_probe(dev, error, "Unable to request touchscreen IRQ\n");
 
 	error = devm_add_action_or_reset(dev, ili210x_stop, priv);
 	if (error)
 		return error;
 
 	error = input_register_device(priv->input);
-	if (error) {
-		dev_err(dev, "Cannot register input device, err: %d\n", error);
-		return error;
-	}
+	if (error)
+		return dev_err_probe(dev, error, "Cannot register input device\n");
 
 	return 0;
 }
-- 
2.53.0

