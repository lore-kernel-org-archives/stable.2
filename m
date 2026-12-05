Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464799;
	b=u8DRjoFjLb9OjVtgkqEgb+HCbfM8EOlX2EBxk3KgIbfjrJd6jLYzrgJuHI5hgS2QejGq
	 MRg1lE+HbOyGigTEFPc4bcoIg0McV56r1DKV3ZVRza8/jhXOn5E+oFNMUEQxxeeoagyzW
	 5tZcx/tmTu79eFPJimSqvfzELLWKg279GROK8hHJScxWNvZM32R2qsiBeL0XNPKrtC0a1
	 XDcOvXXvAeddP9BbrfPek4l1HgwZJUqWUZw+rGeMGcXTWwAbj6JLFRkioc3PlQDxBhsrz
	 HN4e4yyRz26CcXMSboGYzENGQDUa6UMeoRHj2ORF7Sv/uVwGd7jaGYpBiygXiZxG0iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
	b=qBy3xP+AGeuoaqU+7pyd4gAMNVOe0/zQHaJ4/AaSeQIzQkVoTOpYyQUAqmu9DAkBb2sP
	 ucp5gKcGOa2FgGmJusPlZJ9g2AwjfvMB7MQwsPdq4CRbozppepqfDhLwPA8fzL0Hbg443
	 kOnkG7ILgaOro/9DfNNi1R83pBCiFwFLtgezrcHIuxoVId/azDJvNR1DSr3G8GDqwZV8A
	 l+4ybApLq0CRPk3hm5jTmGVExajpX1/QWTCi8Y5vwuY+CB9AXfq56c1y8KoPcZIV27cJR
	 J0MrwopNABvjeVmFT2fkBmNtgT4ntplGxLmxIpAn4UB+uq9UqAqL1dsiypL4iX9jb3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8OmNn9;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97206606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97206606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JS8OmNn9
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so2454258eec.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464798; x=1797069598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=JS8OmNn94YpmXKS5H8z5lmkonWuEo9hPBVMN6dLtsLtnf10Iy6A4qb4/nksK071dJJ
         rKdmfmYk7UGrgonKiUQJwBvqluz/aSPVmGNWAeMt0ikbov02XD382E+XIaNV1CpNvioa
         Ks/xZcTPtI/kJslNS4ItszHSXaKtGBonsX6cH21sVf7gNY5q9mpvSCiBYVy3V7rPDdJb
         wLaL9PTbc+OmfDDLQ5q0P8lSAykZvXwYESSiaQg/1FC1vgtWOXYTRT0OKSnNM6hwjCIM
         ZOqeGOtl2msEgIhUWFXnOCHdz3kmW492cJI1h29GoenFJD7Kg/bAkzrzMtcjWyQuaQKJ
         XpoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464798; x=1797069598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=eSBuS1AcnX8LnTyuZ3pRVP5UqYru66Wyw5ikr3WUhJ1W9JDoKKQR9q4SvOtUoMOV/8
         AXVbaUbxDTb5ZucIIq/nyajQ89kE/gaRsbn/Dn+tK+wMDswALR6Ai1lPSa6OPJmEY2Bv
         aCzDi3VWAqsBuQ8Y4sb392BQzxwMLzKASs/+LHa0UQMix9zg3qVFlaW4DFK6bbNEsyqC
         6seIpjr6Xkb3Hh6Fd97QbdmA+jcFpOSF+IK/L+4oruzp7ncghzhKUZLfZq6riTtc9cQc
         GXgUQlEi1NpbZM8Uf/HrO6bPy9b1OeOpioglEq9oS57TULVvwGm9XSq/v1j0h+atZifj
         t6/w==
X-Forwarded-Encrypted: i=1; AL+hErEXlHvuiMmHtCfJYPcoCtrBnmOoJJxXUc6TZxooVbIUyqnG69JQrlIjiSqUJxRsKAcsjpG9tJk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDunsz0AmZYIQWKsCIEZ6Pe96aZgJ/ygTRCBe5JGPzDX/Yl3+9
	XHOuHV1IjOZ5JxLWhbYRIiz3uAhYutbKGLNxvKBgss/XwkWFHfKrCJRr
