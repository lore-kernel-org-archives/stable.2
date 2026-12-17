Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514844;
	b=FWjyAD+SalxgYML5JgUltnhnGIIjuII6k12LDm6AGah8orcdpJ8RlFgPdGJDG/SAouMF
	 qCloPbtrnf/rAtXy1k2h2OpMGhqOw6ovUCBpSR4ssvgxSioz1TV2Liu4UMUo46jvSCGno
	 8+AumMBDe34FB4slrpZVSneGx35cnzBN5TpjNWpoP3DFfwshDRlOBucRXXASXJqBXG6Es
	 XAGXXZe2jtu0dQo2RH4bAmTNHjWfalxIz+5RLM4O8ejFtbxBaLgb/7/nwUQn3zZ4Me5Bo
	 gxFzF8E7Hjb+7QmWy5JcnofQljlYr0KdZAmInshBhwYluzUKETSibYIhaDBCbahYa4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wqDQSqtkT4xJuwRpi18u/v7AzjrXpH7uF5CpoMGTUGA=;
	b=wk7MT/OTTygPZsY2THx0o90vXQMFFCEWU5Hq+a4/orwYqpGXGQBaszj1+cqh+dDfmQ8L
	 IdaMrqKDPxzbAejwXQkGiNCUvFTShiqNRqKJ/6I0zTwaed/UBvWpDzIYv6Fm9ic2gYLxx
	 3IpkVrsWFKnQFc3OZqp099Z+pBik9nXq26PUSjwMsQ07oEaHh/cBF/IjOZSfhUAWYRee1
	 ToERAraBsZ2hZHYL6RWEZVjLG8Xc7mNDF2vP8GGPNEH+TBTbNdbLEotc7xXjLz1VDXjDA
	 2ngffla3PK00AMjrbrFY1MDbVC5mWOzeAku/li0CXw4qDC6jW7jKPZ4+veAMM3lNA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUoaxCSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D04606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUoaxCSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 681021F00936;
	Thu, 17 Dec 2026 13:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514844;
	bh=wqDQSqtkT4xJuwRpi18u/v7AzjrXpH7uF5CpoMGTUGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUoaxCSdbsiC/z4KVhgcuXImuhNovKT0+wPFLpv750oTAUjtkEYb3uQikJArz6a3b
	 LiMAoMrS5uxh/eJVGfpf9UJBlr8jXElZYGbSgLhhuE1qUu50S0RcLWlFdj/BHz32Of
	 xa+BUgn2/zYXyvomG+WNeEkngA+wvTmP66RSta70JxscmTjg787WyNaRzfrX4XaZz9
	 p5etUSVwZfZfOl8oxXJKrDGqbNoMCAuDDBXoYDeiPwh7gh/yNVnKDf35kt2ZDdgLxO
	 4OSFKnGW8zP3f2JZG4XVv+y11C3KCoUE78mKlzsTEZ3LehdV65MvIqkQZ7g552q2ew
	 O8FBChsiSpGig==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 5/6] Input: ili210x - convert to dev_err_probe()
Date: Thu, 17 Dec 2026 08:40:38 -0500
Message-ID: <20261217133856.2802590-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133856.2802590-1-sashal@kernel.org>
References: <2026121625-compactor-unusual-9cc5@gregkh>
 <20261217133856.2802590-1-sashal@kernel.org>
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
index 34ad6c8a9170c..e41dff57b9242 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -941,15 +941,11 @@ static int ili210x_i2c_probe(struct i2c_client *client)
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
@@ -997,18 +993,13 @@ static int ili210x_i2c_probe(struct i2c_client *client)
 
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
@@ -1022,10 +1013,8 @@ static int ili210x_i2c_probe(struct i2c_client *client)
 	}
 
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

