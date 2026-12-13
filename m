Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159110;
	b=W3X6A5fvTME7LJv8d+Ag/tS/6g3DSzFVOWjHkQPm8Cf+pMNVflL8mTTOEUiYW+FFxWoj
	 EtoTesyrXp01X/piqT/is8+NEhg4HayeMP1chDiKUIHlYiHxRJDTGt2D+hRZNhrrBcvnV
	 dxwPRzBxeCb57sdoZw/P28wDizXSY/mtjUm3WAgVjc3G5PcFx+zzLsF5zDGurptBN5G5F
	 JS3vv1kDYNxQ5vL4Dvlx2Q62bJ5103xwEV1Lylth9LbvP2Oll08nlJCERzsr1TdbUm6Z+
	 RVmVsAGLPCXC7ofhDInurPpO/hH2Wrx04ZlVETO/bNjLfwQ2XL8xQl3l4I/QitzJ6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
	b=GfxmixghYqjXn5v5DDbEHI3SZ9hFcVXejECTYhKG+hyt9uxwgLEE5WM/5J8biAEXsj6k
	 cNidJcdQ02N9Q/IVPp+rqfhNBD/Q19ubOwilk8roV6iGGwhPKEh4AjoRg6FvOZjGGXgG3
	 sRGLAc8/bYesV+zv2yyM3ZCQd34eJD4RSYIikY67inuvAW9ywISH6+wTwnmE+zXw20jU6
	 CP3OUH5eDq2dz7HalTUFYrSGT4gAUhnWquTA3tUYW3XP5j9grqftRu+6nyG0tTcSNr50H
	 5hPw4AquMB5zWWZLm74xgvG4oZt9OKqJztlEIKgVW3HCILS8SU5oaXUdRbT3iI5Vg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uQcBFUZ/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF73606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF73606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQcBFUZ/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385c497bf94so5230433eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159108; x=1797763908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
        b=uQcBFUZ/kiURuNt6BY93D1C6aUisRt4VjfbeDV0V7Po2E7177lAJpofhF+ITKW2Gl7
         rrREG96HxxORDHxXuhFY2/8Vk2bU5jnmeIaE2tW4enPK7HzHCEM9HMNOlXwEDeGfb4gy
         LOSVniVAhf2vd3zxGF+y8d3zELzVfB6KB3ybXpDDMSU3SW0xppfbAlxpyHtLPrbqpGlZ
         8M3gD5BXCtyjkrDbesNVve2FmfrpV6ps/ZcjzPKE3fAAYHg8bi3VnB+G9TOZ1WbQpFtN
         4dPINqvTmZ5ofq3Onuz/pmjAe76uNIPVShdOOxv6MeAaUFWjVV9Ir5GPZ85NsZkJTsA7
         KrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159108; x=1797763908;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVxR7p+FpqPD62ISACus4/7KdEBZdkoREeFD0ZfKpTM=;
        b=uJec1FZ3uk7aPqJ958RsmMhU7ZGOYMfXSm55ExnAE921OprQkN8k+lQkFMuF3Ef67i
         Sx5+yjq95y6RSGUE1K0uq5HLluRKuJEzzMAjtkLa93NKWjOhqf6SM0VeiLx+5TPrUIrH
         +ysGz3Ls35L+EA1et+zvAWNnW8Yu8iHrXYVZkUJI2QUkw2qJu2lpPPnurQEOhdhYWfkd
         k1xA24d+zrD7snqmBeD61s+fpApjV0t7IZghL5olqSI/JfyMjhvtSDDUr8PsUT3WX6u5
         mOkGUKBSftrtekKE/cUHDVVeERn1KTWrOGJe8prfMq/ZfD3EDxA2uUP/5L4BQKYnldaQ
         d6Qg==
X-Forwarded-Encrypted: i=1; AL+hErEhyiK+5zFKOVa9wXfEY9bXKgl1F2T7ift4yPG6eHAIBBSC1BalhLVQhPfmpAzVrxCWbmTrkKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vAdNJNQsD4I7i42CE5ZkrF50qPjqvzYSbRcqF1yVG5DSnSDJm
	RYtUcsw434zu5xVZGyc9mFH7UxzzFegn4GhB+9RQNvvy+JUf0V151JJh
