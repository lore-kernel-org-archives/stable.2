Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362502;
	b=XmmsPOEKaR/E9D5VGnsEqJ4Q8uqsS6KIE1Dd0m9f1/L4EMvNTSCFPjJOuPHj+llMBJqP
	 2VkDXcwtlRN1u/QGp7V4MDtErFF97UeOUHlToJCSuw9fdWF07w2x5XSGpdr7f4rg2t7iS
	 CcYisyIyEhH73f/9DNfBcSVScOb4R9k8FB06AAHfoSHWSPVdjlHafemGQvecO+EpMhF7N
	 //gdWZpopiCqLDDbIS1H2sK5qbMyLXJbxksxNoO9WphrD2oNydTj5AS3MPTiuBBUvsBjc
	 lNwqSfyadwLSnZAScOTfqzrwNb5UebRxfF08kqXFyZsITw3Z6ziGPGepkXuZWUwoLbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ssyM4rMSQ724/vv7g6VPE3FTvdp6MR93LQaFAuQkuB4=;
	b=Q2tPx7kvuR5k0xieDaGbLIRZMHDQIhFLKYeKbbkoNHEqFThc/MS1DFwdCyWciNJ0z5U2
	 uxBygOwaGpBRrJ0YUvteuE2PtPRcJxxVKlVF5Tv2zcP1t6STkAEPhPahyTNzQBPAlkwgJ
	 FIb6176cUbS8L4saWA2YVL/Jkg8vROpmcO3/uA0OL2ak0vzIRhU1ybj9yDuyeaCNXVv6f
	 v4eFL4nvPzZ+mb85+wrKzhWBefteugSARjM+tvgKcFoL0nhMKAhi+oL1H+9MRl1qYAHgg
	 W1YVKqrHt5omnDMn1WSkFpb/FD851vWgiML8S3PYo/SQD77SO70Ls1II4hBnWYgR5jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDWcVglh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EABE606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDWcVglh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870F91F00936;
	Tue, 15 Dec 2026 19:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362502;
	bh=ssyM4rMSQ724/vv7g6VPE3FTvdp6MR93LQaFAuQkuB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EDWcVglhUpw8GRhcEp/OIiaifgljREYSFYxL5wFdSis0xH/Kcs+fl0MbLIEMMbtO2
	 Z5ZhTWqztVH/lVum2OLpCT6KiR7G2ah4e2ldM8mo7M4zUgJxgOXUixDnhrnMzZITT6
	 k4CQAXytoKz7+tmowmC0qRnjo6ALjsHajem5bAj9h3MOwPQ5VeF5czDUV7yPL7/pUw
	 nStE2b9zO4fV5KBOSvzTTgZiDN/aUVL1Mc2WsArY9APutv7K1qa0ME2qCWb42SbbRZ
	 ZD8dYhW84g1lT+/PLtVom5Hc5p8fDB1Sm2G52Yj/Q828WK2SE3mBmfu3iug8GOkmwm
	 4VZijYaG+Ivhg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Tue, 15 Dec 2026 14:21:40 -0500
Message-ID: <20261215192046.1660246-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-uneatable-activity-59cd@gregkh>
References: <2026121544-uneatable-activity-59cd@gregkh>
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

From: "William A. Kennington III" <william@wkennington.com>

[ Upstream commit 11815f8f5b3200e209d495e796b0d600110bab53 ]

Per the MAX34451 datasheet, legacy MAX34451 parts return two ISO/IEC
8859-1 characters in MFR_REVISION (0x9b). On an NPCM730 BMC, both
MAX34451 devices (MFR_ID 0x4d, MFR_MODEL 0x59) return 0x3236.

Comparing rv >= MAX34451ETNA6_MFR_REV (0x0012) and rv >=
MAX34451ETNA8_MFR_REV (0x0014) without checking the upper byte
misidentifies these legacy chips as MAX34451ETNA8+. That switches
PSC_VOLTAGE_OUT from 1 mV/LSB to 8 mV/LSB, reporting every voltage
rail 8x too high, and exposes unsupported VIN channels reading -8 mV.

Require rv < 0x0100 before applying the ETNA6+/ETNA8+ quirks. Tested
on that hardware: the voltage rails read 1x again and the bogus VIN
channels disappear.

Fixes: 19932f844f3f ("hwmon: (pmbus/max34440) Fix support for max34451")
Fixes: 596f410c05b1 ("hwmon: (pmbus/max34440): add support for newer version of max34451")
Cc: stable@vger.kernel.org
Signed-off-by: William A. Kennington III <william@wkennington.com>
Link: https://patch.msgid.link/20261128025223.2680033-1-william@wkennington.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adapted the revision check to the existing condition without the data->id == max34451 guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/max34440.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/max34440.c b/drivers/hwmon/pmbus/max34440.c
index e14be8ebaad30..1a26cb8b4061a 100644
--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -246,7 +246,14 @@ static int max34451_set_supported_funcs(struct i2c_client *client,
 	if (rv < 0)
 		return rv;
 
-	if (rv >= MAX34451ETNA6_MFR_REV) {
+	/*
+	 * Legacy MAX34451 parts report MFR_REVISION (0x9b) as two ISO/IEC
+	 * 8859-1 characters (e.g. 0x3236), whereas MAX34451ETNA6+ / ETNA8+
+	 * use single-byte binary revisions 0x0012 / 0x0014. Require a zero
+	 * upper byte so legacy parts keep 1 mV/LSB scaling and do not
+	 * expose unsupported VIN/IIN channels.
+	 */
+	if (rv >= MAX34451ETNA6_MFR_REV && rv < 0x0100) {
 		max34451_na6 = true;
 		data->info.format[PSC_VOLTAGE_IN] = direct;
 		data->info.format[PSC_CURRENT_IN] = direct;
-- 
2.53.0

