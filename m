Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108015;
	b=E9tzG3LyqgZYl/j4dWNSizVfouHMJL1iGef6CvGfOWmHurPxHD3U9NYcxI8PRe5vrtfw
	 iK/7CT8ZXoE1YHwCfmQiG4xnM3LCQXBTqE7/15e+OnxL559XQHqJErLQl4QBUYWFO8Ddc
	 cIwS+l6GMs6+92E/+gRFQ7OGFwFs67wiDp/YBOfrmS+/nKGJZDXip9I/1aEm36JfKsNeg
	 C9N5bNy0r6+B6jTDRh7R5/qSCaIYVMBPA2j/glvTD/9RG001ep1gGA23QiwpAvj0dO20V
	 uVlvbFrbCWGW8fZO7ox6SGyBetW8lL35QSYUHwAjVOhAFcrlWRM1vndDnvp8JyZnwNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108015;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=bgtYZ+a2kzyRiN24U8POs0Z/8KNs65GnqCaoDTq8l0c=;
	b=u6zEEcdlf0Ic9WWquTpNGb98Xj61FcJg3zSfUx8EZZ1KEtcQdfauBf5iEZETXDotFPMs
	 NnD/qhnmUjZBGHqy/euT6rnHn0PKoE16gBcAbu2z7zo/NlCFSn9ZPe30y5yJ+gd8OCpnX
	 h3JY9JdYDryBHqXJb7tOiSEWlx5ZD1e61zowr/WYID4T7lXzHYJZ/9Tw6fvy8qumySPrM
	 NRZCqZLfdx936lFqqkbspXJIOsxHIoz+ptXFDCIdC9y83it6BD2Vh312sNv3/mqAoc91l
	 K1Eh5wT95GplYrHZEEs+ADjmClbfNg1gspBd3B3M6szjbK9kqLDfKvK5f17Wii9fWFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=b0huD+ZE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
Received: from sender-op-o18.zoho.eu (sender-op-o18.zoho.eu [136.143.169.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88183606A339;
	Thu, 24 Dec 2026 10:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88183606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=b0huD+ZE
ARC-Seal: i=1; a=rsa-sha256; t=1798107992; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=F8oLPYXFr93jSAjdVoTpLuAEiSWzcbzDoDebGEQ7wDTIr1F2T3r3IZkBjf+vrjuD+TSKr/GwaneX8KWPNaPKiluVuAyBA8JADhBnpLCFphN3FpyrPzi8jxsqN1wG8VlxDWjewChlj0H0nyPcC5qJnUA8P8ukwM4xDjWmWUb0DEg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798107992; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bgtYZ+a2kzyRiN24U8POs0Z/8KNs65GnqCaoDTq8l0c=; 
	b=Og+MTAr7s1GUDJms5KkJG5Yu5VoRdiaT+lC+lJbcM4ShBty7nuEQ/xObFD7VhWPaNQfVwWWFHdmU3AIbYvfcvN+/TZ4WDvX00iZWybzKDyM01+X2ptB8NcEK7FRHE2432jggG2oxgJwMF1s7vpUcwwzrWz/tj+GP5XPPzFYW8lQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=b0huD+ZEbfwvESmGLfMjFaLmLixehfRgbqeWO+MIr2ZP5K+IYHXXFnLI5oIDsnLrupPqHtxlLDvQj5hW72n01Elj45SqQztnKyLcqV7eTV+SyH2oozm1Pkp+y9GlxRDZ1vpp91J2gMwbJd+orEE0TBanakjsCR5jpmPSoIyJP0Q=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=bgtYZ+a2kzyRiN24U8POs0Z/8KNs65GnqCaoDTq8l0c=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179810799015684.44098756767482;
	Thu, 24 Dec 2026 11:26:30 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] hwmon: (max6620) Limit the fan target count to its register width
Date: Thu, 24 Dec 2026 10:26:29 +0000
Message-ID: <20261224102629.1988131-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

The target TACH count has 11 bits, but the count computed from the
requested speed can be larger, and the excess bits are dropped when it is
written. The fan is then told to run at a different, usually much higher
speed than requested: with fan1_div set to 32, writing 3000 to
fan1_target programs a count of 573 instead of 2621, which is 13724 RPM.
The default divisor of 2 is affected at 240 RPM, the lowest speed the
driver accepts, where the programmed count is 0.

A count of 0x7ff is not a speed either. According to the datasheet it
makes the drive voltage go to 0 V immediately, to shut down the fan.

Limit the count to 0x7fe, which selects the slowest speed that the
divisor can express.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 subagents.

Tested in QEMU with i2c-stub only, not on real hardware.

Fixes: e8ac01e5db32 ("hwmon: Add Maxim MAX6620 hardware monitoring driver")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 drivers/hwmon/max6620.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/max6620.c b/drivers/hwmon/max6620.c
index 3e935d80817f..80188492e6e8 100644
--- a/drivers/hwmon/max6620.c
+++ b/drivers/hwmon/max6620.c
@@ -27,6 +27,7 @@
 #include <linux/i2c.h>
 #include <linux/init.h>
 #include <linux/jiffies.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 
@@ -96,6 +97,9 @@
 #define FAN_RPM_MIN	240
 #define FAN_RPM_MAX	30000
 
+/* The target count has 11 bits, and 0x7ff would stop the fan */
+#define MAX6620_TARGET_MAX	0x7fe
+
 static const u8 config_reg[] = {
 	MAX6620_REG_CONF_FAN0,
 	MAX6620_REG_CONF_FAN1,
@@ -148,7 +152,9 @@ static u8 max6620_fan_div_from_reg(u8 val)
 
 static u16 max6620_fan_rpm_to_tach(u8 div, int rpm)
 {
-	return (60 * div * MAX6620_CLOCK_FREQ) / (rpm * MAX6620_PULSE_PER_REV);
+	int tach = (60 * div * MAX6620_CLOCK_FREQ) / (rpm * MAX6620_PULSE_PER_REV);
+
+	return min(tach, MAX6620_TARGET_MAX);
 }
 
 static int max6620_fan_tach_to_rpm(u8 div, u16 tach)

base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

