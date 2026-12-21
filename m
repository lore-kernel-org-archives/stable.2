Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881211;
	b=k6uyY0OHVjI3tyZ2FXLovML7gEIKNT1gkxmWrXX3U7MzORLIKKc/WDefHJ12YO55kOgJ
	 YmD33xYPmjAWksZx+RNSHxc7uFn9muGV0K6cZN+vlTO8uk1g48cFP5iXfqATVUkXiWMrU
	 7f1taqfAueJID2RJXYFxuCIrrpoQF0Xig7moz5uOC43k2hdTjFKfCbec6/Af4fTgLOniR
	 DvciCQyPG+BZJrND0Si9UWKTAGXJNetbkOSUc4MUwZtmiR1Dz/1EXUaJCClnb1GnFOAC6
	 uJ9/fIKyQVUX3vQ5QsIhKaZwsylBnJo2JWUhwTAlwOejfbhBk+x/Tbap1NhOT+e0oYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
	b=OYqZSSWXqrEJ/qsUhOvQG96wwMC7ZE0fwa7IqAkfd4bGduFWr2wXGpIq0vhirQFsxCfA
	 6bXR34NrB0cB2ODi6ze3Lrd/gbdVzOhAloYHI/IBDip+ZwJAavTvdQ/KYV9EfyAZWnCG+
	 GO76DzK1KfEz0Z1Jl8vBv9ETWsodKowsxGHmDxJpJx2M8qgN6mG/fZ5kczS0ajKaTkk5R
	 ZChCmcfnu/2HjweEzpa85s3hsIXMFevx9FgmiMGc6P6OtTkMk1YMviiQPCGTGKv6/VYMZ
	 KrElzn+SoCiEkn0Ice9nql1pOv/6x/in8rS5B5tECtACBVW1gV3Sh+9GcCsFA5chauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywFKxWER;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFAF606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFAF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ywFKxWER
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso1060545e9.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881209; x=1798486009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
        b=ywFKxWER8fl10ExbuviG+z4wb/578WGPysiBEdVwxxrgDhjlrXkGY9QvjTFXzc7OpZ
         49QSHFGKon3dLPSvaj95oRsA3N+ne5FAuzJ6On2Z/ETjWEWEDZyNE+sfuoU39WwB3LRt
         05dvddNGyZ2jSc/V0Hgx4gWJXMgvhdFMpQiWb+PPsVS8AT0hLtiBtZC3RFJVqeQtFITr
         sF6hB+goty8acaONfJIAdE7GZ9G7sYb7F+p3QDGALFHZyOe+zwGuOn2dIJvjPnt68KVn
         uEyIaa5MVqAqGZwJUirlZdYZI3QrXauyMSpsaghpjowJ6pjmUCVgPaNr/98bT4CfYqdP
         YdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881209; x=1798486009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hHP4/5GlyaAkd9nKTxHsxKjUMXYtW0tjikK2DfWL7I=;
        b=Kq7qUedH/NEHfvabgLm68tPjbmp5LLtqH/57/S7eIJeusDlbXAkwJXW7OtH6VVmEMj
         MrFzlK+p0b/ThBgYwf+qNCjlobww8IcKdIe2MnUfrf5psjh1RbaEKP7doOIM/Bib3FQS
         OgpQ9ZD8iGTEHS7EmoMqoEq1OP5sz8l8b3GboMHkoxupI2jBqykTN0p3G7NKMLPyRpTn
         EaCdzvoFNZhKP31RvtvlJcvRKc/+tvduGoiOTCwhiRE2ZTeWifIW7REXkwz4lLO6Nr+2
         8VDPEwBlkRBeFqwicE9AkUQp7WEpJfUE/LN02ZSWwNZzjBEzpJQi7o88t+Z7NMnYmBG+
         lciw==
X-Forwarded-Encrypted: i=1; AL+hErFohHpZrgPlK+3Nb52+LVhqjNcvE7W1Fjr4IKpOIjJf6sF2RSsAf1rIK930UsSXxGY/HATSzeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfo9PWUqVgdL6et5ELOavnIbk00A3VwYt/FOeyIDHpgoooGF8Q
	+Em9sj1ob+lPzbmujLoohVwaDpoYQNFWb/oGBF6hMnVerEhuPjHItUm7Jr1dKC8b
X-Gm-Gg: AZFdTZc/pbsKWbu8BvSVad+jrgbVlp4AEFomll44OYn5Lrgg3ox/zpWc+rzQrrVat5Y
	9HoVblt3r3BcZ8l/NM6Ab9OoLv/uK6w4MEmFQYwpvshWTHYlsQd1/rrtDZScabZq2l3SnfcQuhP
	GPDJ98+HWQWuLU0H9vFwFEr03h5RQbS0zXWmjRx25mx2xdWZX8ecg/hxRo0ttJ8OnaRHi4Yz+AW
	dGXuRprRTRI7cWHVgw8c8RFgJXf7HZpnvyZaUFT/eMLp103WkOUHEyOYLEuwoMGzqiOeCxSqTVj
	6ehv94x1qwYr47iVU+jpyX6RjxTTCuWC/aUIEh/irs5wKy8SSYdU04k/rZtT43UK9wd+nxqShrf
	LDI60BPsaEY0SI4qBJ/NxNsosiFHYWr3U3JhWTC0GgpR1xJ21GJXDywU7+YcAA/qtCq+obiGOPj
	8VhAUfQ+jygANNeF/EAJjEw0y8NRwGlOkGLLbcX7uZENhfZ+MTNCGYJm7AhsfCJw2E6Ooy8nn1e
	cVaKiisPnG7jsC98bTp9uL3aQe5/47G+TD3Mo8BsKoQEZijBdzDVNqDE9uWUsZZsZ6qHHbGadqz
	cAfnoI3hrGJYkzVp8FZvhpyeAyh18xc4htd5gUyAUFKC1wSGwYXs3HMgmcdJSlnFBIYrUR1S8MT
	04Iq/pY5LGRmAFO0zwm1K
