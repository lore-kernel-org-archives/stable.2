Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698488;
	b=T+WvLkbIZhWbWI8NauKBhidIJfI4oer2olkBuTqXL9BpFOIyuLZjfN4iOtEvylR4nZoY
	 Ku0epNnpR0b/17ygZTE0iLxoeYUBbfYEJxMGWXc2z7cHLVcTqTWAps6h7zbVQm+8qu2xh
	 J7lgM0Zx7Z9Jn0wQL+M5/UZqXm+7vUDgnw4BU8hbmkMK7uaJJGl7D4LvMfP96UHN6xXxp
	 jmwr/ZaHxI2D4hDzNWKdD1nghm8bBtX3c6HA16/ZnavVYA5bjZ9O0jFrhcOp0IrWS9zKR
	 4iz7at2uOAs3fdH3MsRwsahGHC+asvVUeP9FEzBxCJoZZvuB6V2i7k9BEVhpVZbXCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
	b=4qcFdXR+TD6KNZv8fXT7dlfNY6bQEQyckVVA9tbGi1f68xFeCV9jRSkqsJuUAcYyGOIi
	 sSI9jzBMpvaoqD6F2mQXUwZYZ4JeBZYTIionarHs6Kj/fF/06PJ1QJbz79UEVfbzkjxro
	 pyY9VLbyotL6MqHyQiOZ5LIdem5O5wj+RWEdEEL8sBwWBOWQB0sliGiV0C42lWJ9EKIfT
	 9+lcgx16407z+6yzl3HxlgHJXv+rzpoCEaXn7h70Dbf0TiYBznB5biDmo4U888kZSVFUf
	 ty5QEX7zNKUyg3JCdtP3izpdzfg9xbxojFKSYC7Ln53sBlwiGOWLxjaSpnJmR5FD/yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5YZJNSY;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 299C8606A33B
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 299C8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5YZJNSY
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso4346052eec.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698487; x=1798303287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
        b=f5YZJNSYzM5vQN3HXINXtBwTzohikI+Q0pShs2cJc8ahcQ8znNOUehL0U3njA1myTD
         mMDPWhr/IvP69I0okaXtM2of21dFrs/RBU51b8FvwYaC+Z9AD/POCNgyXEWHk2sDeloK
         gRQYgGhWwtgF4xy8EeoAaosxwZZCoIfCw0TeceOfJka6G/0ijSB4oKcZZZg4+klSVC5K
         fxb0l1Xv8Xw0dc0P9syFKhSduFYBz2tMpr4U9snFNcfyWB2Xbw2Tgmapk7hCb8Tu4oUw
         xXun0Q15R01Yr04qfRA+kUmIYfHDda0Jr3R8iRTUjLg6uRUxDezqvxXZW4CpcBjGTvey
         1Z8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698487; x=1798303287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
        b=pTMO2coAQ5vXdmkq3mAc1ixw0mONLnZLoBcsWHTT0YPjPPVDtfLKjM/9RP2Pkkh7Ym
         kgiq/fSwEFSuPDfN/Qv+9ub1e5DSqPVTRoKRiBXk2ox6obpse3CpzN4+vZhriDTAQKmc
         GDaPaIS3uO27h7RfIVGM8hc7m/iUFr8KQVNEGmL6fQqmxzJ5YcNKHuQDmPBIybpk2oKv
         baVqrWXbnDe+zDn++6AJVBk7/QfCIMRL6zowyl+tNd20upbmxhWnvdzMdo4jEqZhVkQP
         FK7yL3F/c5fUgT96wg10zrddkUqFzRt7lo23rpOO+q/xy3va9btOBrBm/GM3VaMy330s
         tgvw==
X-Forwarded-Encrypted: i=1; AL+hErGfNaHJy26bgPZH1MeyCkf/YCRGvSrt4pZX3BO7dzMt8OJmzmjRXK20SqgHvTzdD/X5dX6qdTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk1i5Zwdpt61Ra1rvxDTNIjMVWetkgNsGnplsau590UMxnrJ0q
	aZ/MWHP++jD3gMONzhxkE4ZryYNTDLLtmtfN1/xzr4xiXa+GjlkU2Be1
