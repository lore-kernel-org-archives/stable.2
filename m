Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408006;
	b=b7CInjMTH61KwTpCeeVdycyPUwJyPztY9SZwO560GNPbG41m5bD5ocFRtk4l3m1CBFI5
	 KEUCrwiAdIk+K2yjpdQDdMaw3B9l+Y8pEp+3J5Rr8GGXHb7FVPfOsHyQs6zcxpGt3QR2m
	 yB+yaf0rLgezQmyxbe4n+27B3w9YkbriQyikDyAlkH2xhyg6Y+dVq8BI0IH4MD37bHoDv
	 ZWH8NKT7wXfWXzI0W3K56iML7BKqp9Ka+IdDydbTpg4Lr4sdlk3sft/1kS0CdTB2PC8jQ
	 nRTZ8qly9TvLipcpp48ef/OY2CKmgfKeVTrAKk1bghqvvQfQD5FNDMyFqKhNi9kHwUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408006;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JkVoYgWQ2rvyFN0TQvZ913vpV4s6EF5aB/UvfNh4naA=;
	b=cOaDXmoKinMKrSwr96bh9AlIxcu0TzCCgdYf8+UBahlvo6ep2XiQLN1FyagOcqeZ8N1U
	 GVdHS4rYTQxHhCEZ9YDbPq5pudSzqZqeHJJqVrvFFjqCc6fEf/5CjyYcniNeqyhXyvqw5
	 QWqUsdaerYeCSFonESVi2ba+U4zHLl+8SCY+HwgOJZ9ZcTMZ6o2DmwqCcRrBLQpXsPzxO
	 0kk7v5sGEVPCTfEyPbK6255rMBRdvtA18Jpt3mHPzfjEq8aFAgIMy7+55lMFfmkVdCsKC
	 rSYwCL7L4DUhFPIsL/4M8RwKJ3+0FEwvawVIRwLvTBdZDeEkVyktXCIItNLszQLM4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nFnEgF4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52F9606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nFnEgF4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8D261F00936;
	Wed, 16 Dec 2026 08:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797408006;
	bh=JkVoYgWQ2rvyFN0TQvZ913vpV4s6EF5aB/UvfNh4naA=;
	h=Subject:To:Cc:From:Date;
	b=nFnEgF4ulLWOC7smGBQ2ZQ/TtWpFFRtymupxkBpa4Z3N+3jSX1kuoGqPMqwUd3y9a
	 QZwOcqDWXaBIWF/SJfdOqi8Wg5EJRuA91kO+aWKiTDDTawcWNIy3LJUYIdAKOkXLSw
	 y47v9UroF4D0b2rhRKJbetzjl+xHILV7lnvLIpLE=
Subject: FAILED: patch "[PATCH] Input: sx8654 - check SX8650 status read errors" failed to apply to 6.6-stable tree
To: filipp.dunsky@gmail.com,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:36 +0100
Message-ID: <2026121636-yippee-void-b1ee@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 55909e337adf86980e616ee1f284751f50959663
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121636-yippee-void-b1ee@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

