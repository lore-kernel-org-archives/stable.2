Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513510;
	b=Ld9owKnbU/Zsk1uN6U/lhYjlKVHUfDEf4lKhczsHLcoiA2DWPK0r29HuXBddDyNr3IF+
	 JaiPsHXmy+NvOzUSwmnQmEJbPLV9JzHPiQZQYpOXvxeKECZvcVVy9/xGMELpjnK+U9dm5
	 s0pK/eTPVk8ZGNihC+IwE+7pYu9hkPbKyePTj8O61TY//etIz8L49YTOofnwSb98CQpNI
	 +AHZ3EmQB5Vu8FVIzwbQm83rGzcZz05y1NFQsT1TqMROtm9WFFtRFf2LelkyvxezkVVwE
	 iz+xBk+Os7IKDxKkN/pNG0q7SFw86n9hn1es384E3vGjPE0U1ja7iSNFPV6ISv7Laog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MXeQNpiXLHzHOrhZ97Hz3uWtQK9wo628K5zXR/iidEY=;
	b=iULafY0BfT7x6BDF8Dc5nQOo2F4mPSjXl1CV6JTofE0jKIoegqo0DojON0mqzRQ4GWNq
	 jlJLJ8vSovkaWkbrWt/sxO5REs71S14a1wXM/Q+/XGewyX7e93p/fNfge+74WtFU3BJYO
	 171NVzm5c7eMXr2aigBJjqv5mMNVT76D12Mp2qkm49DyW3FLc04x4XaiNUBiW8QjyXRKT
	 KeTIVOu97SVVV44i7C9hpkJbmeLNeDopMDBmvvbMPejDTIfzuSGCTEGLmJ0fZn4D9XADS
	 vd5c8oOB7qhdTdP/u2UTOVAwrJyhWk8XmTWp9YBTP5LecgzP31VM7WOb0nbkAhbWxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtFBWZyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DC8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtFBWZyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490531F00936;
	Thu, 17 Dec 2026 13:18:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513510;
	bh=MXeQNpiXLHzHOrhZ97Hz3uWtQK9wo628K5zXR/iidEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HtFBWZyGM+prEIeqQ155joCQ15nkeZbSsieupiQ0qaLUT9zHLTF5XNbO5FhNcen3t
	 SJ4KhmvDpQZQInyiWgjQ1ldm9c/ePlqyzEGdFeVFtWV8ONmlGgFvsK6IJHD39pZ5fd
	 AuR2G1oZP1UNJbMLJbyvK/WAGHJwTAUVKIAy1MM3nxB28eun3Q/lJ61/DGQsYJopLU
	 ilaDDL9tNyowhRkq94W3t9hAfI80uKl4MP6nv3ngZw68FC3y90htconSyH8NUvKYUe
	 JZivnn+ijT4qbcx/Mm+m+ItS+fOLmKd/oKGLz4uf5u5UHnPn5NSU39YNqvS4JIpwnk
	 iMK7G8YPDQ4dQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] Input: ili210x - convert to dev_err_probe()
Date: Thu, 17 Dec 2026 08:18:27 -0500
Message-ID: <20261217131739.2748302-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121624-pushiness-edginess-33ff@gregkh>
References: <2026121624-pushiness-edginess-33ff@gregkh>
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
index fa38d70aded7b..264eee3e61d0a 100644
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

