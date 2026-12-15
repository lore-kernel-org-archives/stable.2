Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340969;
	b=r6YAtjjDjlZgcTQY0GOFcPqV3VZbp2kgS8bHW9KhDanBa8Ze02lCnAhlSSdpvn5hlibY
	 PJ1F9l2PH00c5tafWk++ZnD7u1sJ07fWq34SFkAgvkRXKpih4eusl10oZTmQpZS3D4vCm
	 HpcY4esNLMwBrcXmtdlyFn9ElAoa7DU5FI4CTNfwGhg8RIFSGELwp7xnhcgexTyfLQb8C
	 sjhGKIadYnwMO+u7bgoRg7yT3lwVO9zsZ1n5BZpfCj3dyD+/co464M3reWd5V+bI6nmHo
	 wa4AbvRz3uWbqN8Q5K8NwaR5XiogxfDW4Z7IL0dhzzLwja3O918wbxebgFyIo0Dt5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340969;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uB5EzvZ1orjnAh1dhtQy10FTAN6fTGQnnLHWPAUUHNA=;
	b=KzRx1J0C384y0FcgBqHAD3+IoNHoONRbA8f3DokB4L6VkKbmpygnBXyjjEIdKJqrG0d5
	 Mw/1dJfD8f69Tt0lUsMN1Qu75Lxse1w6DvnMTC7JrNN0QdWIy7GBeTErQ0CiPE3sz9XLM
	 FcR9VfrPNINkL+WaEf4VsWJNitZ7eTpmi1SufGrU/IuZMoQRwZI8A5MTU0g9PM45+++FD
	 TJup5VAu9N4TjrMODaalkicKIZ/IK09KYvtGZpVMf7YRhZnIrLTBkttpAvZCHhnFc2xEF
	 /MVO8ClMEPRnSviD+ng6vulySigSoD5IHayYXrrjklZC49rpieik7/88kLaye5TM27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xixiXP8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74934606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xixiXP8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D2F1F00936;
	Tue, 15 Dec 2026 13:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340968;
	bh=uB5EzvZ1orjnAh1dhtQy10FTAN6fTGQnnLHWPAUUHNA=;
	h=Subject:To:Cc:From:Date;
	b=xixiXP8qm3B3SlFhDDhOUf0e15dh9O1vKO7WJOzffnmq3yiuuBZ+U1FXTEYqlx2eq
	 WOC6V70d8SYutK8bRt799T+b4SnRCajbOXr4XUDP5YveorYvIETCohAUP3gD6UfhTk
	 UCEt5S5JiVLcts6crw+F2uZNdhwu+gZHv+7Xx0qM=
Subject: FAILED: patch "[PATCH] hwmon: (pmbus/max34440): Do not treat ASCII MFR_REVISION as" failed to apply to 6.18-stable tree
To: william@wkennington.com,linux@roeck-us.net
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:18:43 +0100
Message-ID: <2026121543-doing-ride-b407@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 11815f8f5b3200e209d495e796b0d600110bab53
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121543-doing-ride-b407@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