X-Gm-Gg: AZFdTZf1tJtwkDZsYL9GDjq5QXlloyBTiAvgDc+MsffG7862r6bn+tqosb0/469FsO7
	vfRKQWnEZFr4247iQlq0jOSitnwNdvDAawQggx2fZTs6ql1MBkZJizPVdEY7plAUcRGNZJ5T8b6
	WIo/Pz7hxI5zvEwFUEjhtWEzhyvjaWB0AIXIxhJhBbEpwpLMqumBf/fa6nh3fMvTNwF6tmE+hkt
	bU/eIYJ8GMORwEijGH3YYsXn1HLC7PktjAuBmEKuN5VUhDoWmj0dzlxtPd7qf1GpMsgJKpgNsFW
	NN3QzGn0yxoKd9J5Y5YzjrhrO0qE7lgDyrcjAK/peXH2OTz4BCsPUJzi1/B87PJjJLcCzVhuiAa
	Z/KkD+1KCOjVBhLnAu0WFaCf6ZUTfJ5kNsN6GoTgXpn0oF9sHGuBEFWQloagrBO4+3jCfud/61+
	oiHTRENd0TrrrgKXq8myIYIPmMBTRQY80fVkZhZzIvoaJMjAg0c8TnCKEuM7ooesueCtcsE70n3
	cr32pPi0ZTYnRaOZMhTSl13haSlBIq3E03Xmds7swIj+ScvEHFdpk48pBDGiqINx7PZUxGeIotj
	UTZ3qxeMRN5XmtgWw+KUTTrkagtR7k9nRG40Kb7jc71vPHtmmKeNxHzDi71Mzg==
X-Received: by 2002:a05:7300:f797:b0:386:a93c:a637 with SMTP id 5a478bee46e88-387521e7326mr4869494eec.34.1796464797633;
        Sat, 05 Dec 2026 01:59:57 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:59:57 -0800 (PST)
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
Subject: [PATCH v2 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Sat,  5 Dec 2026 09:59:08 +0000
Message-ID: <20261205095909.47225-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205095909.47225-1-vineet789thakran@gmail.com>
References: <20261205095909.47225-1-vineet789thakran@gmail.com>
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

The driver keeps a copy of the command register in chip->regs_cmd.
cm3232_write_als_it(), cm3232_suspend() and cm3232_resume() update it
with a read-modify-write followed by an I2C write, and
cm3232_get_lux() and cm3232_read_als_it() derive the integration time
from it, but nothing serializes these paths. The IIO core does not
serialize read_raw() and write_raw(), so concurrent sysfs accesses can
race: two integration time writes can leave regs_cmd out of sync with
the value last written to the device, and a lux read that races with
an integration time write can scale the ALS count of one integration
time by the other. calibscale is updated and used in the same way.

Add a mutex that protects calibscale, regs_cmd, regs_als and the
device register accesses, and take it in read_raw(), write_raw(),
suspend and resume.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Fixes: 1ec28ce66aa4 ("iio: light: Added PM support for Capella CM3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 7e81b1c8ce9c..6f0ec4ce6207 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -8,8 +8,10 @@
  * IIO driver for CM3232 (7-bit I2C slave address 0x10).
  */
 
+#include <linux/cleanup.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
 #include <linux/init.h>
@@ -67,6 +69,8 @@ static const struct cm3232_als_info cm3232_als_info_default = {
 struct cm3232_chip {
 	struct i2c_client *client;
 	const struct cm3232_als_info *als_info;
+	/* Protects calibscale, regs_cmd, regs_als and the device registers */
+	struct mutex lock;
 	int calibscale;
 	u8 regs_cmd;
 	u16 regs_als;
@@ -237,6 +241,8 @@ static int cm3232_read_raw(struct iio_dev *indio_dev,
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_PROCESSED:
 		ret = cm3232_get_lux(chip);
@@ -260,6 +266,8 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 {
 	struct cm3232_chip *chip = iio_priv(indio_dev);
 
+	guard(mutex)(&chip->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		chip->calibscale = val;
@@ -337,6 +345,10 @@ static int cm3232_probe(struct i2c_client *client)
 	chip->client = client;
 	chip->calibscale = CM3232_CALIBSCALE_DEFAULT;
 
+	ret = devm_mutex_init(&client->dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->channels = cm3232_channels;
 	indio_dev->num_channels = ARRAY_SIZE(cm3232_channels);
 	indio_dev->info = &cm3232_info;
@@ -377,6 +389,8 @@ static int cm3232_suspend(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd |= CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd);
@@ -391,6 +405,8 @@ static int cm3232_resume(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd &= ~CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd | CM3232_CMD_ALS_RESET);
-- 
2.43.0

