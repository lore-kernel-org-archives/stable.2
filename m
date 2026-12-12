Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069851;
	b=GKCy8Md8gpP2cqe8Oq+tRTfkUig+Bz8XRCen7/m8kvO225HAPNCu3p1QpCsI9ynaOgVQ
	 a8D6a8BmUU5+njUnMm2Toji5q9bnWu6S9q+RNXf2RZTZAEeebC5lStDTnIh6WhOfg4p1j
	 Z2csiPrMUQbn7wL9VtMQx0Ivxndx7GGdC+9nJB0x7UmKICcdv5MrhvLQs7cuLswJCoaeW
	 xQfPbjZBKSYybcb91jArVq6zOnSSP0i+kKt5arnZ7GdGKbVdYtxcFiC3sIagUpHpEHEdG
	 NutWKhUrPlxJLzieJDnJ4gsixgRqUoLmxzSi6DSz0iMKTiKYKk4226Gd0IVZPhlaARg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
	b=w0s/nBNuZ0fPj9NGcfNLeDcyzEs+wgDyFNgZtlch/sOFao4ktqpURksyOTzvBNaXiugz
	 jp2r/atg4W6cq0qc0iBSGI88eZrAkSkuBw7KSOyvO2rPhNd7S6zKEaOSl9upUno2WfG3g
	 RSLPWURDa8QfIhzMkn/ChiC1VgrxrO81A15kLC4fOnV9TE6VGx4JhBT2HiuXivInkJYnm
	 VdysOs0WsoTiILsV1L7TueX0x8Hnt55+Y+g3jNJpU3ngcxgT+LcglNDQrz9Abe/wlFZ5C
	 uBW6dSHVOq4arI4PZKfhOXbbmgMrrBba3jFXABvesDO8QUPNBOazO49wF3S63+8yLoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuEnxXzS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E9A606A699
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E9A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nuEnxXzS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so2373259eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069850; x=1797674650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
        b=nuEnxXzSlw7S/MfFadyyxvnMNYIkR9Hm5meeDiTQIoRWeSmCb2lY+iOQo+uBG2+9hx
         Y5kWNmf1fmiogzLWuREsRWMtbxYfPXxP3n55sOYPmPI2g7Bmj4kM7fl/Wf/pknmghFPG
         ZqWbhmMwFZrHH0+2pHZHtcnupj2ZLSNG2yimC3rgA9c/ZlKnmz9ipBuiInGrRMH5XssA
         sxgRrvaqNjPgTPw4IUCl4rrH9L4fyuWYsjziIAWalC7XsdWKuR4A9aN/ClF3NZUY9WKL
         hDCKh0gP48SdQX8ALu0+pB72+Cepvpg7/MRRrm2FXL+yQN5XhzxUL7lU0L05Suj/M8B1
         JhNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069850; x=1797674650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GZlGvFHNcMCML7o0Nn2P8MDuXYflylWUM7T0HPQibq8=;
        b=P/zFlWuxhnCGXFg2Wmu8bMcjynJtM5VngGHl8GRKbU24TUJyA54HvN1IWxBtPWdhlt
         D/axK7H6FvGqoYwFJ0qCaXEg5DtNipcktCWGlqlbM1FDrMZQBzrP1YC9d3aJxv8OmrMf
         OZ5L028wTlpr/PQ7DttqPzTJZFVTwp9CE2h3WKF2yc445+PgOil7BET8kfoj0T/egoiF
         3Iyi0DI3ZiHAQN6nPbo4uHYwoiaSlFGc/3XsVOqpDY7w4o3C586c/5Zwd1kpHD3RVx8k
         q3QUvR7W5UIMxlcxrIb4/nZJKqdy/ctxqcIgswtKx8G75bpYXw2hDZzUL5YcwTxEAiM5
         zGLw==
X-Forwarded-Encrypted: i=1; AL+hErHZ169qMefenmZmp0yTy7CM7S0/f9aIttREo24zh3d/UrVLQoKeRSf9nANPZGkfu4IHmjmA9q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr0oIN7IZehnVzkYTgoOd4KD50EJ2xXJ8KyQ9ivPJbFkFw14gD
	aARCWqXTw5yQoJGiuhFuO35FOT134u1UN1YlovD/pzzg17eMOe1iUjfo
