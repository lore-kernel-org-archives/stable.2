Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823558;
	b=ztdFQAwpSyxtAM7AMpj65w4IDSKFCMN/pT4wxzfLtbVWbm1+Iu8ygD5iM51hO1P8ZF9V
	 E8LlKuv7f0xE1YbK8/IxEGU7bd5SfWt/dnkViXFliNTu/T1DXYsgUf7RwK8wlX+kL+C2Z
	 4yDZxorshYxDKKSRDAVhZhGBStFjz8RuPAgKY2VujAz+VPxLmr2GNeDZL+/saLxGEO7Fy
	 HTdyd5HJReE400wejOtI5C7dOUf9o3d3jB5bV8Gj5Nbc4oQQZEDQEPzk3cTTDMw7WVr4I
	 8Q/AGGuFVaKIivDySbWuyFzKKMl5jo+hEjG+9KvNi4ho3tnegmV8bgG6t2TgsMXQzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
	b=ksVp/471cBRYXGQezd+R4EhsL+nLbeqnKVD6IwxzFlJyugnoFLM+J3fzpQiR8M5J2l86
	 bnNuZ6crg83Mh7FSFFzKxx824C7uCCKYPW+iRxfcPnE/BnOghTTVT3ZsH3vFR2W1+Xjfp
	 lnRCYAoNPmqqt3fllB/c73klIU+u5KsQD5hsINYKNa1/kWeO/hLz78eSA8A5VT1wBvgkH
	 r1ziO3/MUdjg6stsuuAGw8w00tdVzxekF+VoZXBZ8Na4zQ/eQnrhnoYd1YgtVdWm0m56g
	 sz3I76aW61T1SgsIQ4YjDgBR/tli8NShOWce93LDOFCKVAK2yjxlK9PeMriu9u+o+BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpXIpMyl;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB44606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 17:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZpXIpMyl
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so4028885a91.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 09:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823558; x=1799428358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
        b=ZpXIpMylUS+Bw7JtjWVZr1ra36fqd8Qm9aDXXuA75zl67I3Uk2L1EHOGUnzS4L0DwE
         zyxrMb7symaj3CA7YKLz7eZ6nEgvRrSSJqDnReBFy1hKtBPDxB+XsItqu6cnZXO1eqDg
         VEXXogcYHKnrgRayHioY2BR8xURCzbb2mP2zG5Y6rC1xE8FX4JAJo/5cek+C9wueY3f9
         FGoUZWpb0EuFX0kPxsb3Wr0LjgmE8TyM8kWgERR32vnOjzslMf/15jhmCiBMehsyYhNq
         6MT5xxitpmr8+IkCnhcRX4o4TPsLksOB6YDnBm+b4HgYbb5GjiqS1q0WOjurZ90YsMaz
         Krjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823558; x=1799428358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fbtKwGT3dwoovnLQM2orm0ggl6Pj8sTCLxczRVpwk+M=;
        b=VNAeDV+FsNuyzuFFIgwak5aN3VJEJhoGVYi86wmnyKMh+nrD0w/uP4lwFqGhFSwuBs
         DhNECT7NOqhzv5mMFf7z+fzh8nAs2lZxa8w4GqJqZmqDV0KZY5wyFwFJOd8VgksOj3Ln
         FT7S4nw/qkzIyGnf0+zaNCUCy0yRXpookbUc7lUuu1WR3CjJSPxDoze94qxLgEVp4MzE
         qilD7H856hqbKlmSaS+/3NqZr8NVWhK2cLGYs1tdpCldvnlOQS1bskcjEdu69vak4tW/
         BYhVFktXeGaEgiJwJAn19L/kG7v3Wk0uTzWkN3F8sjo0sSawgKbTDuqhcLvnpLI5PuAy
         KpAg==
X-Forwarded-Encrypted: i=1; AL+hErE70X+bfrYYhkPgumIo6nsSCqjjxw3c+jliOSPUuktwNlxArgbo5R1rUcONtQbs/E72VcnwW7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEQt0wEcpvVNlTOI6CfHCJZfFJMdv+BPRY3ehc9dwCsFGBJOf7
	uKSq8Ix2BqloN+8f/uwpUXEJRp6IXhIUjgCMniXEDyDM8zsbVhk6+LMC
