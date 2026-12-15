Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365008;
	b=xWG1nvO0xZiyzNspMCii3BRuOkHwTPJJ/2o/IwPdhJbVCDawrNPlQR98imsOjpbGTPYO
	 J0Mk3PYj14jjiOXKT7iGyfyyUA/MzU36NnAjYc8MaVJwRbWHnXdssV+LhxhsTTO0eulNh
	 SQnHos5WgW4ymI7c7VnIbI+V5/NGQ+wSLtozDMSnnGz4zGscxOGPuum/kmgjyWzk8fGkY
	 JtqXRPriaey7o3+L2jGnjdz7k33Wt0X5s4VAYDZrBlYcGuxCJmI2654PGibS86naHBO+H
	 alZL6jspGTE/S93gNkQul3MZ1EHVHPvhFYvcYcNxO81Ca9uNBRyIA7XmF9JJUeapbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hc1LoWlgkOCPsZFj6C0eTWqAYSWn8E9Cf78/4FtAZR4=;
	b=WWX5otJb6j9PHT6wNcNwg4uAcmGOp/oZsBBMp7y3zI6wgbLqm7ewaQqMDDmgtBY93iI7
	 T58dVqbNVXm+J9vfhHeKTK0X79teZDAxZZyBANMzqE00/9X1udAzJFShFYxiS33eKs1EL
	 lLddGV2+JJsu5oiCfaaFwbXJlC4+7ZQqzP87VaxktfGijGyzVkb4exvaI8Y3f0HDBKA0E
	 LrQmsXQe4rDZ6REKK62dg8UU6RkAheXzM5tofUDdmmA3cj4FU82OswbusvumzrSxQt2te
	 tRJrOnFCJdWJ821eVSnchpfK1vMr795eIjZV7XtaJew6KxX1znquaxUIzBProXRlIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcUy4a1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D20606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcUy4a1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BF31F00936;
	Tue, 15 Dec 2026 20:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365007;
	bh=hc1LoWlgkOCPsZFj6C0eTWqAYSWn8E9Cf78/4FtAZR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HcUy4a1KUrTL609QZxPvU7dyBcYp3bceT02HxhWRtkwZdN+7aHJj56Z/TOEY6u+D8
	 voykiCJ20UgBVLhoDkSLDJL/azkV4ARCvNQgX8GRBL9soqLii5RPwCygNFhksP/MO8
	 4F2OYSoNWGaSyND3TdSEh2L87unDxULtFs36oBS0Xp4JHZ718MqbyTte6eB0JgJ6Yu
	 oLBWBz9ALV5XjSc3p9EfbHuY0/sJ9ZR9XwGal+6F00A4vGY9RVYMSi7aqrOyAA75G5
	 s6ItKNu9o0ibCCWY5pDj1+givIE/LDvjquzuumqjCmoqPWakryk8YgJ6nMauk3WTHV
	 CS2OzQl+TjW4Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Tue, 15 Dec 2026 15:03:26 -0500
Message-ID: <20261215200206.1753041-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-bonus-impose-8bf1@gregkh>
References: <2026121545-bonus-impose-8bf1@gregkh>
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
[ sashal: Omitted the data->id == max34451 check to match the existing condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/max34440.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/max34440.c b/drivers/hwmon/pmbus/max34440.c
index 91359647d1e78..815e214d1e08d 100644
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

