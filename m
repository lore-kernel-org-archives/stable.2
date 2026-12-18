Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589089;
	b=MwqH4yaAm2ZLgVDs+7olMSATur5oi/bPntOpP0k52oqwyr9aEy7BdLodMME4ulVGnPLk
	 pSl3Kf4RPmqoscG6Hd4iD6EgUBerxBqRLqt+GDOZUm8tVWOr+EVKgW/pzW0UwnV166yUD
	 jc9P69djHytapo68NPVnuLPlO4AXyIsQWL0KxVtZ1RwDC7jyFbOZomBn+ubuGy72t5RQj
	 QDAEkXybmKBA3hpJeEbpMHxCnsyaS4dnQwc55CILg8AqDZGjGbLCsThNX2j3k6MhZqBtI
	 TBuj7gDJ2V0bt3mLp9Ct4khz8/cs+1cNRUoa9k48+AzpimVsdV/jjX3kDeJ+96gCSQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
	b=PeScTjHbPeVxQ3jgX0F/18a5EETCHcBNER6eU8ueAyT/qYkU4EPTKG0bui04xCUjTumA
	 v2b7HzwNcmfWHG0XTKHt43KibC8MtsC7DfJLt8Qshk3CviQmaG03Qlf81DmQAklzRTD51
	 4JX07tWsZgP1hLjOy/AMoiCKeduhX/cQa59ykpjX4S4RKWT5deJ/BWkE/J6jxVjLj3e8g
	 SsC9Ldm/4ICRBgDhCkCRfVxV0RPIdtwvzNt629aIaTl8y/a4tZqhEnCtihtF4l3TLsD7q
	 ZRsRgfdibZOGc8B/CfBeyfi4qRuVtP5UMveMe2Kirjqdkbuf+Bk44gcHIYnhloclQuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKjkFCAd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC03606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC03606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKjkFCAd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1417314f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589087; x=1798193887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
        b=LKjkFCAdgPwjeqVWQ27giqjvFsVPRtobwcdzY6gY3QPDiMCLdP0V1x5WwjR+rgr6mt
         MBkGmcWWB60TKwH0EzPhU+rYsXhyOWKhxEW/TSXAQdx4VDNZ3cEtQmMZLKSNNtKNPvo7
         nYi2PltJKTW2+tm9nGWaxpj38E+Lxl0aBTMcc5OM7PMDUGSKhs1tPIiswfezjnkUCyWQ
         qyLlHilPHsVb6api6qzpeWMePlHle0jlh1R70bdXMAAlXuEv+DjT5Ta99jlZ6JgI851W
         tcLsX7H0sC05vqz0+tUF2mUiSMxma16ZmW5NVrWLFpYtTqDFQKEHFx//4ggisrCTkglZ
         lwlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589087; x=1798193887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zIRBQ4YthF/Ib5/ZusS4iNtspaD8P6Q7GuurGPQlylE=;
        b=tAYxIe1AqSBCZqzphxqQj3QaiCBN9Ty9bhGkoXFUSxc91/GP6SS4yKLGFbq99CHicV
         Coeub89WIJSJ1YJvTQuf6WGC4kcsEphaNPPSTlilnzXRD1frQZJqflmcvFCvBMJXibvB
         I6toG5CIjt2a9GVpyyPEjaTCvmd/no6dakCxyUwJK3UK93dv95fX+SgRhCCgg6Aj7Yxf
         IXbwoS0dm73/guvnsud7rjvHZ/sDlzrAxPFbad3idWwzQHipBir8Ixf12/qOEeMhARCF
         sS/5nb9dC7+lcOJXcDeNC/CgbstVBaQSX7h9JWmCafPUns+MUuPeBWVvA3OmG8xU37mD
         sZ6A==
