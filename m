Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445476;
	b=LDxsyRcuf2X+cc8c74SQ8RgJ6bxKPtH8oPUYSysJyAm/nvU7F78iK0rdPiOmxKARDh2n
	 r/UMray2B7l7bFHql1M7QwDjkVH4FijcHCRFabxXDNPrmB/ikJDKlczQ6ggSd9tfk+YI4
	 ckac2Jtw9n/F5oWGbrBjmwezHk0qoX1yuDmAsBfRGc4veGiIdX1JeqfGaAwvoOUaSNL1S
	 p82gu5eh4hYqkQSXa/YXL/gWiY1nyN2fMsm1r3KDbroknKgtyAWxeqMhXSmgtm/ypOLxT
	 36gU/mufefO5j5asj08d1cbta07FgDwjAeCWo43audm4YAC0rm9X0Tbf3wTmAczhHow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=s8ic0uH4ixU10R1MYqlzAjqneoEFzkUMYhx1GisePsA=;
	b=IYMK5/TyyfZt9HH1LU5LUpa3njCfWE+g/anwiQnfkbMEEe0lkpCXxuqEoBGAR22CwgM3
	 sszXJofA74IMB3e3g7huziS5UpBKwvveacbw7AaGra65jzR8+s50kg9XBtaCgO9Os1V2X
	 4RhXeACg2XuMdxjcsl8uLQYSyQVzs0kZ2rC/JdkgUTatdV369BezTaD4I2iiD1x40Wo8j
	 adWF4mTOaoamer6a6dvCHqjoWaA+T3A7df3LQPMW6g4CHmevFMgLKr8oUUQ1+lDtNsUHd
	 iHOOOKA6eG38GDsEofySA/D95D7460GuLub/aarcPRGwmmBByHakLtgFWsi43MjOQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=brAUgOlX;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D606606A32D;
	Sat,  5 Dec 2026 04:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D606606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=brAUgOlX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s8
	ic0uH4ixU10R1MYqlzAjqneoEFzkUMYhx1GisePsA=; b=brAUgOlXwQBGwMBQtO
	905jbreJgpiCwO7V/DT26x3Yxx8g7i/bs25n1Vo54Tn8JTudsS+kbqo/ea2Ozhmk
	akt90zYDIZoVBR4fsVYTzX5gU/1ypidQ4Iho4wS9MBT5UuqJkJP2vLOvIcu+x/6C
	72OdJ/uaHSiR5xuSp+cl+wBvM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3rj0IlRNrF+VxKA--.33756S2;
	Sat, 05 Dec 2026 12:37:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Eric Tremblay <etremblay@distech-controls.com>,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v3] hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
Date: Sat,  5 Dec 2026 12:37:27 +0800
Message-ID: <20261205043727.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205014552.39-1-shxzhaosr@163.com>
References: <20261205014552.39-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PigvCgD3rj0IlRNrF+VxKA--.33756S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4kCF4UurW3Cw4xZw43ZFb_yoW5Gr4fpF
	ZxGFy5Xryvqr1ftw47G3WjvF98J3s7XF4IqrWDC3yF9w45Kry2yrWjgaySgFWqyFWkXF1a
	gw42y3s8Wr4kAwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_J5FUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gkHRWsTlQkaewAA3g

tmp51x_calibrate() computes the current LSB as

	curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);

and then derives pwr_lsb_uw = 20 * curr_lsb_ua and

	div = DIV_ROUND_CLOSEST_ULL(curr_lsb_ua * shunt_uohms, MICRO);

so the calibration register write is DIV_ROUND_CLOSEST(40960, div).
curr_lsb_ua decreasing with a larger shunt means that for large shunt
resistors DIV_ROUND_CLOSEST_ULL() rounds it to 0.  Both div and
pwr_lsb_uw then become 0: the calibration division traps, and a later
write to power1_crit (tmp51x_set_value(), DIV_ROUND_CLOSEST(val,
pwr_lsb_uw)) traps as well, because tmp51x_is_visible() only hides the
attributes when shunt_uohms is exactly 0.

curr_lsb_ua is a minimum resolution that only needs to be >= 1 uA; round
it up with DIV_ROUND_UP_ULL() instead of to the nearest.  This keeps
curr_lsb_ua, pwr_lsb_uw and div >= 1 for the entire valid shunt range and
lets large (but valid) shunts calibrate normally instead of being
disabled.

Fixes: 59dfa75e5d82 ("hwmon: Add driver for Texas Instruments TMP512/513 sensor chips.")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
- Add this changelog as requested.

v2:
- Round curr_lsb_ua up (DIV_ROUND_UP_ULL) instead of to the nearest, which
  also avoids the power1_crit division by a zero pwr_lsb_uw (reported by
  sashiko AI review); rebased on the current tree with a rewritten commit
  message.
---
 drivers/hwmon/tmp513.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/tmp513.c b/drivers/hwmon/tmp513.c
index a3a4772..6059c78 100644
--- a/drivers/hwmon/tmp513.c
+++ b/drivers/hwmon/tmp513.c
@@ -560,7 +560,14 @@ static int tmp51x_calibrate(struct tmp51x_data *data)
 	 * Calculate the minimal bit resolution for the current and the power.
 	 * Those values will be used during register interpretation.
 	 */
-	data->curr_lsb_ua = DIV_ROUND_CLOSEST_ULL(max_curr_ma * MILLI, 32767);
+	/*
+	 * Round up so curr_lsb_ua (and thus pwr_lsb_uw and div) never become 0
+	 * for any valid shunt.  Rounding to nearest can round this down to 0
+	 * for large shunt resistors (large max_curr_ma denominator), which would
+	 * make the calibration division below and the pwr_lsb_uw division in
+	 * tmp51x_set_value() divide by zero.
+	 */
+	data->curr_lsb_ua = DIV_ROUND_UP_ULL(max_curr_ma * MILLI, 32767);
 	data->pwr_lsb_uw = 20 * data->curr_lsb_ua;
 
 	div = DIV_ROUND_CLOSEST_ULL(data->curr_lsb_ua * data->shunt_uohms, MICRO);
-- 
2.53.0

