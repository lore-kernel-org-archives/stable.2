Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515516;
	b=yYYHRNg7bS7CT3YBuTunCQPH+hhMv9HDiG3IjWsWZz+O5jC/au7AswNfKQcMstPsU4il
	 XXTB5l3Smo6YDSmWDAVeY4JQzmopSSsNamjLW7STomjAusnQ+QzHWDSDSDF5jBl4Qup0n
	 zEBRJIlkS5bWDnMj178IC2W5UqD5bDoo/KPAQ41YZyxu9fVdJP730Ol7N2D3z54ickskj
	 mNcgZ6N5rHJOELc7VSaoydLTQyxtH/6FnniQ8wTEaGRgEWWfaUTMuPrWz9bQbrRm93G2A
	 aiEN5mJ45DK9FQEbfwAPcFMIXb2IB8F/6TziIehKcUKfVMLbrcinMGZ6N2W1nbkJyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C2THGaPz4Ry5qtOJpPyo3Bw2D+x+D9PKpyhpxh/Jz2E=;
	b=MAPIl9JMn5EY9Rxx9dD3+hFJxQHPLSQlaUlhnx4sXPqEY5/i9gICwaw8+YSyvEu5qV7W
	 xubRdM1AkadVZq/R9qD9pdPx6EFpt0EA7u087uA0ZpeH2ijIaKkdmdqkgAZQc9lcten/f
	 +VdkfVpCtmkEiMX/ojFkY8ZV62HM6V/WGvIgNjcfCIMoZj1Emm76/zCXy+UuCPqR4leKc
	 WGAjMkAiIkw5oK8saYookJww5CR0KZFVinTgL5Oj66V10xzPCNh6skS/DHBH4oKKLP1ch
	 gC+AJOrPYuXBh/MLsvm2QcTeXrYxhSFxCDkiRSnyndVLTZI0pjiGoUrqX3Y6smh5xjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/EAYaYF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D8606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/EAYaYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791131F00936;
	Thu, 17 Dec 2026 13:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515516;
	bh=C2THGaPz4Ry5qtOJpPyo3Bw2D+x+D9PKpyhpxh/Jz2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k/EAYaYFSK4kIDZa+G63bFD9sexK3lvvnt469Kf/Gz7eTVcwO82RxJor1rPIi5ejq
	 0myd6LXr82vj+v5CC7+JE16LiK3C9Q9CtIaRRfinUEh2XoUfe4PyS+qaz4hf0w+rVl
	 UuyGz6FiAux8phIk9EpAn47EvFe0cum6iXohLT6lHVE4SsrD6PQ5SPZnDsYiDMYAov
	 Vo2pE2i7Z8Etwvp3bURgOLzLuoAUwFLlp1UvZv5wYyAc0UXZQEXPSItu3R0ZFewWbl
	 5Oh9DrYf1r2JJlDVbnv9BWWuzIeP07hjuM+vJd50rJ2P3jwq3xEWJgP+pvFafixiXK
	 JQJB+u7x4gxBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 5/6] Input: ili210x - convert to dev_err_probe()
Date: Thu, 17 Dec 2026 08:51:50 -0500
Message-ID: <20261217135004.2826208-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217135004.2826208-1-sashal@kernel.org>
References: <2026121626-fester-plenty-318c@gregkh>
 <20261217135004.2826208-1-sashal@kernel.org>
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
index 63937a9a5f7ab..b12ee3f310a3f 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -930,15 +930,11 @@ static int ili210x_i2c_probe(struct i2c_client *client,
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
@@ -987,18 +983,13 @@ static int ili210x_i2c_probe(struct i2c_client *client,
 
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
@@ -1012,10 +1003,8 @@ static int ili210x_i2c_probe(struct i2c_client *client,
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

