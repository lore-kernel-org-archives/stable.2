Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316834;
	b=2rFWDcRHzeo6ENGPtlrUrYWMPI18w0o0Q4J5zapniGzvS/VkYjpht8O1fxmmvoYxd0Jj
	 Ph0v/R/P4iP/h2ZKZMBlORNVkzRi5FwU9pkj1FZZqaYLgzWOw7I/65nOR8rkzuZ5sup3Q
	 UkD7DEUOHHlCozOn3u1xBYPk0nanJS8S4xKJD21Sf990+0pNQfY4hCxwL/f2u5H2YGtAl
	 j6x+xvvD8EfZg5exEGZpBxmMDHufrgG2f0Del1EDrQCpsGm9uqb2NEvjTZ20F/0obgyQM
	 aoDjEVZWRvtTKVIDfSiz5TKqsmQOdLJkzqKwO3wMFV0pGyRUKXsAFR0LgPczdCXc1GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
	b=vYWU9aP5OT4edsrxVLQugeBsIS2T0qIpqLxZ7nfwglDAeKGmLOL8u/2phPkoVQMB+6TU
	 Y+g5FeA54fHVj30Y5wPHbcHJNpDMUB/2RlIpH+EsgTvtISq4KIov6caNrmiAgjgb56i4W
	 tRf0wKiGvHySWdV1TfH5WgceHpibqJRZrYiNTa41JPcqfaacxKZ2B7tqgIZAw12pY4rqs
	 FzxY6mIp59nXbATD+DoPB3tB6DyHE8jFHz2wSd+PNEwIC7+qA+SxUevE10EeghOeke0Al
	 zztwoHsIjfd34U43N44VV1wgr1lg5pP5WbzPeQ0WRtlKRL9El8w+MK0/rNMbCn9bpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUXyZmvz;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DF3606A6BD
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DF3606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUXyZmvz
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso36638a12.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316833; x=1796921633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=lUXyZmvzg5gV6wtF87WxOlDP0CZpZ8fF68oGRk9pb54sRBQnGtd3a4ViiuN3A1p/Kg
         0fRh1r0UCJCdh5iWaSUVCBBwwREpCs6jHJ/+M7GrsuJ1QziOWy5OaylnXJ4AdVpj8gTf
         Tidt+QH3UA/SgjE8SJOL9umZ2LOOX2aGRjQ6YsOB6Tm8cxl3mLXBCiuPR6JKgnf0eLIx
         L2mCjTvx+p1iYDtDovrOA6JUmYd/HIo4K7XRGV1aufh9/4jm1AXj3PnuHo4f4BoXVhnT
         noxKbgiXJSDdbR7mdlYx4JKS86Ejlug7UHo/fubdXWsFW2htCekL+B+yshaHDhiog8Lm
         bvdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316833; x=1796921633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fP2VhZXVZiTeWu52TQjBuobtymiCZsEjc4ieax2A4q8=;
        b=b0VFHdZhWVIHL3xxOwtsNXSsUHmNRaZoUAwMmKLNVADcuQ6v/yXu8AJYp6IAzd9J5O
         HQHRPPAtH+wtrJka+XaTxxZASUIn4EKBri6RbwmFM49c4FN/8SEAcOelfGADPneGZDI5
         TpT78SiWPsPXlHtIwHeEtpwdq2QiMlUOXzTDtnIQxx1SLxmGXM3ihvN6LKU8bNVoQ0vH
         qG8jaY+IN0lB7Owo5C+w0FEi/9JRNyHzbmagKlHkriDULjTH4mRnYf13xuGT7bZoVSia
         +82jyMTcggaME6Xi3LuF3mVoLV3Vqca4vxfypAbttQoPc7bt4j/HDstULUVcZnKoPWB7
         NiCw==
X-Forwarded-Encrypted: i=1; AL+hErH/F8Xsaogj0RxAmnxZo9SrQIjUV/dQ9vZrSGvQeJnH6bz+jmR6qqGCuoJn8OVV/fARTiW7vJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PcRHJ1U4Itjp4LC1voWcufUQhdiSgIbcghAfMuHUom4qA2w0N
	IROXwNz3OSYN6U7/mBYF9Rz4CnLd8L0V8V4l1LW90hrknoAxBgMnDyBT
X-Gm-Gg: AZFdTZcD13tSx+fo/tyUI8ed/Vzdm3oP1ljwJtkFpU9+m2kJ9raRELLSVeCMjG6CeId
	AddL89DLdD9YAezQaQmg8lCXCptOJUsx+2hX6STsMjJ0b+n3Xk0jPU8Pqg0T7uM8NQoa0HM2mVV
	pL0+y/z7jzP3MwWsOFBghDo84Xl3w83ofLL3FxP6HKCKkBzH4k+C7tMiNB/g7+5MIPxhQ4mRxmQ
	CO0ZExUvipo/p1R9hpqEJnJKkJGvYGqPdeEzTGKfkbjDcf67230M4jcL5FepgmeGRLN+lTsmjj0
	mZBWOVau0ku14n9CIvBvDRaN3VT4dZTNsDfzcIZdHvwOh8XG+4FAo60X+3VVeEk5AMQ8sFZX3qW
	cFzr5556KsWl5QxwnGBA4WkEt4vb+rishOziD6coabPrddSrnmMzReDrhNRFpX+Yhxpog9RsZ5O
	AEzZJ0VYM8eyq9wWhvsTUCt6U3gzKo21OxdkIRYUQQdU8oHx3ZWTiG13vqyZ82ogYSwiIWEhoFf
	KvB8mxDppSMePdfl3WC2T5nru4Dxqv1Bu3OuvgOUAGKSexzOr7w1IA754ESlAFyDs8qejF0H68n
	KC8s5RphfDEuRzqol9/b8LZTcE5DmluHRtsCcTI5
X-Received: by 2002:a17:90b:5346:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b41c9bbe00mr41867547a91.66.1796316833051;
        Thu, 03 Dec 2026 08:53:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.53.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] iio: light: cm3232: serialize access to the cached command register
Date: Thu,  3 Dec 2026 16:52:53 +0000
Message-ID: <20261203165254.135545-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203165254.135545-1-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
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

