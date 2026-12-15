Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340977;
	b=5hQ6UqIICgMZslwk+hn//l9Vl+ne6yWuuztsvmEmGO7cWA2/1SGJ7bvVy4nnzMEBcAQ7
	 9vaeaRhC43h3ksc3iv46ko4sIOueD9lwNuoYoxloq5hOOqQvNKsl/2Pwg5lu1mzZETuFv
	 EZA435B8d29vhL+zAMt8AriYGuS9TSyGJrwvjRwDEEQYxJ+QirkEdOL1VmSdCYW+x//AK
	 bHGFuIubJPOG49x5OvjJ63ABZeouXqs5znbHNO2Oqcq43CY3QVrFIXZSylIm0HHw+GMdr
	 e5/Ul2VC9gn8XiJJR4nlQsMELwvfjud4Nn0qs7KNlGWd66BQ8nsZr/8bF4Q24BtIPNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340977;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a0FwpX7005ETk2Bb7Plc9Tlghz3vQ9C4DmNqs+9PURw=;
	b=GvDnbIGhWABoBCNldWGuvJ0rTiqsD7PCDk6yXazDdLiT10MPwQfXeupYJPIo+8Fu5ML3
	 e82i/o8KCfvY9b40A/+mKmRRoDZrJTT+Jec8JVoHdbOfU7TWS4DL+4Zjo5Qe4DYxLMGqE
	 Y54Xxw8o2MT8eBntQwrFzYEWRYiNPGHeqblcUk3sI6fusveQpgRhWb8TsKqGCuGZFzppt
	 fQ4c6M2SFHi1lxQ+9u35YBPOt7PDI73QwJII3wxlaW5vVxffnVUPdAYIy2q4jpTZ0wXCM
	 bsxIlm9I5MIV7Za6fNrVDljEc4aOxGQescLpcjl8X7ZC3iZ1rexhrkUJWQevyR289KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fwJYDFJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E98606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fwJYDFJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4B11F00936;
	Tue, 15 Dec 2026 13:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340976;
	bh=a0FwpX7005ETk2Bb7Plc9Tlghz3vQ9C4DmNqs+9PURw=;
	h=Subject:To:Cc:From:Date;
	b=fwJYDFJ6gIRUoVQB58ToIcaRiu9gP6H/gwxaSGQUFJOeVOj5pqcstcE0Sfc05Xkc3
	 pOVf0GDOTxWYw/zJiclv2mGs0BNt4SO4L9MP3Pq/8qjI0SObZrE6Y+yNaRZ2fkXxzn
	 4IYPaJ1aPKXJgMBhuM479dz4CAEBOAUbcep2Ky7k=
Subject: FAILED: patch "[PATCH] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as" failed to apply to 6.1-stable tree
To: william@wkennington.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:18:45 +0100
Message-ID: <2026121545-bonus-impose-8bf1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 11815f8f5b3200e209d495e796b0d600110bab53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121545-bonus-impose-8bf1@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 11815f8f5b3200e209d495e796b0d600110bab53 Mon Sep 17 00:00:00 2001
From: "William A. Kennington III" <william@wkennington.com>
Date: Sat, 28 Nov 2026 02:52:23 +0000
Subject: [PATCH] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as
 MAX34451ETNA6+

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

diff --git a/drivers/hwmon/pmbus/max34440.c b/drivers/hwmon/pmbus/max34440.c
index b59e9fd42401..390dc32f6f41 100644
--- a/drivers/hwmon/pmbus/max34440.c
+++ b/drivers/hwmon/pmbus/max34440.c
@@ -352,7 +352,14 @@ static int max34451_set_supported_funcs(struct i2c_client *client,
 	if (rv < 0)
 		return rv;
 
-	if (data->id == max34451 && rv >= MAX34451ETNA6_MFR_REV) {
+	/*
+	 * Legacy MAX34451 parts report MFR_REVISION (0x9b) as two ISO/IEC
+	 * 8859-1 characters (e.g. 0x3236), whereas MAX34451ETNA6+ / ETNA8+
+	 * use single-byte binary revisions 0x0012 / 0x0014. Require a zero
+	 * upper byte so legacy parts keep 1 mV/LSB scaling and do not
+	 * expose unsupported VIN/IIN channels.
+	 */
+	if (data->id == max34451 && rv >= MAX34451ETNA6_MFR_REV && rv < 0x0100) {
 		max34451_na6 = true;
 		data->info.format[PSC_VOLTAGE_IN] = direct;
 		data->info.format[PSC_CURRENT_IN] = direct;

