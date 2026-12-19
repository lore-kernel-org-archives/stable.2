Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687990;
	b=J9czrTi2UiWSPPyS9QH1slzjgGoAHBLh+XKD8VlavGwxjQTMxGOeqV8PnJK2NvAqqfxK
	 lkstAsVhnfLlj6LXCckZa5jopyY/BjA6aURkjuCtfVyG0cdlR3mtCeM3zaAkHGq77bXeO
	 TXFy57B8czmOpojnE0qDY8ImDsBU7Q47OJt1/KwvqW+KhJNDoKRhiOg3vyzOVJWIoRFtT
	 Xz5hjJcICCIzBIiUaTA0UY43PuW3sFkd7+N6PtwckyGmIKm2WwYqyonnfxBYgOU2rrSyw
	 E7slyr2yvJ50CwIzSDGMn0q43WODIIb4g6Scn8f5bhBaLovevJxpuGSuqP0TWVHloww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
	b=nYyIKUO9vacxNrxMfvwt4m5Ohpz1ExfS6fqbzHu728XNaI4sqW8VPSkmK95Lu/ZPuc/j
	 OnVE925HGqx+QdMyg8TQm3e7PQiCYvWmYsfMpYN9Qj7rk2AwarE2e9EWnin6RT4b0YaRL
	 ZCnpC5EtQbhyRw4rudk3JjIGlfYafEsLhBOYOBT/0DJJF+aIbgZM4eVlHQ3GoGBnarA2C
	 lktvtYDjswfJFCYCmL+jVuMnwdyzVMDYn4uwEjMl2XqdFDMpGu5I35VK5qxZX/7cPIS3d
	 UrYbymj6mY4nR8hOcc9w3hhgOy51bzKz1MbUDwTqZATHgraZ7phdAt1pRO2L2XEaGKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toFUAE5R;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95639606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95639606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=toFUAE5R
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387504e3f72so239385eec.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687989; x=1798292789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
        b=toFUAE5Ruis5Z3sxWBAYpHJg+8mlS+wh2f8ryIn2BR08z5EcUWY4zdOwXgMxgjdpPm
         MCjpK3eFETJUklLJ7ZUoxqs/F5+ljiZiGQCERanDdoWa7/IyCFHhyp+ZX7mXYkTkSA09
         yYzxE29O6DG6+259YimWUCxJ8/sDFM/W4rB6GmEhWbdNlKXGBb68xY+toEx5MnbT3AiY
         NeL55OzkwSnB4zTBMjY+SeXxou0Te7rrtcIFDZF9ntmIF1H4GKhVOlX1QUOkWsrD8q7d
         9j2MTtGmxkl+r+7S0MSVn5Avte2WAlCldGHzcsLjqsg9/9abazVz7jn9aAbo3Nt0g9I+
         njQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687989; x=1798292789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnRc1ZYqF0yP+CxV5iso/GBcAAKKxYKiBm8owxqNRAs=;
        b=Qdd9FFkO1oqgh3k0a4YwGkwafBUFP3BelZ8GcKcG9mNo5eYHh1D0czF5bjZ/S3jdPh
         jwW/P6Jx+7c4dDXcfuT7IYk9RO5qGMQ5oWDR5fDkU8Sh3Q5SZfBRjsW07uqPO/Hx6vRL
         WXrypfbpBBZdNoJrLjz2Rf153H6KEsf/sxObBOEg381/Wa/Ml9O33AJdMUVvMn6gn7sb
         f/lmOBIctlw1KJY0tyKgPHWN0vx82uywsYZKAEqdxUff46/6s/Vesc/ZPU5E8b7jjIEd
         YxWbNsSqgB6MBH99PUxMSwjXICxNLK0kqP4jCmEsll6iWGG1pkNQPWfR+Q0qbl8MBd67
         TWBA==
X-Gm-Message-State: AB4q+uGcKct3p/SVnVxau1vT1uQqxn9qURFAER5nP0WQBQ/yYKMyMpd1
	BHJ/OmBEa+DIHwtYoQtNkxfuFOGyy5eypl9Rq+FpwDCOzDFnhLp+PNwLzEcn6WwQ
X-Gm-Gg: AZFdTZfi2XQIVfEnDSZYy0u0RafI0hAxFTk0oKbKt46MId38nbfyn//zAsi8N3V7+V8
	UssOJZGEaHJ2otL4Qi8ePzZI0L8hD0TDfehKGJv8PiOR1rr2e7GTLbIPjoLzkLC//oQQpo/T7go
	0mIiuPesLcVOEM5cnzNfXpjgDzOX6RRDnfkwQD+WG5Snalu3ff0QIpc36oGjwUfzvpsPKzrxvFQ
	SsC+an7ioBFL9FkjIAXEcde6EIJye71lnXlMsKYw4MW9NrZM9j4RNQ2a6/Kxl6EXGvalrzHRsUx
	f5AgO+JHRTOcHuSTt0QfSQ2NpnUd8mE7zBYnXDEFZgTJQErXeqbXACpYbRM4F2zW4vd4eIGII6U
	lgX2kd+JEG12e/qLsvFAXJ84FD/9HwtumAIxnq6e2RnDEO9hvuW0A8dvVMkZZkL/7ql8eOSE8W2
	z0oMd+TufbC/Vgu8re44RCCF36OGfaWyoZQ5AgYj6FJ6Qt6KUAESJqb5roYTuRNBzsjwpibpRxD
	qtM0dL87Kv6oDy1t61YGJpqqmJLgasr4fE9m+nqbbyEjx/WCRaZLOhxK4wkfpeIhOFF86ss2zvs
	FFSbZZf9GYgqCQxMyfCwDO9xrVDhwQNUvcoNRXcDBp5ODKLhLFe8yF2GLzNPzTFEKk2w0Jl0Ndg
	tdQFkGCKlbXJ6nSUHFS6E6EPU1i08ZE1dK/cvCos/2995nvI+ojtYsOJB7alSw8L5qER6OpGQ4V
	fEIMiWH7ZNiCIF1FkAJWtcRY2sTkOMaPoYmUxrLbStm9gPnCQKhE4ISg==
X-Received: by 2002:a05:693c:238b:20b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38a99f801d4mr2423653eec.1.1797687988480;
        Sat, 19 Dec 2026 05:46:28 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:18:e4e8:2009:ffd1:b823:f86f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a392856sm5986686eec.23.2026.12.19.05.46.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:46:28 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: stable@vger.kernel.org
Cc: Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18.y] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Sat, 19 Dec 2026 19:16:10 +0530
Message-ID: <20261219134610.71110-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <2026121938-postcard-snout-df9a@gregkh>
References: <2026121938-postcard-snout-df9a@gregkh>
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

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202751.72157-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
(cherry picked from commit da769950efffad05ea688190a8c9ac920067bb53)
[ Ayush: fan_show() does not take update_lock in this tree, context adjusted ]
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---

Notes:
    The conflict is only context: these trees don't have 9eb4fb93069a
    ("hwmon: (adm1029) Add locking to avoid TOCTOU"). The fix is the same.
    
    fan_show() in 6.6.y, 6.12.y and 6.18.y is the same as in v6.8, where I
    tested this exact change. I have not built it on the stable trees.

 drivers/hwmon/adm1029.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 761c13092488..b85177d0b5e8 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,15 +169,17 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	return sprintf(buf, "%d\n", val);
 }
-- 
2.55.0

