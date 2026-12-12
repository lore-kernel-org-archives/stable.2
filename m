Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069858;
	b=moEQfmhVSCpIJXFEfOBiih8zHB1ZN7dKDdNe7YAFY/tN00TZO24OhQymIiEhd9dIt8JH
	 2uf7BsNl3yROFdfPkO6VwF4ufYiV152bBH5xSFonCbtCsVdDhnkwxJNb/KBANkOxSpb64
	 6O5g9IbEkxX0oz8pHsaWAUQacDYI7O7cvdjFA3VQtNDOzyfXQtcIBtPPi639BBQIVxelm
	 aElh5l4xreOnuQWAly3jBqxkDsiEKafhDo1LxX6uyfqgj/UFDyVEk3VXesNFX5mBfS61+
	 6UoqTD5IM0bQ9++BOn5SMRk96mAY9iceq77pt+7ctrtlTHaEDzD39vjOggKlj7b+2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
	b=1oqqRgFPk66FLgKBvjlhCmZTfgYSjjmcmzXF+40kRk3CjIJVacSwdlvUi+mRSrAp8B67
	 PX8ty2+qOPmF1AaoRWyBqfK1/yHpkNQLfh+twNNq3c5JVCu5zwf2eeUnSP4vlHGupCsaH
	 RQZEMA7CGagJT7b2sLIJ4rzoWpU63oXsidjoWjCpFnGDV5f495rZHOR/FrM22RRphKGo4
	 OQHGj0qVBMuwOSqSGtq8rBt9+1SvA7Mxw6Xo3ql/p3Sk8SOpo9QTEE4VY3n8S8tn5LCxI
	 1/xIluhycuO0JOW9gW97wtDP6sjiYD0yZdc7LxRnUFyH0+W5E5GHp9wnAfKuhJ1EuSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE0fK8ee;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB3B606A32E
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB3B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NE0fK8ee
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3869f03af6aso1632847eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069857; x=1797674657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
        b=NE0fK8eeGDEaWM/pLB8dL/P2pzdIFQC33aB0iPvFGP0IlQalcj6zNR7iRWdDtn9lFP
         RCaviEElMxjO4q0MOCPegxN8+t3VLVdEAjRDDP0LCtgJZa3V7kflFu8TWwA9FtVJ9fVj
         jLjB0RLdAh/XeEXr4Zgc8Fn6Kc7izlei8aLOBq6IDx2VNs5mESJOZq5oflGumFXvgT8N
         7NCiwR7bXXipLs+VzjYnryel2sdtz+5NSbg4hG+rJCOxScxzQFU+gJj/axShVdljaH1w
         v4Dy4Dfw+nVeE7qo/Q7HA7BsDErWR3LZNsdHgPPw6GzPE7RNVzP8vbXEaKKQUGW4WVtO
         /NYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069857; x=1797674657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQIu/cX2I7+rEDS0eIxqFiLRk6dBv/MqtSYZTOxwyTQ=;
        b=XVT8xb6Gr1cb2Fj6TcY2yARbVGW58PslXFr9LjEj/HfTTiOh+9eoVcz5yPwbz0ch+9
         wMvRaWwCnlrEAAJld/S+qtRbVaXGR4OgVjBlcZ9OcoLizg+cJI0/VUIEMJ5vGO84B/F8
         u2beJQ/oS+iHFQkW2OjIUy5YKpyIsKGIeGCGP1tVswV4T0ZtpEofimxoKl0dTsbP3vTe
         x0/RolXMdWLyH03tVC30xYC6aDlqhX/wvku48Lgtw5WAvkMv8NzWpi6SCFBfbfrNBj2s
         SDCkJ166HHsUjDAZVgIFEd2l2gIj/6s9zckKo7yH0REL9y8VA6jJqMd9sYQhFWHUKacX
         Ku2Q==
X-Forwarded-Encrypted: i=1; AL+hErG2d6FbNEDwa8li6rRFd00fzoYxhmfv0UZbjNBFdFj2vnCLg3sHF+3iPgoG4h/J8MblfsdAbUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX+qYNyRoYM4da7nUxjqsVcrOA/X6L2alO5tmm+0E5310gSbfQ
	HXaqWz7ML4wd4uimEsjrSxfuTlxTXkC2fNqZ28/koLapR/yzmNUQSVtPGB3W1bnQ
X-Gm-Gg: AZFdTZeYYnUtEHdgzlDMuKTsYysyESc/4QVH7boJF7PBbXgs4EN8IaztUyrSkh6y+vc
	onAopxmeGt0XHIpwA1I231+FIV0upU9X/xYBbegTIuA+jDCaZsRCwBbbyahEiV2NdquLw7wd4OP
	AFddDVqUIkMrjIKtyv11J/gi1WC4YGHXQFu/miajkmdN02YXe19wFyKAbMmSblDjhpZABVBZKq+
	fAPqktd80IXR6xrga8UjA7cE0R0v3YDg2EEbJyKDiXGy/JuCOMJuTfEEbv3kFl+UQeSUaY7BsaE
	3WY+npjBa8hMctuNmEWVZm+6fdPSZxuKYCdBJ2aemMllujZgOIsUvglrDdWFoZ2E8CxzZUbUz7X
	HmALn9Qs13lr9lDV20sKUohNmdAtQwxzkVWI+Eh91zJk9RSzJXJqBNycdoPFVNgDmvDrFJSakeq
	p+v3gzj1+0QrXtn9igeLDLzcMRKCwJDHxS8BVT+UAjkyhSam7vzFCK64GYWSjMiQP2Ec32e2w7x
	wmzPbMuh5M0W7KYgajTlHfTvjEu/Ekcg6otcrMk+KlB9E04p1TtuDkU1kul9pE/tbgAGj54Ekzc
	XpyeaK8tPYS14ZeG/tbkILwob0AfsFd3DXSfQSAm
X-Received: by 2002:a05:7301:da10:b0:386:6685:1492 with SMTP id 5a478bee46e88-389f48c11f5mr1364843eec.12.1797069856587;
        Sat, 12 Dec 2026 02:04:16 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:16 -0800 (PST)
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
Subject: [PATCH v3 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Sat, 12 Dec 2026 10:02:51 +0000
Message-ID: <20261212100252.119056-3-vineet789thakran@gmail.com>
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
index eb4086d0b1fc..740385480229 100644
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
@@ -345,6 +353,10 @@ static int cm3232_probe(struct i2c_client *client)
 	chip->client = client;
 	chip->calibscale = CM3232_CALIBSCALE_DEFAULT;
 
+	ret = devm_mutex_init(&client->dev, &chip->lock);
+	if (ret)
+		return ret;
+
 	indio_dev->channels = cm3232_channels;
 	indio_dev->num_channels = ARRAY_SIZE(cm3232_channels);
 	indio_dev->info = &cm3232_info;
@@ -379,6 +391,8 @@ static int cm3232_suspend(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd |= CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd);
@@ -393,6 +407,8 @@ static int cm3232_resume(struct device *dev)
 	struct i2c_client *client = chip->client;
 	int ret;
 
+	guard(mutex)(&chip->lock);
+
 	chip->regs_cmd &= ~CM3232_CMD_ALS_DISABLE;
 	ret = i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 					chip->regs_cmd | CM3232_CMD_ALS_RESET);
-- 
2.43.0

