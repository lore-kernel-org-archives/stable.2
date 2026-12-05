Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435180;
	b=RjLFYxxXSi7pn2iRzshDBmm5e3nhG6zvXTsSqMo6g1XcMp2Hzovpb/yDTJN5rQbvpdmj
	 EivZZH46rUFGd7CrCDKOAyNkZnfTBvCOIUipDgvuLXSM++ME4Q6ts5TqsXSxuat3cemfD
	 S45osfDS4dVvrvwojSFGUn0rEiqqJX8wuuBP6aV0HrH4dR1qEY4bQt11HdCinlpH2Im78
	 bsCydRDC1432zORyNMG7TvohC4j9xi/M9CzqP+FskAdDtvTF0X5txFitXyFHReaaHatkb
	 baUTGYVKklW8rxYwtzAoR6oxeu2aCDp4SHMUnHkt2depIX5+2Zp6Ksoyxsf+eGHljsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435180;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZIi8Sn0HxaPBgHBGb4yOU0nFAd6ti49vTlmgwiavuME=;
	b=Hl31JC/Rj3kxJnNVoLoCDRmaZ/DUGARz2xTfcjyiMIDUezp7iJrS2+pNHVmbDL31PQ1p
	 zRg3UYpbRLohCFAiRaEOVzfg3LdRtq3x1AvoIwyCKmFzvc6qN0WpnLBWY8cuyg+9jjfDe
	 ksEvfMM7Y729SK3XOUMUCVB1gPcCVD+OgJSvLWR5OaC7BsQS1EmHY/FhxNpeV+zCB5+x1
	 MQebRfBIj0CYb7pSNazMOVWxrh1/ZThJwDjvMTItQ2Ch+M2ag7NeS0ZZ7UW2boTnuGAfe
	 ldPODUhxIrQralliQc7n7ff55OHjiIh1Qf4ryP/Fonpiyu1BJUxLbiNiApPxlA2FyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TxIZzVqk;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C917A606A335;
	Sat,  5 Dec 2026 01:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C917A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TxIZzVqk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ZI
	i8Sn0HxaPBgHBGb4yOU0nFAd6ti49vTlmgwiavuME=; b=TxIZzVqk/hYxlSHpLt
	FWsMnf9wrEsuIFkrk7fbEF/vCH0JAnx9f/cxvexfhii5wZ3ypPgkefeI17K4ZR0t
	eVlwsdYRux/tpbs/GQhGphGbx3hsIS06BQgYveB+71Wf9s+5BReGKyjTF1D7Xay5
	s7jD6CY7JGHSDhOrPmASA9lno=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXP7zQbBNrh_3yLw--.45657S2;
	Sat, 05 Dec 2026 09:45:53 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Eric Tremblay <etremblay@distech-controls.com>,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] hwmon: (tmp513) avoid divide by zero from rounded-down current LSB
Date: Sat,  5 Dec 2026 09:45:52 +0800
Message-ID: <20261205014552.39-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205012428.120-1-shxzhaosr@163.com>
References: <20261205012428.120-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDXP7zQbBNrh_3yLw--.45657S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF4rKryUGF1DXry7XF4Utwb_yoW8tw1fpF
	ZxGFy5Xryvqr1ftw47Cw1Yvas5J3s7XF4IqrWDC3yF9w45Kry2yrWjgaySgFWqyFWkWF12
	gw42y3s8Wr4kArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMZXOUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHuLWsTbNGB+wAA3D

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

