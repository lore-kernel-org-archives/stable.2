Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408003;
	b=DRDJ0SGjBUYNV5IqtW7U1LIxpBZIrgzJvZrYdDJjwaRN4UBtGVixl4quxGnapVy2Jxfh
	 cOgiNA7NY2WUbxrvYC+T2sZpDyvzbTHPORKZc+f51rP6Jm89Zqxc+qrZlTGsyBspRtVv/
	 /kXnrnCsBMihNuDvmkob+0uXGJSWMbUL4vFN+5tCCTAXBhoHxvfpT/qOmuKE2rpURe4Ka
	 IZZj9Jvn1nGGgvquNkrYBVU1rniXvX02ultshsxWnXm+YtiSnGBbbyqu+vSHY/WQiNmlW
	 B5g4DJc6J20Jru+gWLmzoeldUb2YhOX9f1hmycN80hkByQpWkBtIbDpgghDQ8Ha+r6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408003;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LNWBvWy/+WDw4cloGf3ToF+Yrog4ZFiSmI2Uo6oddHk=;
	b=yi39jkIogWigmLoHXYfdkT+eSDJTLsw4gW6ENyRU9LHmXexYIR0iHuhSrGOXA7y/0RW5
	 /47jHcaMsmyP4bzpGRHdBv/XcJFCIgtgFaGac6q1L27A+dbTunZdOJiuAfKpqZTcjrxtw
	 egHb7NkDPMcX6hV+SWCv8PDIKgkt6i8ht+pkl8b6vtm/i7tq/stcUbPsdBHCrGRDJgy/p
	 zpeRXEVW3kQU0R44Oq49y9KpIej56ggNf0D7YKn/bJx1VlAFb80DM/QvS5NSkEZZ8c7TC
	 PSX2fHt/3FPDjJMVKdpHSeADqEGjk5+tcTlRe77obeFiqlzmTfPoAneemDVWfwIpQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="a/KsEsbG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE470606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a/KsEsbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37EBC1F00936;
	Wed, 16 Dec 2026 08:00:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797408003;
	bh=LNWBvWy/+WDw4cloGf3ToF+Yrog4ZFiSmI2Uo6oddHk=;
	h=Subject:To:Cc:From:Date;
	b=a/KsEsbG0rVnlzrMcY2KglrOAuMnNeVCe7cFoN99DL0ycODzLDrWNwEvvPFYabHLk
	 UdBlkLwv5tm7eERCsaGUR4Ixi08rMT2enEHLVf2aIgXsn0uZND+l9pG38uvNPDWgtV
	 pcQmiqAJZecXu8jGEZ/ovuDNH4RFB9DoxaEvob8o=
Subject: FAILED: patch "[PATCH] Input: sx8654 - check SX8650 status read errors" failed to apply to 6.18-stable tree
To: filipp.dunsky@gmail.com,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:35 +0100
Message-ID: <2026121635-okay-cartel-8052@gregkh>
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
git cherry-pick -x 55909e337adf86980e616ee1f284751f50959663
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121635-okay-cartel-8052@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 55909e337adf86980e616ee1f284751f50959663 Mon Sep 17 00:00:00 2001
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Mon, 23 Nov 2026 21:41:46 +0300
Subject: [PATCH] Input: sx8654 - check SX8650 status read errors

Keep the signed return value of i2c_smbus_read_byte_data and reject
errors before testing CONVIRQ. Truncating an errno to u8 can set the
conversion-pending bit; for example, -EIO becomes 0xfb and causes a
channel read and potentially a touch report after the failed status
read.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-2-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index 1866e999c96a..902b794da748 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -130,8 +130,7 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
-	u8 stat;
+	int len, i, stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -142,6 +141,9 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;