X-Gm-Gg: AZFdTZcmi/lHMPLGkXvO+1PMlMa8+edin8hA30ZUxzwI54cGbML0HpwVQyx91cN6xeV
	CReRLJicKFyFNVRrWyeXMsF8/fWnoFw2V6qie6qWf2R/zJbpoZVaLG7C/iVwDrYwyBfRzTDjyE3
	Q7Zes9v3S6ZjxEPJrHZF0sTuenraTUN8w6IwLvjkP/sUMskQMHD7v4DWa73AObygguXZNSbuGa7
	TMetbrerdDPcwR3GBwFyaO8v177DldDJdtUxp22zR9Bihs1olF1Gr7ugGBchopgEoZNI8GlLFeP
	awgYWDTebKowXR/xRd4LePAV4RdWUaAWFrAQjyq4KjEhWVPBxbo2PJw0tg2epDFPGXsyH/10cmb
	rTM20yRdNXv8geIo5iGEnhfohhqdDOGwwpdA9EgP6m17aS/5OMRoLaKom8NHu/Az1pLMZWBBQQP
	HSnNrvtDybFWgAKS2F3WOghRzWwHIgK+6Uwr1TsB/3hxFjZ1Ri8hIVdNLfIyogy+Kf85Aa8Q/iV
	U8NbOQ1/AfH/qDzZI70bt/KaZqT/+RDoGE5IS3o2i1sjFxeVXRrXb6ouJIRfmIkFgEyCknjyy8t
	v3Q/IzlJDHyx62IGfT/571f8vFpn9fHb6zbpuGwb
X-Received: by 2002:a05:7300:1899:b0:387:6345:48b0 with SMTP id 5a478bee46e88-389f63ca974mr1498373eec.31.1797069849846;
        Sat, 12 Dec 2026 02:04:09 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:09 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] iio: light: cm3232: power down the sensor with a devm action
Date: Sat, 12 Dec 2026 10:02:50 +0000
Message-ID: <20261212100252.119056-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100252.119056-1-vineet789thakran@gmail.com>
References: <20261212100252.119056-1-vineet789thakran@gmail.com>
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

cm3232_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a
window after shutdown. A read of in_illuminance_input in that window
reads the ALS register of a sensor that is shut down, and a write to
in_illuminance_integration_time rewrites the command register from the
cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
turns the sensor back on after remove has shut it down.

Also, cm3232_reg_init() turns the sensor on during probe, but if
iio_device_register() then fails, probe returns an error and the sensor
is left powered on, because remove() is not called for a failed probe.

Register a devm action that shuts the sensor down once
cm3232_reg_init() has turned it on, and use devm_iio_device_register().
devm releases resources in reverse order, so on remove the IIO device
is unregistered before the sensor is shut down, and a probe failure
after the sensor was turned on also shuts it down. Drop the now unused
remove() callback.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Suggested-by: Jonathan Cameron <jic23@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 5f25452633f2..eb4086d0b1fc 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -321,6 +321,14 @@ static const struct iio_info cm3232_info = {
 	.attrs			= &cm3232_attribute_group,
 };
 
+static void cm3232_disable(void *data)
+{
+	struct i2c_client *client = data;
+
+	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
+				  CM3232_CMD_ALS_DISABLE);
+}
+
 static int cm3232_probe(struct i2c_client *client)
 {
 	const struct i2c_device_id *id = i2c_client_get_device_id(client);
@@ -351,17 +359,11 @@ static int cm3232_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	return iio_device_register(indio_dev);
-}
-
-static void cm3232_remove(struct i2c_client *client)
-{
-	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-
-	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
-		CM3232_CMD_ALS_DISABLE);
+	ret = devm_add_action_or_reset(&client->dev, cm3232_disable, client);
+	if (ret)
+		return ret;
 
-	iio_device_unregister(indio_dev);
+	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
 static const struct i2c_device_id cm3232_id[] = {
@@ -414,7 +416,6 @@ static struct i2c_driver cm3232_driver = {
 	},
 	.id_table	= cm3232_id,
 	.probe		= cm3232_probe,
-	.remove		= cm3232_remove,
 };
 
 module_i2c_driver(cm3232_driver);
-- 
2.43.0

