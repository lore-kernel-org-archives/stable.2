Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159188;
	b=O7+/oTHGsIrH8wZFp+rYJ2p2gTKnhgMGD/5dStd3MizJ5KxnQjvS9YtpICor9Qkki5RY
	 I9UEBBNgquV8SbpbLsSS7Ppae4CRI5VZqoCiLidTpkxgvDZGBHluoEZc8FnTfZrgKjq2C
	 s3QbRbOtQTzh3FPzH5OgEjeXd1yp/KWjhvkqyTPHby1KcW+jeQ2KWQhIc8lLOxJDxnkT6
	 cOMYOzknKBjAHOXB1LDVXoDDoLDmetZ/HT4VNLTo3/Pk87JtXLkomcTQ2uLMSHHK9/aHM
	 rsBF7rj3JVJZthEmwxpcO4u1aXVUm81dXNqtwDvYPOZQO/jyLqgls4Y1eGSimXPu3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
	b=oIGpx6BOfpxWqO6QiQS6xwABPcIOINVP0EzSPckOcKOZvT5Ap5zQ8Hf01MNsUueZUqfr
	 wrZoPQCft83WvYg9C18ZuIbLNUAGKli1IVAFUsBKl3XP6/JLcuPrhAbQ4VcEZ2AozLc3M
	 CZcUam1FoOapz46p5e5CL5eFuxoryZUdmHrmWAAVKbleCkacp8GpE0m+LhiB4tz4CZp4B
	 l27/BGNqWbsltfq8TNQgFJwEpVGl2SIqOepANlIUsKtrE9x8H9gzO32sHJD5luOHLRuZl
	 nHySc8KNNUt2L0MhMGUiViwRaI7ZbY9K4n+4OO2lFEcBk25V8/0erjI2pkpfcWZBi4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thbKQPDX;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8BF606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 10:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thbKQPDX
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so5139977eec.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 02:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159187; x=1797763987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
        b=thbKQPDXfe7zGaE1I2bh9h3uHRQboXF0wWD97FoOX+2LcKIWatDzn9fnEx4hMO5hP9
         EQ4qPkM/BCEvtU81rBeppCZ/bhM5Th3OwqdnwNVcP4ZYTJV3aHz+SU/kwIoy6gJojJCg
         pip5OskzMLjbnjSuIBNbZb27MjRTF6sDFfS8lwadVYQWospuXWA/mBywhhH6kyCr845o
         sDFO3Reb/7WQXm7r7jzgdqeSNFNCNiQs5v+YGoXQcZLq9MCfLC5aYdig0kNjIuBFq8Ng
         qjfcWyVoxoDn/p6p/ZVsYWynEGCag0LXwfL+V/LH0PgMXGWCIdTR8FlSj+MHYzOAvB3Y
         TGdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159187; x=1797763987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKWKFl9J3I6qIUJXjbLNmWoNR4uoQ088E24EJEBzW6s=;
        b=MD0kvTIvw9FsoZdjXGcKb8SS2Kv+VpkZqGd2pqyWuzo/Wb+29SPjcgBbg6vvM2EVLY
         fvuwApLPeq91vfOawOb7yf8QWUfDCPUDsAUF5PniuNuZsa3u8njZEFGuMW1E0Ia5EFuP
         kkIKCIiQV3vZK149eElkSRGa+hcj5CcVVaaJMx5WmlxEY+oxk3pYRAY0Z2N9pQPt2GBH
         X5EW7QdG7DPY+Qrud7inZ5yKNTCz44Ve0zSRNwukDyDRPJcKVHPnhToSYtCtDLkovrKp
         y5ej+85g0fCe2/lnaM1Juby9pBuH0H2V45WtcgU9AxKMthgj2JRQXu+QhYGsV8ENgQFU
         Ho8Q==