X-Gm-Gg: AZFdTZc+x++BIgvXwc/l2HjDl9hYRMs2J4DpmMZGucIE3L46nq2B3V7ZJ3W046qr4Sy
	NZ63mhQwW5nx/rRqwDXAMV14EJqvp22iGrDEfTakDF6I5NWHa7cmmtS2gIChZyMLdxMfZ58EM1D
	6PImcDVaBQKFYCBhJ8M7xLdQ5E1nXZV/ARC3soIlrJXoS35k0faYa9rnY4dxnKci5OWFH+eu3/D
	QVxN4zEKa1vwqffNjRjQIUHrh9oh1ym3f/eMoN5KnXfkM7omKJt3JzUaQucZDaXKhYbs/8VxPGG
	WA0WI245E9Xypf21y5qRVeT06PopdaLU+PTylVq40wJFAKM8ydliJ7Jw3VKdaQ+Ya5wFNcGrPoP
	GkYPPCrNftVdK2+ibuucSFPucV6BPHCUDNsFNqS0+sRzZ97PsVbbLVPc7HW9um6tIkg3U3hzMlC
	cXTxIgTNo6RH0PplLpkqcI+PKEi7V7s91QCsTwF+SP2cpSQIOi4WfH/hwiHRPmTblIdDGmcp9q3
	q53sTMmNBcsfGHDqQrt2iPybnl49dIYgCZiA4wNUA4lFrjrIyolCG3J9l9Qz6xcW/X5kak4ijBJ
	i840ly5C533Su1srAwIVuhcnVhNFGKd9wGn4KQtRfymqrY9IrdmYqtTnTlKXeg==
X-Received: by 2002:a05:7300:b58a:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a99ff46a9mr3011074eec.2.1797698487132;
        Sat, 19 Dec 2026 08:41:27 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7425015eec.20.2026.12.19.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:41:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: adc: ad7124: reject a zero scale value
Date: Sat, 19 Dec 2026 16:40:53 +0000
Message-ID: <20261219164054.155340-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219164054.155340-1-vineet789thakran@gmail.com>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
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

Writing 0 or 0.0 to in_voltageX_scale reaches ad7124_write_raw() as
val = 0, val2 = 0. The IIO_CHAN_INFO_SCALE case only checks val, then
divides by val2 to compute the gain, so the write divides by zero. A
negative val2 is not rejected either.

A scale is only meaningful when it is positive. Reject val2 <= 0; val
is already required to be 0. The ad7780 driver, which computes its gain
the same way, already rejects val2 == 0.

Fixes: b3af341bbd96 ("iio: adc: Add ad7124 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Testing: there is no AD7124 here, so I ran the real driver in QEMU (arm64,
    KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that emulates the
    registers the driver uses during probe. Writes go through sysfs ->
    iio_write_channel_info -> ad7124_write_raw.
    
      write to in_voltage0-voltage1_scale   before                       after
      0                                     UBSAN: division by zero,     -EINVAL
                                            ad7124.c:879, write accepted
      0.0                                   accepted                     -EINVAL
      -0.000100                             accepted                     -EINVAL
      0.000598                              accepted                     accepted
    
    (UBSAN reports each location once per boot, so only the first bad write shows
    a report on the unpatched kernel; the others execute the same division.)
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware. The fake controller is a test
    harness and is not part of this series.

 drivers/iio/adc/ad7124.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index c2c1662bd10df..f4c2119a5f6cb 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -866,7 +866,7 @@ static int ad7124_write_raw(struct iio_dev *indio_dev,
 
 		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		if (val != 0)
+		if (val != 0 || val2 <= 0)
 			return -EINVAL;
 
 		if (st->channels[chan->address].cfg.bipolar)
-- 
2.43.0

