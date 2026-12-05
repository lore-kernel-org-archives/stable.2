Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433878;
	b=JZKuUVMmzuK/nJfekY1dgPv8QWy3G3SO7qu12mjjoWwxuscQ5icx2GPJE9wZFBxjARzd
	 Yeh+CvpnbH3zGMiamDQBV0CTYQhuv98H04HkczKbHo5a/V16CsAGzxk2luQvTpszmLEDR
	 AhZ4MV+Ney5c0lNrRc0vedIwmkka8plD0ikxT/uK6ZcsVkL0ttcrlKIstq/8EgOufORFo
	 xjNOSBVhg7zVfx7jpi7xnUJ/g/jzQbqAR5PpDnOAwB1/g4ayNubxJ8WTIMaOWpljt3YCj
	 R3ovO51I07uiR7z7RtwzwsTG7Bm7u9P3NK0N2V0AljsV+gJTPhkT9XNBjKVbA2uB5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433878;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5xq2ZxLkt5mIn6RcLB+cdNJwP5Pjj/2r8RDJtSwhpsI=;
	b=IiiO/TdnAhaS+2rMvVXmxlwZe48qSq/wp4+qyw2Hyj97LKM01RmWn/Pb4onT13tFO12V
	 WJMHVR41m5EDEk5fGCaZBy0XfPJ7va4RlJVTbBf1ROKh8uVByGKPUYMttBidmKrWFII0a
	 B+RziJT+b/fsQ/ZTsL9ajzJgdIXwYngBQTLRycVtW0Qn42anHlwv5OtKSmKhSbZuNxsB3
	 BGJkQdh7rh3Kvujo78/G3chsX0WXI7EhmAYQYf/B5DMMFqdJ/XlUM5QYEZsc4VuHYIqjA
	 UIzwOg88jEV2556V+XD0nvOIWCeCcxxtxcTbKqe1Vfgb+DTVZNnnvoYRq2MURPA8VQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UTYc49yR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04AF606A32C;
	Sat,  5 Dec 2026 01:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UTYc49yR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5x
	q2ZxLkt5mIn6RcLB+cdNJwP5Pjj/2r8RDJtSwhpsI=; b=UTYc49yRh5OlcP5F/0
	Pa39bouiSP4kSgi1jfexjUvo1yt53Js+bQDFx/7/nraOj3fer6wNFGsJZ1QuUMYq
	S1SuDhQh//6IoTMt0NegJoudSCWKTW042/JQgiF3EKwFeCLJT8JUkXD6Mj0dJ4nD
	QGa/qS/gIdT3qUrm9vi9Hbcxg=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgD3nxXBZxNri5eNJQ--.12598S2;
	Sat, 05 Dec 2026 09:24:18 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] hwmon: (emc2305) fix division by zero for a small tach reading
Date: Sat,  5 Dec 2026 09:24:16 +0800
Message-ID: <20261205012416.100-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:PSgvCgD3nxXBZxNri5eNJQ--.12598S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWrZFW5tF4kKF4xuFyUZFb_yoW8Gr45pw
	s8uFWUAF18Kr4jgFZrKw1kZF98XFsagry7CF9rAa4F9FW5JaySgryUCa4Yvr1kCr1Sgr42
	vrZrG34DCan7JFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pieT5PUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QKp52sTZ8LGOgAA3A

emc2305_show_fan() guards the raw 16-bit tach register value with
`if (ret <= 0)`, then shifts it right by EMC2305_TACH_REGS_UNUSE_BITS (3)
before dividing:

	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
	ret = EMC2305_RPM_FACTOR / ret;

A tach register value of 1..7 survives the first check but becomes 0
after the shift, so the division is a divide by zero.  The register value
comes from the fan controller (the driver never writes it); reading the
read-only fan1_input attribute of a faulty or emulated controller that
reports 1..7 therefore crashes the kernel.  Userspace only triggers the
read; the zero divisor is device-provided.

Re-check for zero after the shift.

Fixes: 0d8400c5a2ce ("hwmon: (emc2305) add support for EMC2301/2/3/5 RPM-based PWM Fan Speed Controller.")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/hwmon/emc2305.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/emc2305.c b/drivers/hwmon/emc2305.c
index 434e70e..770b430 100644
--- a/drivers/hwmon/emc2305.c
+++ b/drivers/hwmon/emc2305.c
@@ -270,6 +270,8 @@ static int emc2305_show_fan(struct device *dev, int channel)
 		return ret;
 
 	ret = ret >> EMC2305_TACH_REGS_UNUSE_BITS;
+	if (ret == 0)
+		return 0;
 	ret = EMC2305_RPM_FACTOR / ret;
 	if (ret <= EMC2305_TACH_RANGE_MIN)
 		return 0;
-- 
2.53.0

