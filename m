Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588572;
	b=vdef6gq5SXndu9QCylf+Y05BAJqFAJsgxx6gBWnEWxI/5EBvsdJCJxk7wB90LaW0Bd5j
	 3ooWjFFMJgdHCMju5SvMhots3lvL4elZqzWJpq8JLdn1rVzo/7MilNYb9DQuTLI/s0p+0
	 Y4mpdBRj3xQWH+miyi5b6PLQ5TZxO0yrSrUCzVvg/eIfn3rkJNMZCybmNjJ7zhQqAPylS
	 rxEZ7HWmXrvzKsN0iVk+noNG7+pi9S78AtEoKxGDQkUUvPzuAmrZYHza3rLfMguQBaeVh
	 Hf4kU3AWURVYXrcyFC6bF0WoG28bpISY0ueo9t3DOJ6eZgQOgl2xxffzcVvcydk4Ktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588572;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=i0RN31Sd05so7LoWBaPI73NfL1Qhjs6ayAPdnxdvFO0=;
	b=SU3ofE9V+uMzn+xtsULxuCsp/AR3EIdu/1lIoj4BO3+tVdGX+jEFf2o4GACmngvRMPRW
	 ZmMWVmjanPhMe3fmdtUwfnj/tarJZKgPNjG5oLZg4gMp0O2Wn0y+M1gb2OcqssJfr+0/9
	 5z/tlntRX5uyYR/ftx1Kv7z7cRD5WMJ3Vs4/+NkvuJ8J/Q4eVEHXpJUv68tTV+Hr0847C
	 ZfJ+Nd25mG0BgP/sfeNB3HLwce4/VaYE8Pkn8x7DXI/tJkfI9w3014l46aGrtx9x0S0YU
	 OCjXGWRLuDFzYyCcL5Wbeby2wPmbrGu939OsYbp/TMB85xfo6KGdJ94Qclyfi+FrDfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b="lM+/Cziz";
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED263606A339;
	Fri, 18 Dec 2026 10:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED263606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=lM+/Cziz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1797588562;
	bh=NdaF64cQtlh6cpRjyinN+a3pOHKkwTKuDvYlcLGM2Qw=;
	h=From:To:Cc:Subject:Date:From;
	b=lM+/CzizZqTLZeap4lKyjBU0eS4zWhr9hhTOabQBsAVkYvn8HKVesqPFANczSe137
	 a5pICT7NqEcojJDGfZ72TjlskN6T0JH+eqlT4K4AbjcPAeYyqGR/ZUHxk3skOTY+6Y
	 6Ab0A2nipFa+oleCzczguQEi8k5CjjsSoRYoMTiAaLHPOSDqL4QdutPCfwld17EJkE
	 WgXBWBoReVYEfXQtq1Kbe/ktJuQdPG1KwFWnzXgjQCGqyESKU104amkvSXINpQl7E+
	 cSSMMm8p18NuMNlnij+ulTaBqGvYfrJGycUeFxF/jbcq99H2fpU020PqnD8E9FpRL1
	 gjKrgfUukIp+A==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id 0AA27259FC;
	Fri, 18 Dec 2026 13:09:22 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Fri, 18 Dec 2026 13:09:19 +0300 (MSK)
Received: from DESKTOP-D46TNHI (unknown [10.198.51.37])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jrNfk5DB8zTW;
	Fri, 18 Dec 2026 13:09:18 +0300 (MSK)
From: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org,
	stable@vger.kernel.org
Subject: [PATCH] media: atomisp: gc2235: propagate write errors when setting exposure
Date: Fri, 18 Dec 2026 13:08:19 +0300
Message-ID: <20261218100820.1752-1-mdmitrichenko@astralinux.ru>
X-Mailer: git-send-email 2.54.0.windows.1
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
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: mdmitrichenko@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_from_domain_doesnt_match_to}, 127.0.0.199:7.1.2;astralinux.ru:7.1.1;mail.astralinux.ru:7.1.1;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208556 [Dec 18 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/18 09:06:00 #28997693
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

__gc2235_set_exposure() only returns the status of the last write
to the pre-gain register. If either byte of the exposure or the
global gain fails to reach the sensor, ATOMISP_IOC_S_EXPOSURE can
still report success.

Stop at the first failed register write and return its error to
the caller.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Dmitrichenko <mdmitrichenko@astralinux.ru>
---
The driver was compile-tested on x86_64 with W=1. No hardware test
was performed.

 drivers/staging/media/atomisp/i2c/atomisp-gc2235.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/media/atomisp/i2c/atomisp-gc2235.c b/drivers/staging/media/atomisp/i2c/atomisp-gc2235.c
index ee548c75c099..0854385130df 100644
--- a/drivers/staging/media/atomisp/i2c/atomisp-gc2235.c
+++ b/drivers/staging/media/atomisp/i2c/atomisp-gc2235.c
@@ -224,8 +224,13 @@ static long __gc2235_set_exposure(struct v4l2_subdev *sd, int coarse_itg,
 
 	ret = gc2235_write_reg(client, GC2235_8BIT,
 			       GC2235_EXPOSURE_H, expo_coarse_h);
+	if (ret)
+		return ret;
+
 	ret = gc2235_write_reg(client, GC2235_8BIT,
 			       GC2235_EXPOSURE_L, expo_coarse_l);
+	if (ret)
+		return ret;
 
 	if (gain <= 0x58) {
 		gain_val = 0x40;
@@ -240,10 +245,11 @@ static long __gc2235_set_exposure(struct v4l2_subdev *sd, int coarse_itg,
 
 	ret = gc2235_write_reg(client, GC2235_8BIT,
 			       GC2235_GLOBAL_GAIN, (u8)gain_val);
-	ret = gc2235_write_reg(client, GC2235_8BIT,
-			       GC2235_PRE_GAIN, (u8)gain_val2);
+	if (ret)
+		return ret;
 
-	return ret;
+	return gc2235_write_reg(client, GC2235_8BIT,
+				GC2235_PRE_GAIN, (u8)gain_val2);
 }
 
 static int gc2235_set_exposure(struct v4l2_subdev *sd, int exposure,