X-Forwarded-Encrypted: i=1; AL+hErEuS/DUA5UfI4ck6IdX2lRFuBJH+vnTastRnSLgoP8UPPe2zx+zW4BMvNlk26mlFcvKhiocL/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoPXEX5/0oLY8H+KV8wsOyymzRSFKqyqmeozJwn+hu+4dASOxc
	bCX4PDjGXDvGrMYZ/2aXji2rHL9gRYVbF1sf+on3D3IW2+St4pTpsZ5Y
X-Gm-Gg: AZFdTZcHfp6unEQUDlcmgBCtb+w+bFy6apsCQMTsonXS+mnmCAS59DobFM+Kwp7ghGz
	chSbo9BXE7gZxLnWT+GqnYg1e1pDr+ja5+PU5JYn/cgTkMFToENZIpuEtnPQijR2q5cQ5rAyex9
	ojl7Z54lUrWugviV/gIhndph8N4+npldM8NYg9VokPiWoSjSqALfKydpocl05qxQmogy1Tmhjw9
	dkYgy6RVJ5PFQrNvVV+WC3tDSiHjSO0+hL5Y5IwE7jnVaLQE3wN1PfWFyU3Wh0lrn5/JDAygKfg
	9cQ5p6XQ8RtnjBKQW1nB/gBAZMT5tWOpO/AKWJgnMtNwPLzW/Bp2wl5JF7f8kHFs+sMEJicpCgG
	+KkgmUj9DUoFnJEHbBoc5IrLSzkF8XLf8rjEdBfUjj3qSa2e6Yx7TTB291FCRudiHMNNLX6+FiA
	dw+QPUggAMxZK3FRwRnuQ0EWXIpzGJhat1he40ZyNhY6MXHE00Tj4DDGimsCD0ATXI8M0N7p0Rz
	66YG86b9X1mr3GVsVXSAwQ83hR6OYV5pEGKCoH9JsPnD0exBBJ5oS3LSsUfnyaVT2F+8Jw6qtuj
	HW/pXM6h4SLIMt/2EgF2kkhkmqao2KolOuDyGD21JDRwcvDOaRcglo06sjRpRDJr53NhAjqMArh
	6w3sQZNpGShEICa0o5VHe
X-Received: by 2002:a05:6000:26c9:b0:4e5:3ff8:83fd with SMTP id ffacd0b85a97d-4ec1fa54b8fmr7781456f8f.28.1797589086980;
        Fri, 18 Dec 2026 02:18:06 -0800 (PST)
Received: from legion.localdomain ([176.88.88.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb7a0f44a1sm13227629f8f.16.2026.12.18.02.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:18:06 -0800 (PST)
From: Batu Ada Tutkun <batuadatutkun@gmail.com>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Batu Ada Tutkun <batuadatutkun@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
Date: Fri, 18 Dec 2026 13:17:59 +0300
Message-ID: <20261218101759.13255-1-batuadatutkun@gmail.com>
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

The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()
but does not select IIO_KFIFO_BUF in Kconfig. This results in
an undefined reference when IIO_KFIFO_BUF is disabled, or built
as a module while the driver is built-in.

Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to
satisfy the dependency for both I2C and SPI.

Fixes: 7f85e42a6c54 ("iio: imu: inv_icm42600: add buffer support in iio devices")
Cc: stable@vger.kernel.org
Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>
---
An LLM was used to find the missing select and run the build tests.

Build-tested on x86_64, with I2C and SPI, each built-in and as a
module. All four builds failed before the fix and pass with it.

No runtime or hardware testing was done.

 drivers/iio/imu/inv_icm42600/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/imu/inv_icm42600/Kconfig b/drivers/iio/imu/inv_icm42600/Kconfig
index f56b0816cc4..c7e4fce939e 100644
--- a/drivers/iio/imu/inv_icm42600/Kconfig
+++ b/drivers/iio/imu/inv_icm42600/Kconfig
@@ -3,6 +3,7 @@
 config INV_ICM42600
 	tristate
 	select IIO_BUFFER
+	select IIO_KFIFO_BUF
 	select IIO_INV_SENSORS_TIMESTAMP
 
 config INV_ICM42600_I2C

base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
-- 
2.43.0