X-Gm-Gg: AZFdTZfJLdM6EFoj43Vd9BhCZTt7Xk/X7EFT4WhRx77rxu/YstiO7YQgCLBvZpPpo9N
	HlbuSuWpAhVjEikGAI1Fz7NQglc11LCodMRQMgDFWACB1qveb+mO5fujP2RYfl4j6eMSIhwow1D
	qByCY4QHzY7rpVK+6DZShpX5fhzu+x3NlSH6bb43izy5OY4BltxOm2X8pWVyXBWYyg/EwUWpfuN
	NHj1/hpKJkMRSm/j5eQGaEvEbXdO0Y6QnX1dR2gdP6dMlDCGXQO/as7YbruwPuXjm3/qb46nmVf
	rz/kOd7ix7d5ixfq+p62362eP/EAhYgr8P0NVSv13Aq8luLxyIJW31ukAlxrXsaZsaus9aR2T06
	WRWh1gHK1imPHdBff1BgjOOxVzQV8IWD/DGnu0K0OnHjl6jPjZvEyKGHL2rFhjS5JTvej1IeYgp
	Ioabx+WELwdatxAyMUsXuop6GcFb5+22V5JTkZP15CCeGo/5yedHqONcaL2N+4oCufrBJRnPZh+
	djyU1nXq1e5i/ZMEFDIiRHT44pKjygYPIkvE1NtWdWDMGp26VnregLfMuNGQV56TVmA4mt71zLt
	AOismO9DFioCPjOo39tML40g/zxKjJmOAXEcVggq
X-Received: by 2002:a05:7300:640d:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389f6400d81mr5067772eec.39.1797159108181;
        Sun, 13 Dec 2026 02:51:48 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm31019074eec.18.2026.12.13.02.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:51:47 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Sun, 13 Dec 2026 10:51:25 +0000
Message-ID: <20261213105125.235354-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hdc2010_probe() enables Automatic Measurement Mode and then returns
iio_device_register() directly. If iio_device_register() fails, probe
fails with AMM still enabled, because remove() is not called for a
failed probe, and the sensor keeps converting at 5 Hz with no driver
bound.

Register a devm action that disables AMM as soon as it has been
enabled, and use devm_iio_device_register(). devm releases resources in
reverse order, so on remove the IIO device is still unregistered before
AMM is disabled, and every probe failure after AMM was enabled now
disables it too. This replaces the open-coded cleanup in the
measurement setup error path. Drop the now unused remove() callback.

Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    HDC2010 hardware.

 drivers/iio/humidity/hdc2010.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
index 82d68987556d..5b3676fb417b 100644
--- a/drivers/iio/humidity/hdc2010.c
+++ b/drivers/iio/humidity/hdc2010.c
@@ -248,6 +248,14 @@ static const struct iio_info hdc2010_info = {
 	.attrs = &hdc2010_attribute_group,
 };
 
+static void hdc2010_disable_amm(void *data)
+{
+	struct hdc2010_data *hdc = data;
+
+	if (hdc2010_update_drdy_config(hdc, HDC2010_AMM, 0))
+		dev_warn(&hdc->client->dev, "Unable to restore default AMM\n");
+}
+
 static int hdc2010_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -284,6 +292,10 @@ static int hdc2010_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We enable both temp and humidity measurement.
 	 * However the measurement won't start even in AMM until triggered.
@@ -294,26 +306,12 @@ static int hdc2010_probe(struct i2c_client *client)
 	ret = i2c_smbus_write_byte_data(client, HDC2010_REG_MEASUREMENT_CONF, tmp);
 	if (ret) {
 		dev_warn(&client->dev, "Unable to set up measurement\n");
-		if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-			dev_warn(&client->dev, "Unable to restore default AMM\n");
 		return ret;
 	}
 
 	data->measurement_config = tmp;
 
-	return iio_device_register(indio_dev);
-}
-
-static void hdc2010_remove(struct i2c_client *client)
-{
-	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-	struct hdc2010_data *data = iio_priv(indio_dev);
-
-	iio_device_unregister(indio_dev);
-
-	/* Disable Automatic Measurement Mode */
-	if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-		dev_warn(&client->dev, "Unable to restore default AMM\n");
+	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
 static const struct i2c_device_id hdc2010_id[] = {
@@ -336,7 +334,6 @@ static struct i2c_driver hdc2010_driver = {
 		.of_match_table = hdc2010_dt_ids,
 	},
 	.probe = hdc2010_probe,
-	.remove = hdc2010_remove,
 	.id_table = hdc2010_id,
 };
 module_i2c_driver(hdc2010_driver);

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

