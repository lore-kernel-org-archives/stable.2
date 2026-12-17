Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530430;
	b=hPLPaJJ0N7jk9rqyIeMyJ3bX1auHhb92SIXnRou9dVDtuoQpCliqx/GwehwgDxlG1g4p
	 kPOpA2kSBzZIzZuEC1jV6Gues0xUdNzCXwqcvsKeXE4TA4q2oYJPXjsgd8Pxxh6TWDCKz
	 GsLh2hl27KEAig9bq9Ta7sovEPEy0YVX/va0tFVLxBx9eYFOsFeud88BUVK8su4yyIxta
	 LFgGov2NQF8GK+YkkYrE0JauZJYB6HG+7QfFs9JgPVTlJKDDEOBylv07gTWbpRxUU2JqN
	 yXz5Sh4OuH08UvAe0aGhQD6U5bihvONneAKYJiT9rnCUegmvHuKq1NF89yrdkhexnQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
	b=QWup9/2n63Vws3hTrl5F1LDWBggCiIb2GgWuUjSd0vgk7PObfqXeNW0T+1NcpUa9klLz
	 ICUyGskf3PsIYU5aiaA30P2MnFaujyouIoaKmkzRSb6FCUWg6AmFMkx6RSI6XlW1zn4yr
	 h+ydoTstpmo7Kyckj433Ty4Wrxj/oVH2maAeGNVdjs+OiB3mNbUa6gt7c/6jjIRS4KNUX
	 b+ibxXsFYYAZSVB5C6mkcMOIVQm63c6KqnHolF+KL7gCYH8WCjtXu/GchG3UDtJb/3q46
	 KGo7hfIHokE29NM6p1Wfxa7tZyxiWF9B2GBZMql+2Xl+HN1BUWv489UNR5qrp7dxK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke7vFacd;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02C4606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F02C4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ke7vFacd
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1021566a91.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530429; x=1798135229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
        b=ke7vFacd+fW/wapn2ychAGNBWURRbZ+U3i41LpojPJcqeQr6x9/Ou7nM2wmtdFRXcL
         MGMK13TiiyC3HuAPQf3vs829gvCSE8uFqY/EDXKhXBYfILzLvWWcETwKGuMi/TYnfe2o
         FZ/gEZaYHtmIVRsguBjNXLPeAyienySUzUIEcY/j20iavUWK2rMdAeLONGwrrz/UTon7
         YgQEHtStg4kjk2U9cybtdI9fEkxznVIvDFUaSRljDAypxjyOQ59WpjHhv4J+qUwlxyoS
         yYr6MTBX2SW4YvXpEVuEPivAOF2Ih1f2y0/BU9N3XWghd2bum+oXhGqdcW/BmQ8fP65Z
         bnpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530429; x=1798135229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+qY+2biIJdfsPKBTcDImYJNhGEzyab6gpcs1WXsi7Y=;
        b=yGKBVYfMbBDueFiDw5j7XT4iGWtakA9YsmnEKKX7THG5dCUR+I0uEP+HJ6GHfuXEOA
         5tebLnf4Ofj6YLAnhRtJoF2HpmuEylXiF18r9zHNjVw7MUefNoeE/GU17423cqAWpbYx
         cwj35HKiKAfb34HzNZn0TKJSZ0uAr7TnrQSNqsbWyfJYsIXttPZn7Lp5Ov3X7/Ct+ZDT
         AeUZ1r0UDG5IvmLsLQJgksJ0pv3Zl5j2ijJN7Slgk0AQoUBbUdm0atk+vNzWxVYUB9vo
         qfriHnq/6y+4jYIn2K+GNOnRhjo11xiIMPBYkxVNmKcC2Ca8X7A25XzbuKsEcCQWbnCd
         0Dfw==
X-Forwarded-Encrypted: i=1; AL+hErHNY3VpHyIdrtYOfRjgxKYXgB5leZjRrbWvzVaFfTVbfC5Moezy85SD6VLAKUfl7cqcVasRhq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEVVPMPtVTZmJ7VCvDZlayJQOvGsX8N6YWZiQh8Ygb+Atr1Xzh
	1ljY0u5aGJ5oymI+if83mqWqcdhaDuunHUKjVqFZ1IwAgjaJHoUvxudX