X-Gm-Gg: AZFdTZcuQ+t/BrZSavBvX8G7MNN4k1tTsJ9kkmKbtQS4CNOvhkirImNVksv/iFfxjUO
	NvY9wxagPEZS3sPwYnKtknsi5sZ73doWV5qGfm7EvjatggLTxBIFjGa73BAQkx4fES9At++QumG
	/ydL2EXlmnlKCd/4iwMGB15qAkyVQMyd3CuFebOwZlFCcOxlmsYLcTHsU0+169VzZFM8Hg31Jm6
	TeiI7D36JLlrkFBGXSN2NDOSDzFIkYdrMIR73ZohZG6F6txxqHdblDSG8xhAo898VGU7/P4W07W
	fpAkBnjjtl2JJkcuUZAZtBCxXois7G+Rk10f340YLvzOM5nrCKmW78R+qM9VD16YlosDDP+5gWS
	jYOGT1+MF/yNiVwvvlFkJPQEszwL9/e7Ax3xaA3qTz2wxALkR43lh3NbFNBBi39dbVT9ivM6LSX
	RCjqHGvc6AMEYkXM3TXBVNlwT5LBR0fMcD9BtEVkYVNy3AZWaMgjnJgXz7K8yVTuW4yRc1E6j4E
	JCnJpiJKR4cQ+nBcTAWkG79N9FL7oSMQfeXN3ujxAPua2qYo2PBSYSovpPNDNYfGUWUac4wiRNu
	YuClmnZ4IHAj8bDzkwzmV//gXjqM2HXinGNeEwV/L22PqVqYzP7ZHPJrfpNpFQ==
X-Received: by 2002:a17:90b:2b43:b0:3bc:e92c:8b7 with SMTP id 98e67ed59e1d1-3bce92c0c0bmr6729085a91.25.1798823557653;
        Fri, 01 Jan 2027 09:12:37 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm32732288a91.4.2027.01.01.09.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	crofts@kernel.org,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: humidity: hdc2010: disable automatic measurement with a devm action
Date: Fri,  1 Jan 2027 17:12:31 +0000
Message-ID: <20270101171231.1083180-1-vineet789thakran@gmail.com>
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
measurement setup error path. Drop the now unused remove() callback and
the i2c_set_clientdata() call that only served it.

While at it, use devm_mutex_init() for the lock, so that the probe does
not mix managed and unmanaged initialisation, and report the two errors
on the touched paths with dev_err() and dev_err_probe() instead of
dev_warn().

Fixes: 0115a63c9993 ("iio: humidity: Add TI HDC20x0 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Changes in v3 (Jonathan):
     - Use dev_err() when AMM cannot be disabled, and dev_err_probe() when the
       measurement setup fails.
     - Drop the now unused i2c_set_clientdata() call.
    
    Changes in v2:
     - Use devm_mutex_init() instead of mutex_init() (Joshua).
    
    v2: https://lore.kernel.org/r/20261225085417.40529-1-vineet789thakran@gmail.com
    v1: https://lore.kernel.org/r/20261213105125.235354-1-vineet789thakran@gmail.com
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    HDC2010 hardware.
    
    linux-5.10.y has no devm_mutex_init(), so that branch would need a
    manual backport.

 drivers/iio/humidity/hdc2010.c | 41 ++++++++++++++++------------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/iio/humidity/hdc2010.c b/drivers/iio/humidity/hdc2010.c
index 82d68987556dc..056d48386519a 100644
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
+		dev_err(&hdc->client->dev, "Unable to restore default AMM\n");
+}
+
 static int hdc2010_probe(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev;
@@ -264,9 +272,10 @@ static int hdc2010_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
-	i2c_set_clientdata(client, indio_dev);
 	data->client = client;
-	mutex_init(&data->lock);
+	ret = devm_mutex_init(&client->dev, &data->lock);
+	if (ret)
+		return ret;
 
 	/*
 	 * As DEVICE ID register does not differentiate between
@@ -284,6 +293,10 @@ static int hdc2010_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(&client->dev, hdc2010_disable_amm, data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We enable both temp and humidity measurement.
 	 * However the measurement won't start even in AMM until triggered.
@@ -292,28 +305,13 @@ static int hdc2010_probe(struct i2c_client *client)
 		HDC2010_MEAS_TRIG;
 
 	ret = i2c_smbus_write_byte_data(client, HDC2010_REG_MEASUREMENT_CONF, tmp);
-	if (ret) {
-		dev_warn(&client->dev, "Unable to set up measurement\n");
-		if (hdc2010_update_drdy_config(data, HDC2010_AMM, 0))
-			dev_warn(&client->dev, "Unable to restore default AMM\n");
-		return ret;
-	}
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "Unable to set up measurement\n");
 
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