X-Forwarded-Encrypted: i=1; AL+hErH6fXJrz4eXzGhuoerEzx7y7xuSVnQ9fm42qiSa90BnubQDQ84B2sRj+VopYAuiaixcQOyjA7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5ZD/CmFOVvubmvkyRv/DLRc+eCNJ2mLsy19ID4WkETdmb+r8o
	gS/dK6zFPXg1N02C+dGvQE+VMLHrmOuAUaZ+mTc+ir6u22BGzdcw40Z5
X-Gm-Gg: AZFdTZfiIZkDYjus3TgayelnFRHDHbysoK2MRH6rW9V1I61cLgpxkx9ZEJLAjDkBrtH
	1k7ZhJHRddBW88jkLDam6QeP7Yp6PtpinCs2PlHdBHvHzYDF4WsJp7HtoVAkl4BgQfMBX8783vJ
	mh4QWDl0I1AvYq/jvXyyPsCTVuWTy3uggEBXGoGX20wTN0IjTLtp00gz/6u2QmF/6dY8C4k0m7X
	I0eL9cgIelAGybNUg2GoAuFI0Qk9m1CKyYETiF5tu48s4uWBHBhl4WW2d2FZZeU3iTB7cZRbxCS
	bxwr40X5Q49sUIp1V+RT/HYP/2hlg8mvDNFowCailRC3DAzven8naLs/9nWmyEow86zLMT8rtli
	RdIA3f7/CAvVKsLaUqMc+PaylkeCQ2Ek+E4BDn7SLUwp87w4p0/xJpG/CtHSo1QsTWFJJiqR2ET
	+S5i50oiILEblro0wwFqs4n4QSty/eQxko3qb49hrwbJ0J9RGSx4L2TwuNqaBrdK/INUvui47op
	te24XF3e58ys5i9T0+rkhLttS9EWGp+ss3IHbk3hCKJjSOvAPjPZi2Fq3VirveCefN7hL+40Jvp
	aNbN5Y/bSmjPrUHfyMTVhII4MBuR9FkR1/u22Kim
X-Received: by 2002:a05:7300:7c0d:b0:381:1eb7:938e with SMTP id 5a478bee46e88-389fc804f83mr3947810eec.4.1797159187302;
        Sun, 13 Dec 2026 02:53:07 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm18324693eec.0.2026.12.13.02.53.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:06 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: light: isl29018: reject negative and zero calibscale values
Date: Sun, 13 Dec 2026 10:52:45 +0000
Message-ID: <20261213105245.237804-1-vineet789thakran@gmail.com>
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

isl29018_write_raw() stores the integer and fractional parts written to
in_illuminance_calibscale in unsigned ints without checking them. A
negative value such as -1.5 (val = -1) or -0.5 (val2 = -500000) is
converted to a huge unsigned value, so isl29018_read_lux() returns a
meaningless result, and reading the attribute back shows the negative
value as if it had been accepted. A value of zero makes every lux
reading zero.

The sysfs store that the driver used before the conversion to
write_raw() rejected zero, and could not store a negative value.

Return -ERANGE for a value that is negative or zero.

Fixes: 01e57c5742fc ("staging:iio:light:isl29018: Convert some of the isl29018 driver to the new iio_chan_spec framework.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Large positive values can still overflow the 32-bit arithmetic in
    isl29018_read_lux(); that is a separate problem and this patch does not
    change it.
    
    Compile-tested only (W=1, sparse, checkpatch --strict); I don't have
    ISL29018 hardware.

 drivers/iio/light/isl29018.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/isl29018.c b/drivers/iio/light/isl29018.c
index c9349250ecaf..ea18946f9710 100644
--- a/drivers/iio/light/isl29018.c
+++ b/drivers/iio/light/isl29018.c
@@ -376,6 +376,10 @@ static int isl29018_write_raw(struct iio_dev *indio_dev,
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
 		if (chan->type == IIO_LIGHT) {
+			if (val < 0 || val2 < 0 || (val == 0 && val2 == 0)) {
+				ret = -ERANGE;
+				break;
+			}
 			chip->calibscale = val;
 			chip->ucalibscale = val2;
 			ret = 0;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