X-Received: by 2002:a05:600c:2908:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bdccf5c75fmr14776195e9.11.1797881209094;
        Mon, 21 Dec 2026 11:26:49 -0800 (PST)
Received: from legion.localdomain ([176.88.88.253])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm892866f8f.14.2026.12.21.11.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:48 -0800 (PST)
From: Batu Ada Tutkun <batuadatutkun@gmail.com>
To: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Batu Ada Tutkun <batuadatutkun@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] iio: imu: inv_icm42600: fix negative calibration bias conversion
Date: Mon, 21 Dec 2026 22:26:44 +0300
Message-ID: <20261221192644.1571-1-batuadatutkun@gmail.com>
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

The IIO core represents negative fixed-point values with the
sign on the integer part, or on the fractional part when the
integer part is zero.

The accelerometer and gyroscope offset write functions
unconditionally add the fractional part to the scaled integer
part, resulting in incorrect negative calibration biases.

The minimum calibration bias is also calculated using the
same incorrect sign convention.

For example, writing an accelerometer calibration bias of
-1.5 m/s^2 is interpreted as -0.5 m/s^2. Writing -10 m/s^2
is rejected despite being within the supported range, while
-10.9 m/s^2 is interpreted as -9.1 m/s^2 and incorrectly
accepted.

Writing a gyroscope calibration bias of -1 rad/s is also
incorrectly rejected.

Subtract the fractional part when the integer part is negative
and correct the calculation of the minimum calibration bias,
matching the conversion used by inv_icm45600 and the
accelerometer implementation in inv_icm42607.

Fixes: a47c1cdcb901 ("iio: imu: inv_icm42600: add accelerometer IIO device")
Fixes: a095fadb443b ("iio: imu: inv_icm42600: add gyroscope IIO device")
Cc: stable@vger.kernel.org
Signed-off-by: Batu Ada Tutkun <batuadatutkun@gmail.com>
---
Not tested on hardware.

Verified using a userspace model of the driver arithmetic and
IIO fixed-point parsing and formatting. All 4096 possible
register offsets round-trip correctly for each sensor after
the fix.

Build-tested with GCC and Clang on x86_64 and GCC on i386
with W=1. Sparse and checkpatch report no warnings.

I found the bug and wrote the fix. An AI assistant was used to
review the patch, write the userspace model and run the build
checks above.

Hardware testing by someone with an ICM-426xx device would
be appreciated.

 drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c | 8 ++++++--
 drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c  | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
index cc8c074777c..925a20c2d66 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_accel.c
@@ -802,11 +802,15 @@ static int inv_icm42600_accel_write_offset(struct inv_icm42600_state *st,
 	}
 
 	/* inv_icm42600_accel_calibbias: min - step - max in micro */
-	min = inv_icm42600_accel_calibbias[0] * 1000000L +
+	min = inv_icm42600_accel_calibbias[0] * 1000000L -
 	      inv_icm42600_accel_calibbias[1];
 	max = inv_icm42600_accel_calibbias[4] * 1000000L +
 	      inv_icm42600_accel_calibbias[5];
-	val64 = (s64)val * 1000000LL + (s64)val2;
+	val64 = (s64)val * 1000000LL;
+	if (val >= 0)
+		val64 += (s64)val2;
+	else
+		val64 -= (s64)val2;
 	if (val64 < min || val64 > max)
 		return -EINVAL;
 
diff --git a/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c b/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
index 4e20d61d897..afbee5fcf94 100644
--- a/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
+++ b/drivers/iio/imu/inv_icm42600/inv_icm42600_gyro.c
@@ -504,11 +504,15 @@ static int inv_icm42600_gyro_write_offset(struct inv_icm42600_state *st,
 	}
 
 	/* inv_icm42600_gyro_calibbias: min - step - max in nano */
-	min = (s64)inv_icm42600_gyro_calibbias[0] * 1000000000LL +
+	min = (s64)inv_icm42600_gyro_calibbias[0] * 1000000000LL -
 	      (s64)inv_icm42600_gyro_calibbias[1];
 	max = (s64)inv_icm42600_gyro_calibbias[4] * 1000000000LL +
 	      (s64)inv_icm42600_gyro_calibbias[5];
-	val64 = (s64)val * 1000000000LL + (s64)val2;
+	val64 = (s64)val * 1000000000LL;
+	if (val >= 0)
+		val64 += (s64)val2;
+	else
+		val64 -= (s64)val2;
 	if (val64 < min || val64 > max)
 		return -EINVAL;
 
-- 
2.43.0

