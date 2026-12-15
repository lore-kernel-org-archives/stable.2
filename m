Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340966;
	b=xUlYflM/JPjjjsRsoE0C10WPjTByN53R4p6A1qU1albap0//cwq+9jGikKKhhjG4nNXh
	 qSAdKzvsxkQ5gFGoGvcv22rtTL1hRDxAI1PcdwwGVm713VyrAZR+SVnudieb6p3NAZ2J4
	 cnEptD+xFILaa8NKuacpMzidLVxtB1+f+J/1cCjcITNU20TVx+0IaShkSsOnvBwcLq2Um
	 CSRH2LIuz9St8ztrXPe6a+O2va0OCTvDAgH6O2E6M0nV8zKn3bxfAyvjJMB5kkRbA9Kaf
	 EvCVYamAQ27UWSKRtarJ0nQvnmFizrNSARiFpnP5wo7AuEKYWNEuAopEU6b2F5CiBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340966;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WNdCDu1XzCRtOlJNcz+2/SugEboFd1QpFYe1wXY7r80=;
	b=g5avvWMtmppGHo3BbYnL9uBkc5TkIP6x/2+MWys8wioTzv8pj+7bsi5X9ptHbSea13EN
	 oTDTSpwk/4NokTbUR9Sh75IhcOeJXt0ZsaRPL/JNHprDuKPgqi3UnoslThd89O2KqK3+C
	 3BXkOhML9Ssm348zkbnCAShMsEIP2z7ioky23FzzsWbWDx9oKwlV3X/SJMdN+fKP4qsna
	 dlM8S6UD5Ldg35wFSRoQ5nNWp0xSDq2UYLHmbZFZAkhLaelTqKNpJM1voFQNkrloYRn8b
	 vYB4Yd+rt+MS6HOp51lQpw7BeeuULuuLMxGWaQtmlK8r+PB5sqMBWYIUsyxx/9eCDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0vjrZcG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44F0606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0vjrZcG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3AF1F01564;
	Tue, 15 Dec 2026 13:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340965;
	bh=WNdCDu1XzCRtOlJNcz+2/SugEboFd1QpFYe1wXY7r80=;
	h=Subject:To:Cc:From:Date;
	b=Q0vjrZcGQyGqFhnqCBVqj+5YzkRCJUWJF8GAQQQd/Ff/iIolguI78jeIwyZDgpYm/
	 2ESZMkACwGZFsRXPRq8VT6bvvZtNUmLE+VmA3g1Z81aXLS7geASuTOKJpBMGFPk6Pi
	 xcQQMSWwjLF3byf84ixuYiO2dCm5Nhl4HR/RkktQ=
Subject: FAILED: patch "[PATCH] hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10" failed to apply to 7.3-stable tree
To: navonjohnlukose@gmail.com,linux@roeck-us.net,sergiomelas@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:18:13 +0100
Message-ID: <2026121513-sliceable-pavement-abf3@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 03699c24d1ca308e117c5500dc4360b884719412
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121513-sliceable-pavement-abf3@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 03699c24d1ca308e117c5500dc4360b884719412 Mon Sep 17 00:00:00 2001
From: Navon John Lukose <navonjohnlukose@gmail.com>
Date: Mon, 14 Sep 2026 03:17:13 +0530
Subject: [PATCH] hwmon: (yogafan) Fix fan paths for Yoga Pro 7 14IAH10

The Yoga Pro 7 14IAH10 entry names \_SB.PC00.LPCB.EC0.FANS, which this
machine's DSDT does not have, so probe matches on DMI, fails to resolve the
path and returns -ENODEV. The EC exposes its two fan tachometers as FA1S
and FA2S, and loq_15iax9_8bit_dual_cfg already describes that layout. Point
the entry at it, and update the reference table row to match.

Fixes: 9c110a467686 ("hwmon: (yogafan) Add support for new Lenovo models")
Cc: stable@vger.kernel.org
Signed-off-by: Navon John Lukose <navonjohnlukose@gmail.com>
Link: https://patch.msgid.link/20260913214713.205208-1-navonjohnlukose@gmail.com
Acked-by: Sergio Melas <sergiomelas@gmail.com>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/Documentation/hwmon/yogafan.rst b/Documentation/hwmon/yogafan.rst
index 239c7b5761ca..57d528cdd6f4 100644
--- a/Documentation/hwmon/yogafan.rst
+++ b/Documentation/hwmon/yogafan.rst
@@ -105,7 +105,8 @@ immediately to ensure the user knows the fan has stopped.
  83KF           | XiaoXinPro 13ARE    | 0x06/0xFE | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  82KU           | IdeaPad 3 15ALC6    | 0x06      | \_SB.PCI0.LPC0.EC0.FAN0        |  8-bit | 100
  83RU           | Legion Pro 7 16     | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
- 83KF           | Yoga Pro 7 14IAH    | 0x06      | \_SB.PC00.LPCB.EC0.FANS        |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x104     | \_SB.PC00.LPCB.EC0.FA1S (Fan1) |  8-bit | 100
+ 83KF           | Yoga Pro 7 14IAH    | 0x137     | \_SB.PC00.LPCB.EC0.FA2S (Fan2) |  8-bit | 100
  83BS           | Yoga 7 16ARP8       | 0x03/0x06 | \_SB.PCI0.LPC0.EC0.FANS/FA2S   |  8-bit | 100
  *Legacy*       | Pre-2020 Models     | 0x06      | \_SB.PCI0.LPC.EC.FAN0          |  8-bit | 100
  -------------------------------------------------------------------------------------------------------
diff --git a/drivers/hwmon/yogafan.c b/drivers/hwmon/yogafan.c
index 6d1284c09048..285bc7184352 100644
--- a/drivers/hwmon/yogafan.c
+++ b/drivers/hwmon/yogafan.c
@@ -89,12 +89,6 @@ static const struct yogafan_config xiaoxin_8bit_dual_cfg = {
 	.paths = { "\\_SB.PCI0.LPC0.EC0.FANS", "\\_SB.PCI0.LPC0.EC0.FA2S" }
 };
 
-static const struct yogafan_config yoga_pro_7_14iah10_cfg = {
-	.multiplier = 100,
-	.fan_count = 1,
-	.paths = { "\\_SB.PC00.LPCB.EC0.FANS", NULL }
-};
-
 /*
  * Lenovo Yoga Pro 9 16IMH9 (83DN) uses the PC00 namespace and has two
  * 8-bit fan tachometer fields.
@@ -267,7 +261,7 @@ static const struct dmi_system_id yogafan_quirks[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_PRODUCT_FAMILY, "Yoga Pro 7 14IAH10"),
 		},
-		.driver_data = (void *)&yoga_pro_7_14iah10_cfg,
+		.driver_data = (void *)&loq_15iax9_8bit_dual_cfg,
 	},
 	{
 		.ident = "Lenovo Yoga 7 16ARP8",

