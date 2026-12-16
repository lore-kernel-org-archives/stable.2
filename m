Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408009;
	b=mRuFdlCYDfbIY0MODuI1iqlMn7a7jpPN1k0NtyrwndXmn+NcPWWS5pX4wkKpF/VLrVJo
	 DWXL5pA0DijTSX8XtSSjKVkF3aDQWYkJH/G3xN3VfTAUuSIcstxll2whpuiOZBm4dHt4q
	 fVUe1eqHPxG1fpWCX27Q24+IQJvs8n4bKXCLOEn6Fq0cjvgvh/G1PvJXxdxot/jjpbDhQ
	 60e13xv6uzcSKs704OSNL21LCf18b0aCxDeTWyNIBPbkV32X6snVoG5y1TZXtr2L+xFAG
	 u1tfUmEQB8ogFQfv6QADi26vPRsggdi9qDgPu6WGUp+6ODEfMDzp6mgZ+E8RzcGMNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408009;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=V1nHq5VDzYVJbDruz+/e/eIdiE3DSBnq4PcOCu9QYc8=;
	b=oA+xHIN/TTFsBCYvMjom6X1KNxsSm/ah9NzLTsINpZpvE36pf1FTKXJl0ckbRvmstJmu
	 wwwliJgcZMshQZzumqxPg2hkJhxle+B9snGFIlvm8SUY6/2ZBIrQ/FAJTTkZkHhCXmoaC
	 DuI61jzw9LD5i4ZVKrzovQ9reGsRVse2mjNf/BZFdm4xW1gNY1n3BW7942OiJh7Z+n2Am
	 +ZP4O3kEYOF+izi1q3MDql688ciUiBKG8HS6RU+wZZ6yKgIQ20XkVxLQ3iziwg93QKaCV
	 D4AcQXu2O5aEdFNSjDbNP57szmflMy8yVpFPqcZ8Facy8d7NxX1tDLM0UHCzb5rui3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOMM6Rbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EAC606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOMM6Rbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27431F01565;
	Wed, 16 Dec 2026 08:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797408009;
	bh=V1nHq5VDzYVJbDruz+/e/eIdiE3DSBnq4PcOCu9QYc8=;
	h=Subject:To:Cc:From:Date;
	b=IOMM6Rbdeh5IIVvMDj4Fh6UY9HdY23tdpEmTXUld8T7p6YxnrSKX39qFtNqyBooZ/
	 RhaZnEQuxfmtAPMLLsu0j+w9cD+91BG/77OO3sNWn/GH9gym45Ow4zP4EmkKw3Vjx6
	 QzZanOaWLGGxjogRCvBG9+JW/pqCBqLQdr9ObbIg=
Subject: FAILED: patch "[PATCH] Input: sx8654 - check SX8650 status read errors" failed to apply to 6.1-stable tree
To: filipp.dunsky@gmail.com,dmitry.torokhov@gmail.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 08:56:36 +0100
Message-ID: <2026121636-untoasted-fringe-fc5d@gregkh>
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
git cherry-pick -x 55909e337adf86980e616ee1f284751f50959663
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121636-untoasted-fringe-fc5d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

