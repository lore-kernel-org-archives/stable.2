Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464792;
	b=zJeTIC2+u8iF3DyFlUe8o4zIeZK13u7VH8YjqhNeBrrIXUcTtJdypfjppVHXOnYwWovw
	 NkQP5WiFKXrJ2kghcqiS09PpVnfDSaCQbg6BQ/3XPXOMTOrRUJABfEkHGu5QnuBn6Vobf
	 Ar43RWqgOcLKLG6ykKPid5mtWoEOxodQ+1h8mUCfOjM54TK2m3aDrj8abv0SKWTWz/Vk3
	 T4O2EzK65daM40lh9s/UFEM/JfKuVVLGbVdPOT8VsELU8fkwCmVQ91ghOpZhC6ncL2kiJ
	 or779mmrNTFfcbMOr8uGEQu6Wcagad2PyUKlqjdtervAAukT3+kIuEdgBqjbWQR6FHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
	b=oNV6ysybrCLw/l1gcXaBmxWQmR5k3GO6vGxmts/Fb8Pr+6lxlaoqnWBcySieSvOpclUR
	 sjdJxakMiPAsIMo/Ty4z4w2Uji9oIOOg6cBU7GQH1OqIUedOkml/FGLk5S+oOuDrlZfrf
	 9O+9+3Guf7xb+BugBjOv99dbQ0X/Z69UZtZsWWn8GJOfV3TF9PLvd/aoZgcextSOuAlbT
	 ic9Exv2vbXavSTtgoZqXnEFzruwyYOkRp45vMFJNYU6iixFIpTl4grmpE0Knz8tn5ZN/e
	 EDbuY78ofMQQFBjigMdDYisizCvmEkA4s1SItsrQfnY13cIknX5+MSiQqUMxIFzlzLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDwc1h8o;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48908606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48908606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDwc1h8o
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3866a784546so2438682eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464791; x=1797069591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
        b=WDwc1h8osUQSd8aOFv+vZ84LXvJwv7hFs+6m06bIgoTVVuYFkYT8Xjv+AS3HRTwMud
         g8OqJHYM5lw626fnkVnoKiF1NWq2R8MGoze0P9J1u4Wle42DVjE/vyZE6VN0d0Hx6Uo1
         PrXM4MlL4lkurqW8//wjOl57FZ3zYJBKikg2yaaPeaomJ22CYLZC94ofihUVdSXvB6YA
         x5UcpPq/FFKLOhsf1ZEDHVhnIZBIPwHVDRlYru2ZLdn7WTqN+WEFC+qoBvOVUKCgYoj8
         BOTVqqcjDauDvwxMc4KPXKFlZNdvMkTyTdC4AAt1Qnd2VZU28bAsZsyLDqA5Iyc2NH6h
         MZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464791; x=1797069591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zoN5L8DDv5eWqsk+j0KwjbOB35xntYIsW2xRg5mkzY=;
        b=XlpvVB7CfirxNw6Kk+GKbMzeBy/Lx7WX/7lz7HoFdk9U0lZZXibfbyX/KU+tanhD8X
         LdT9K/y83RNgqYoRvHg+JxU4v+LcWNtb26tlUazc+ObDaiLsWczR+9azL2jjnMy1ym7n
         BitHI8cf5HvmNoblq/SBsV+ONNRZyTfy8xVXuc5tdoCOw9RS71pumNucUSYO+jPtiTv8
         VcpApIenID2P3CwIWarjBM/mzUV8GBOVokrDo+2cE/mxK36ZvDIAnS9TGjNq5LkYvJGM
         Coj6jmEH1zJKvJlenmBcs+9UAwjDswN4VkmWXIrcIdoP8dWc1RjFlwaMAs/tBCZbfWvU
         H/wg==
X-Forwarded-Encrypted: i=1; AL+hErHkB4zc2+FwCGQNOPev3JmYgXh08ldFayAZKCwlYWrxtWygE54Qhd04sBhhckPqMZEtTpoUAGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+NVkxj3dJdaAbczIPk8OZ/DbupSF64q8JBvcZcaY3h60xrVnzA
	W2SFQY6BgFPl0u5CvhrcltGgk3+EGvPbF7EZqPMZCfIxlNpJquiW4dX4
X-Gm-Gg: AZFdTZeyRY+W94xW2LoWNaugtBHr1Gll8ft05SZw+rpJLqW4DUd4XMm64AA6VFLkcPB
	X+l0E6TkhohJOW/rf+Q/IEsCJyvDki38m3AaLZ+wDZdjkiKbcc+UaE1Le5F2tKgDz670FTe19Rm
	Hp8Ac1ryLB0tWFcVagr4WYv5C04UZ4EFyKIVmskSs+3U+crrn3UhO8b32dg9vz2zresURES82dU
	R2AAjO6Bz3jPCJ1I5npuTEp47oW0RK4dO7GoFd8MyeBJAiOG3ImIDS32fgpIbysmBbD0Q5lxJ9/
	ns2pmZYmBWc+X1l0A/ltCDNz5Uqc2bnAG6A6Xln70eLSScNqossyd6+aXjHNU6XgYrxLO4FHrZ9
	zJxpDKNJU3w+Ymu/5Nkccf5jP/2mVWxnvOwwzqsMcA85qmCzb7Dum5K3/qqMmaI9FLE9qHvsPwt
	7nn+wrcstvJpnx4rkNUKl1+prhQG+hNBHg4hh/UMhxiss06wO2nhbAq3Lkvz9AgU8sREr3CBGO9
	fLl+YlIMXqWRsa4BebMJvM+OTpmlfPjYVq/WjTrN4DkzPgugj9NjYlQpjMia/IyRtsxS2Sz1119
	445LDD1/la+fEiZuI8RL1paB9RAhEz51TSvT1OC8/nI/JpVzJApIc4Rrnq+wIA==
X-Received: by 2002:a05:7301:da01:b0:387:4034:c9b6 with SMTP id 5a478bee46e88-3875213a5a4mr4050146eec.28.1796464791342;
        Sat, 05 Dec 2026 01:59:51 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm16860064eec.15.2026.12.05.01.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:59:50 -0800 (PST)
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
Subject: [PATCH v2 1/3] iio: light: cm3232: unregister the device before powering it down
Date: Sat,  5 Dec 2026 09:59:07 +0000
Message-ID: <20261205095909.47225-2-vineet789thakran@gmail.com>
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

cm3232_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a
window after shutdown. A read of in_illuminance_input in that window
reads the ALS register of a sensor that is shut down, and a write to
in_illuminance_integration_time rewrites the command register from the
cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
turns the sensor back on after remove has shut it down.

Unregister the IIO device first. Once iio_device_unregister() returns,
the sysfs attributes are removed and no IIO callback can run, so the
sensor stays shut down.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 5f25452633f2..7e81b1c8ce9c 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -358,10 +358,10 @@ static void cm3232_remove(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(client);
 
+	iio_device_unregister(indio_dev);
+
 	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 		CM3232_CMD_ALS_DISABLE);
-
-	iio_device_unregister(indio_dev);
 }
 
 static const struct i2c_device_id cm3232_id[] = {
-- 
2.43.0

