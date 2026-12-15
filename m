Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361805;
	b=i4/qERN+qRVaD7S7SXb/DHD8RdLaLEyONz4Qi/7FKNCHGzqCa4A/8h4JvnaWqS0sugK2
	 l6vO75B8pngd5dyZ/GIdCmyEAogi3u8y/pCEvNXSvlxH2JyMll7F78rOGAUEn+yGONBlj
	 v6VKIPPNpM2T6QIZmd+Ipj27DNccKVHV7xmkUbXEMnqOVH4h0uzgJRbB1fzIOHN4c+OaR
	 19v8bRPkt+EQeSOgQH2u0hqy88NCaxQE84+qXvyxsxw5bwJsGZDT7UcaC/wUYcemHlX9b
	 2mfaQNhlDKvvQ0A5z5jYUxwdr4B53Wls4vNtECVGpwAvGsmJo0JA3SitaL6H08YYr9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JoUa1rfBuhqFNgot84UfXsVrSmoj6poETY7XZyMLMGg=;
	b=y2S197FE4eWstOai4kAKhueOJPbm5WHvdvL2ABX9cWPyUHIrWmzDdnGh2XzBct7OZTSM
	 mqxx2XgIHb3zfer+dD+qrsiOdkQfXJIqz7/g1iR0oWa9YZObqzI6TUBacVCVGmitbJgwm
	 Yjat04rua4SBEYHgQdlRGBmd6DSa9DixPvNSZYMvBC3cf0v8F/TZ1QJzeFnp0m2YqImWT
	 fIM7HYGJ1cXI2B4StVMiddFoCWmz6hUT16UvDglB9o4ieQcZ1sOwOVvmRieeE6O7H2AOE
	 CWzuSC5rWV3UdqmAAexGigg3ifAks2LvwmapP47blh3gVRx4PGg+sXiPGLaO4mB8oSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl9d5ve0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8F606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl9d5ve0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6A11F00936;
	Tue, 15 Dec 2026 19:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361804;
	bh=JoUa1rfBuhqFNgot84UfXsVrSmoj6poETY7XZyMLMGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hl9d5ve0aw/3H8odWdvAhS3M3aVDI1c+HkLDfhnQhH4ewKledQ0LW9aPZ/TvDm4IM
	 7/XYFCpOoswitf/XFyFwESoKl7e3/Yp61WOeu53jp1o/MDk4BBrI5LkS1C81iVYfx7
	 S+5gFGPF7J9P+hb0p1XEpuxr8UT+prM697pYrTNxrndUyR0W2cL8743wF8dNfDJdDb
	 X2zmPLgTJDHeCM940lAt/WwRq4+iI3kpfRrw+SVMn6Okuow+xRMyKLzfYcO2GWwW5w
	 j+0FKIzXOSOroKzxSMtUiospV1VRo2p5jK/guMV1OX3A07FJq9zaGLBHjjID5F2Z8B
	 +K7/GbgDyotcg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Tue, 15 Dec 2026 14:10:03 -0500
Message-ID: <20261215190851.1560991-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121543-doing-ride-b407@gregkh>
References: <2026121543-doing-ride-b407@gregkh>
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
[ sashal: Omitted the redundant device ID check because the caller already restricts the helper to MAX34451 devices. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hwmon/pmbus/max34440.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/max34440.c b/drivers/hwmon/pmbus/max34440.c
index ef981ed97da8d..79d752c800076 100644
--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -265,7 +265,14 @@ static int max34451_set_supported_funcs(struct i2c_client *client,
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

