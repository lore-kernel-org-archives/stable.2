Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433895;
	b=E3pI6+lJN2FlvmpcEMjgHkLguZTLCj9+OBQrTD2PMCBadnbtSHwh8Jcn2TqgbNwhERm1
	 JuOpq7laIECTeyPquQs2edgN/b06Q0RAF/cw7NS83/lBz7mtrgZFmupSpXx2IcDDFejQW
	 E8LR2EJYWfVsDw1je2fnbrWrn2uJpJHi4eBLxDdVzuTicBVQFVa8Rz0XoZFP94pzbFrBg
	 cMTbt2Pq8KfhIXKb0x9ljUEfLZAGuZU9BbNUIbrJr54PgEtWQCpGr4NsLWfwGSubFXcu0
	 4URqzg2pO/unN4n4MefokWd2SncN6aONdyUbE+I/yIs4Pmib/MUm6pjpzn8JvOZM+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433895;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=D2b6w9cra1GIX3eMJWfrt/0Ug1b8lZf4qCtmXW6JKQg=;
	b=nwATD5E5o1sN1qoeySH/A5RyDpQCNrq4YXSQTmsrsN3W+UiiptKz/NG+zGyaZplI9HsQ
	 y3eW2sJ8i004FaBn/6ehbNeWt40GAJo3K+owK6VaT5WPHWLi1Z73ofTMBfxXh+wKXd31A
	 xUwmrYY9JWz6wndlRC4iU/psonXqNaXb77mQjzZZ4Y4D8xRG7z9fJ4kSppkT+ilReIHI8
	 uwrLBAfAdnK5dWyxyt0pll516H6Kx5polo7dlzYZvxNTwk230xV+G0aUInQ/aA8evqRFU
	 sHE6VA2wVuXhUfLZbEnuEdhsDGWNatUNFLwVYfLtDHdYFUFeZ4o96pJ8q0GrIB7xzrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YiKkebe+;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA8D606A322;
	Sat,  5 Dec 2026 01:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YiKkebe+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=D2
	b6w9cra1GIX3eMJWfrt/0Ug1b8lZf4qCtmXW6JKQg=; b=YiKkebe+Gjz/4LnyHD
	7MPyiBBrG94OLt+bl2uVamgN4+XN2RYV0QOC7iB7ou5Zqb/n2Y/Gpi90aW767Dg7
	PEsv2c4CGM+UqEkmEBU/9pOlq+q/pScsqb5vyLNVzjR/grTbmkRMi8D0FVhXYA3d
	PePFkBAd7I29ftKYlOd50deBk=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAHDY7NZxNrYQ_9Jw--.26627S2;
	Sat, 05 Dec 2026 09:24:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Eric Tremblay <etremblay@distech-controls.com>,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] hwmon: (tmp513) fix division by zero when calibrating a large shunt
Date: Sat,  5 Dec 2026 09:24:28 +0800
Message-ID: <20261205012428.120-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PygvCgAHDY7NZxNrYQ_9Jw--.26627S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy5ZFyUXF43tr48XF13Jwb_yoW8ur1fpF
	sxGFW5t3s2qFn7Jr42y3W0qFyrtFyxXay2qry7C3yFq3W5tr9Fk3y2gFWFqFWqyFZ7XrnF
	v3y2yr90gr1kJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMSoGUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g2s6msTZ83a1QAA34

tmp51x_calibrate() computes the calibration divisor as

	div = DIV_ROUND_CLOSEST_ULL(data->curr_lsb_ua * data->shunt_uohms,
				    MICRO);

and then does DIV_ROUND_CLOSEST(40960, div).  curr_lsb_ua is
DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767), so when the shunt
resistor is large enough that max_curr_ma is below ~16 mA, curr_lsb_ua
rounds to 0 and div becomes 0, making the final division a divide by
zero during probe.

The shunt value comes from the "shunt-resistor-micro-ohms" device-tree /
firmware property (tmp51x_read_properties()), so this is a device
configuration issue, not a runtime userspace input.  It is limited only
from above (shunt_uohms > pga_gain * 40 uOhm is rejected); there is no
lower bound that keeps curr_lsb_ua nonzero.  For the default pga_gain of 8
the trap triggers for shunt resistors from about 19.4 Ohm up to the 320
Ohm upper bound, i.e. for perfectly ordinary shunt values.

Handle div == 0 the same way as the existing shunt_uohms == 0 case:
program the calibration register to 0 so the current and power engine is
disabled instead of crashing.

Fixes: 59dfa75e5d82 ("hwmon: Add driver for Texas Instruments TMP512/513 sensor chips.")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/hwmon/tmp513.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hwmon/tmp513.c b/drivers/hwmon/tmp513.c
index a3a4772..b7eb614 100644
--- a/drivers/hwmon/tmp513.c
+++ b/drivers/hwmon/tmp513.c
@@ -565,6 +565,14 @@ static int tmp51x_calibrate(struct tmp51x_data *data)
 
 	div = DIV_ROUND_CLOSEST_ULL(data->curr_lsb_ua * data->shunt_uohms, MICRO);
 
+	/*
+	 * A large shunt resistor can round curr_lsb_ua down to 0, which makes
+	 * div 0 as well.  Just like the shunt_uohms == 0 case above, disable the
+	 * current/power engine rather than dividing by zero.
+	 */
+	if (div == 0)
+		return regmap_write(data->regmap, TMP51X_SHUNT_CALIBRATION, 0);
+
 	return regmap_write(data->regmap, TMP51X_SHUNT_CALIBRATION,
 			    DIV_ROUND_CLOSEST(40960, div));
 }
-- 
2.53.0

