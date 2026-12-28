Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438078;
	b=ipUmYp0Z6h+EcGuUzqJ2roZjWS0rU4bzPJpFY1yd2eVkZhb65bw6QOpoM7ZPC3GaeciQ
	 9hedpQrocpao4s7hajpGO3JVQyxsL2LMoKWFw9zbr0ZlLf4VCW4UPg6vC8TrU4sVIh4Z1
	 GBUNpzWaGFrKOGszL0nnVMTsSbqDq4k7OC35NXBSGpQOBUf7YWkkhC/lLjZDMC9kJ/C3X
	 15pjldtf2XY93cCsltn/SmS93qDHLL3twQXSo76NygQFAqkBKGCmH87qT65nPlD0trvfX
	 NqMsk+0DYMmPeJ0v/coX7uH5aJPECYxWeMFsG50KHHTgQ0FLzqmu3zd65XM+xKmH9Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438078;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=npTPG8M0BG56MwSIXWq5p+5S+3KnfeeBlswTvXfiavE=;
	b=DIsEY9sAmv1dob4/PVvXf9mKPPSDzJubnCDH/ExkT4Nndq714mo+Ig/f/MJGioJ1TrFv
	 XFNGqzPNJRB7PuHPPLzAaa+QMIGhO4fZuz1KORIpV0wrLwBsab0FxFQbgx449+ayDSsf+
	 bL88TBGh7oC3+gGeKL1XoBSH4HkjAOIAEoaqa4AQfNp/2dX9q+V3npl/9A7kTV5TFi/n1
	 mjgMvjxiNuPCJnlECMBnAe+TB892jRQ+g9+atQrcoCLjZDbZMiJRNwlGm8XmNbPtJ/J85
	 sWb9TE8FBGh/jJHOO+ymbOz5DA/FlngBnmChj63dpR0MzDA+GdgsDO/dc7pKM8HXSoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XLNUOW6R;
	arc=none smtp.remote-ip=115.124.28.220
Received: from out28-220.mail.aliyun.com (out28-220.mail.aliyun.com [115.124.28.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31737606A682;
	Mon, 28 Dec 2026 06:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31737606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XLNUOW6R
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798438068; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=npTPG8M0BG56MwSIXWq5p+5S+3KnfeeBlswTvXfiavE=;
	b=XLNUOW6RRtZjApTPPfsxEcUcbM2r7RShZa5karrVf4pcb76d279jmiBIlzFDPBtzeQiqs1++FzCtL4Nf8dXl4k4WTdcJYe04XFjWMgTxEjax7JF79gkargFTb5InBPyrb0jpg2+piMbTRmS+AjabbUgYki/C+p7fgNDvqrULhnU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07767604|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00279768-0.00221307-0.994989;FP=10031626814717923194|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kXZBRR8_1798438066;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kXZBRR8_1798438066 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:07:47 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: Wolfram Sang <wsa@kernel.org>,
	M'boumba Cedric Madianga <cedric.madianga@gmail.com>,
	linux-i2c@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] i2c: stm32f7: reject an oversized SMBus block length
Date: Mon, 28 Dec 2026 14:07:46 +0800
Message-ID: <20261228060746.4082487-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

For SMBus block transfers the first received byte is written to the
NBYTES transfer counter without validation. The remote device controls
this byte; a value larger than I2C_SMBUS_BLOCK_MAX makes the controller
receive more bytes than the smbus_buf array (I2C_SMBUS_BLOCK_MAX + 3
bytes) can hold.

Discard the transfer when the reported count exceeds the SMBus limit.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: aeb068c57214 ("i2c: i2c-stm32f7: add driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
---

v2:
 - drop off-list Reviewed-by trailer; review requested on the mailing list

 drivers/i2c/busses/i2c-stm32f7.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/i2c/busses/i2c-stm32f7.c b/drivers/i2c/busses/i2c-stm32f7.c
index 2e1cc6a92b81..c3b76efbc601 100644
--- a/drivers/i2c/busses/i2c-stm32f7.c
+++ b/drivers/i2c/busses/i2c-stm32f7.c
@@ -838,6 +838,12 @@ static void stm32f7_i2c_smbus_reload(struct stm32f7_i2c_dev *i2c_dev)
 	 */
 	val = f7_msg->buf - sizeof(u8);
 	f7_msg->count = *val;
+	if (f7_msg->count > I2C_SMBUS_BLOCK_MAX) {
+		dev_err(i2c_dev->dev, "Invalid block length %u\n", f7_msg->count);
+		f7_msg->count = 0;
+		return;
+	}
+
 	cr2 = readl_relaxed(i2c_dev->base + STM32F7_I2C_CR2);
 	cr2 &= ~(STM32F7_I2C_CR2_NBYTES_MASK | STM32F7_I2C_CR2_RELOAD);
 	cr2 |= STM32F7_I2C_CR2_NBYTES(f7_msg->count);
-- 
2.50.1
