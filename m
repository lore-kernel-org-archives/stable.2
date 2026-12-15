Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364205;
	b=x/xUxmVoUHTft6mq5/1qfRlay6e/ksCPVv4xn1DM8S8PK/+mnIc8DDYZwTDhPQ5v4B/G
	 jol4DZ5TlLIfxCIKZAUFoXYWdiLqJGn9c0cG/3miJWCm2xsOLXG6B3R3qPUg2nUTr73YB
	 GX69mvLvAKOwSUtG9NSyGR8F8VZL5/i4kUdFPNdyba30axGveFHKc6mkrsKALdDp0cUzh
	 ccaV1dJpWyom+J8+TRbritfcxacQZ1bDdGHdkZ33Enn3b+RQwbVGkrp2wNfCiozVr4qBM
	 lplhH/wpc7e6i9CUDOpUNVHO/ze5ivc6kBsozVpYrUMxnEB3FO8PdSGdSkIjd3aJb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2DXbrYSS32aawsKgyLvCBsug35boGPMNIhxeJm5LzCQ=;
	b=0pqMPbSSIm9VqlrzkakwjFyEhhoq36MD7vzuAl9OzNKrwoCLZpceinsFpKTKyLzmE3ny
	 pr7J8mX2v+PBRe4S7jCr4u+Tvzcbzs8ip0jotDTTeGkBkRpvHBQibdNe0oz6JxhCyMU/m
	 P1lvVy5acI7DGMUQ9b1XbdV8fdj8Lvb5tgmHQHZIf6auGWkqbn0ckHTojuMDA8l36wDXD
	 NsfoZRltoDqKQNLB93OKcJkJTCpVJSRPB3ZJ0v83Wud/zQoKwyLBCL7QL0BDGYA9nLlR+
	 pK/qYc0nsyycbCSq8PksMAjRKhwvOLv5I97zBwZsdXdoft8vNIVvrqMikSyT5MD74fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TogXjxLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C89606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 19:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TogXjxLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E071F00936;
	Tue, 15 Dec 2026 19:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364205;
	bh=2DXbrYSS32aawsKgyLvCBsug35boGPMNIhxeJm5LzCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TogXjxLHwjfvwt7ATNLvu9/exlHDSRyotREYxj3XXNQPRrCuEdjGaNWHWC0YKlrjs
	 6gVRnH5TuJPirHkCnhmjQ8no8gT7k/vshohKyThbZJ7iLS0AhapGfgcuy7n5TkKXNp
	 MBDDtrsF5Rin/SwOklljhMMxBZ7UA5n/ImA+RZploAX4MczxB8LrgFL7ZkMUkIzchs
	 gg5VRdNbMaNP3M9w7fJogaMn3mJslRDcGphg+XRZh7RyfY7orhhfBXeGGAvclt1NBY
	 cqkjx67O0VfXJWFLf+zfSQPlhY7uou+CVl1Hhsuu5CajqVlV2rU5/j8w7Q0D0SsUdb
	 cpPTRXOSUf0+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "William A. Kennington III" <william@wkennington.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as MAX34451ETNA6+
Date: Tue, 15 Dec 2026 14:50:03 -0500
Message-ID: <20261215194842.1687818-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-grafted-daughter-5a7d@gregkh>
References: <2026121544-grafted-daughter-5a7d@gregkh>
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
[ sashal: omitted the data->id == max34451 guard to match the existing revision check ]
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