X-Gm-Gg: AZFdTZe+sIDclG4pInkxxHVOaKKaXJeQvcXcO9vaGGpnMxjsqW50JkV0J78tSaD8X2P
	B1Bg3ate1RVX9dCWKIZicirNM1S44RinXlEvM9l+8w16Vv7iUU7j2/YGe83q6+qeOCP4YGYKXXL
	lSq3N5wVXh8zKzLz8m4w6nZrDza3gyb05eJ5pWs3crXg7oGvAEr46Rjimznu9u6bVbOD0UU4RvW
	YNKvpdcDzca3ibiJoo9kiwYtvzEtdGxDd/F1u9QLqWBpewqJMdccuxWu1qpxSc0OC+YMWnTKIij
	3BhMh+ElCQc9HmoMcOOJKM9zWAFat1uPqbz5YfVdgyWQiWqmVPGDbDwGbLnKadM01nxkTV1j9tU
	rRPN4x/koy3fKXzIdJq6pmVvnE4OUumAuXLA6yyfZ7IMDS+RQWO29xWcPGF/lRB8O8DnXfGyi3m
	AnEb9WrMQ23srfdBPfUahO45TB+IH+WsjFmYPncape3irjxfMdOtYaOaHwQfCpjPALXRWFnttkX
	WNsWTZIKmBomNRUrRRNsLNsioPOOmWxa+PPldG7TtnRPitksW8bPpHStPBJHbJbmwjtkYQyhWGC
	zCsjW6QBarN7dpwp2dgw3tYXyq+YAU1ikCjg1rgaVEirnr82iPoMTvYkICTnEBaLDyRyrvq1CTl
	4SHmbut4=
X-Received: by 2002:a17:90b:5251:b0:3ac:b2e6:317d with SMTP id 98e67ed59e1d1-3b96fe7d1d1mr1849251a91.35.1797530428991;
        Thu, 17 Dec 2026 10:00:28 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm17164448a91.17.2026.12.17.10.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:28 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Alisa-Dariana Roman <alisa.roman@analog.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] iio: adc: ad7192: reject sampling frequencies the divider cannot represent
Date: Thu, 17 Dec 2026 18:00:20 +0000
Message-ID: <20261217180020.486449-1-vineet789thakran@gmail.com>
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

__ad7192_write_raw() computes the divider for sampling_frequency as

	div = st->fclk / (val * ad7192_get_f_order(st) * 1024);

with val a user supplied int. The product is an int, so a large val makes
it wrap. For f_order 1, writing 4194304 wraps it to exactly 0 and the
division by zero oopses; f_order 4 does the same for 1048576. A wrapped
product that lands in a valid range makes the driver accept a bogus
frequency instead, for example 4199104 or -4189504 both select a divider
of 1. Negative values were never rejected either, only 0 was.

A divider of at least 1 needs val * f_order * 1024 <= fclk, so any val
above fclk / 1024 is invalid anyway. Reject val <= 0 and val > fclk / 1024
before multiplying. f_order is at most 19, so the product then stays far
below INT_MAX and every value that was accepted before without overflow
gives the same divider as before.

Fixes: a13e831fcaa7 ("staging: iio: ad7192: implement IIO_CHAN_INFO_SAMP_FREQ")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Compile-tested only (arm64, W=1, no warnings). There is no AD7192 model for
    QEMU, so the driver itself was not run. The divider arithmetic was checked in a
    userspace program that uses the driver's types (int val, u32 fclk, int f_order,
    wrapping signed arithmetic) and runs the old and the new expression for every
    int val and every f_order the driver can return (1, 3, 4, 5, 10, 11, 18, 19), for
    fclk = 4915200 (internal clock) and 2457600 / 5120000 (external clock limits):
    
      old: 13304 inputs divide by zero per fclk, e.g. val=4194304 at f_order 1 and
           val=1048576 at f_order 4; 19.6M to 40.9M overflowed or negative inputs
           accepted as a valid divider, e.g. val=4199104 and val=-4189504
      new: no input differs from the old result when val * f_order * 1024 does not
           overflow (4995 / 9988 / 10404 accepted values identical), and no
           overflowing or negative input is accepted
    
    The user-visible write path (sysfs -> iio_write_channel_info -> write_raw) was
    not exercised.

 drivers/iio/adc/ad7192.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7192.c b/drivers/iio/adc/ad7192.c
index 5aa540c10b5f2..db97fcdc8b3d0 100644
--- a/drivers/iio/adc/ad7192.c
+++ b/drivers/iio/adc/ad7192.c
@@ -983,7 +983,12 @@ static int __ad7192_write_raw(struct iio_dev *indio_dev,
 		}
 		return -EINVAL;
 	case IIO_CHAN_INFO_SAMP_FREQ:
-		if (!val)
+		/*
+		 * A divider of at least 1 needs val * f_order * 1024 <= fclk,
+		 * so a larger val is invalid. Reject it before multiplying,
+		 * because the product can wrap to 0 or to a valid-looking value.
+		 */
+		if (val <= 0 || val > st->fclk / 1024)
 			return -EINVAL;
 
 		div = st->fclk / (val * ad7192_get_f_order(st) * 1024);
-- 
2.43.0

