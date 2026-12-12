Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069865;
	b=Zb5ggDq4dwYUYFsqj8InDjJGc6ntussRYL5KrwRe1HkjXL0jMEBclpcjFeyRKJWRuG9i
	 OpWDdKd4Y57kwQth4RYV1Pj9+XK4cw15sLRYTLUrKUGr3dyEx09DMOEUTGtzAp7FG6xmU
	 Y/1AFtEOzKgWCTEffKJ2mF8oQoRfdNmyUMMGCxfipP+zdYa2GDPksj70tFZJlBceF3vhL
	 xQ2lkp82zrmiRV6500uC+fcqoFwsPyHG0tcqr+E0JDOkMuxfdg+2L/IZj14EOuV89wWow
	 8kaLHVU7ZnvPu7yyu4W0GE+oWwUwWG1FPkyRj8NtEthY4Lkd/az8RbZPJeCZAVtwTLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
	b=kBdQh0jPd9lotJCPbSO8l/F/na5lAYxkVOaSg83Fi3fvOtYb6FU2yTpj7zAseX6J9iNk
	 uW4FGHEEE5yYpNfyWW2i94Kfi/QwS4JJ5Ls0DUcLgTLCLK/es/lyF+vZJXze+P1vMLehM
	 sHmrt8EqSbc0h2MAUWTbtMYczjcQbw55+8pv8i4u5laftNjl1f18M+e0Xx03yC9WTg0ky
	 TSVP6s5CVh8XYDGgYnhRdfPkZAc3Tl0LvWfwlsbimSZbg/WU7hVEs9Fg0T4SYr+7qyINq
	 gBVwYD00Iitt3+I1eLEKG1AAmkE7f5j/XD6ml6Z9PAZbrtVSxkaxoheJns0brTMypDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgmpbMlK;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37739606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37739606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgmpbMlK
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3693380c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069864; x=1797674664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
        b=VgmpbMlKTdUg48jNnUuBVJGUCaJ7NuWrUY0cbGuHLiRsh4qM2t4K40svfW20Xr3ytV
         /q2/ZxolNumlPTp1Vs6LJXlLpsEvPgiyFPsY7vqrEGMSNwExZW0qcWibGhZrQI8TrKU8
         CEfsDk4Ar4XAr1yzICeGd3jgyDaKGT8S6VxEOMXZrn7VDTPGQfJT9+XGWgD8Ghqu98jp
         hesBlANiobtTh7Tld93cc688mOY5e7LXMaQWm2fGDuVJS/cRfnyrfGITvN7T1M7Btj5o
         TZWhDuB1ZsHNxaDgR3IEp6bGF+1an25otsTV0GqnnUT/0jJIUxcYR2mHhN/AdNXv1dkV
         H+ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069864; x=1797674664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DqH9wOA6F/JNZiMPWCwE7ZoM9VFRLMGORHNDHbr4C3Y=;
        b=RyOHi+ycoM1umZr3f7grEpzp53WvNzJ/aV7OmKNbZD2tOFANbsCtUgWmxFKQ57n4x3
         wawpkaZXG1SvDnobOx6n5fBkaRa+c+kkIOhfV2OhsxzrY9zzOD0nR6GYaQcCgiBAjmpJ
         uYh5CvrpJug8O58piOefuHqwypKBc1CLxQmB2HxWqLrHvC2jDjy1jfitffL8qGqS7hqJ
         nN2jeFI7ZqJOKBJdpzJ1kQpfJA9QBvqTDzAqKDHxdOqPvhhChc/Izbp4om4MWK5YcnQK
         Lhu3jNugUKk+TnXgI/PY8DVa57Kbt/La/6lAl9gUpLFDRBEgEcVdaEh7XOr4p2SrPhSp
         JZgQ==
X-Forwarded-Encrypted: i=1; AL+hErGyKxen8fBVfQo7uFa6g+4tdkN+gGn9bjeCiNmw/LGPsV/CNVrejB9zRIEVHFdCAVtyJ2swFts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgSS7GVknYyEE9indLC/7r+sIO/HJs5YQZR1GmfRkHCLnqYBdX
	pVBuGzi3ZN038RCmi2f7ymwm9bUUu8pigwhWB+MA0CBpw3NH6B58A9ta
X-Gm-Gg: AZFdTZd8ovOBqQjnH4xe+MrwQ2R/pV3UK8bVGsVIhiSWDqo0lbmCZUNMoX74o+scfbB
	fOPP1N4vejpiUB7M6TmZ/m0BIaZXcKjQZ3fR36Pz9G3fvIockSJW+9VYPQBiqO5lzDWbidG2U/v
	nQ5QbdZx/PEfJuDVcT+OfdlJnBsemqY7UePBvVwf+Kx0K206vOYEpu9UzIBqI5durch3GTByuzg
	+NULHxP4XJQc4xes0QOGdyMoRUdh48Du14uxXW6lHgZsFh6QlgukcLrBMl4tpcrQ/qnub7W0bvg
	G2m7270DXHlUOVJnWY8HFreQeP0owfCZLMnQvRF3iMsFYblXNqgOeyt9WUchKDlJzj5NCNSFtWA
	OE2B2zjSUpFHkiMBktA3Vz97C8CnFWHvhDTzBoKMZubFnAPD0/i99wEnQZqgfkVrWJjA9z0QYl/
	7pnTfYTNlqUPCh3yY5f8GGbkk2zBE6aCXZcEPVWn88AzaT8NVsC8PDcauaFviRP4qv9YYSS552g
	ix/vufQfHjfgV0Tm7cHd869YJ/VN6vv4mubXc/yRWLlNZcLMpXDmFOOK7cfD4BEa6eqUh8KdC5E
	kY5/UEQt8nayKphvD3n7zY0wJa/nM6t0F8K0aTsD
X-Received: by 2002:a05:7300:5410:b0:386:a1ae:6762 with SMTP id 5a478bee46e88-389f63fc98emr1506566eec.36.1797069864263;
        Sat, 12 Dec 2026 02:04:24 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm5513496eec.23.2026.12.12.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:23 -0800 (PST)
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
Subject: [PATCH v3 3/3] iio: light: cm3232: reject invalid calibscale values
Date: Sat, 12 Dec 2026 10:02:52 +0000
Message-ID: <20261212100252.119056-4-vineet789thakran@gmail.com>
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

cm3232_write_raw() stores any value written to in_illuminance_calibscale
and ignores the fractional part. A value of zero makes every lux reading
zero. A negative value is converted to a large u64 when cm3232_get_lux()
multiplies by it, so every non-zero reading is clamped to 0xffff. A
fractional value such as 1.5 is silently truncated.

Return -EINVAL for a value with a fractional part, which the driver
does not support, and -ERANGE for a value that is zero or negative. No
upper bound is needed: the largest product in cm3232_get_lux(), with the
shortest integration time, a full-scale ALS count and INT_MAX as
calibscale, still fits in a u64.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 740385480229..f3703c8d4e63 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -270,6 +270,10 @@ static int cm3232_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBSCALE:
+		if (val2 != 0)
+			return -EINVAL;
+		if (val < 0 || val == 0)
+			return -ERANGE;
 		chip->calibscale = val;
 		return 0;
 	case IIO_CHAN_INFO_INT_TIME:
-- 
2.43.0

