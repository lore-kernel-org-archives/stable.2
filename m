Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928831;
	b=kFaelwoNs3DcU7dlQ/32naGIpF5ku/Hh2CL3Ta5Furt2PXLLlaD7cJgHu+k2FxJ3U0wb
	 mNSWi0fF2yQWi6iUzPNGIPgrJXCBAQVXnHmBAoq6P2ouODr4bxdo5O3HDSbiDHchPk6Ae
	 kluL0qS4Sk05yobbcxkr6NJfCm5FHX9cLpC9tQrP3j/q0OulJAXs3h7/VTwUc34ks9sjt
	 c4Fu4yARTVxSnpswBzWL1thKSuuysVaJ2baXi+bu7v7SPNCkDZeZcvpl8A3zXptqRSiCr
	 2y2SBdZXJ2bLq0gcLTKOhBacIzaG1LZCrxXquQpRkMH3Y5DmpFa32sUb63TLK9Sks8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928831;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMGi2XbigAMU81+J+b4aWOT1JV1GHyTp5OaLJ9XPX/Q=;
	b=n73pJWk65+zybQmAByInAl8jeXhvVvlyd1OLOni4v9RQcEykXaSQIb1RMn57Qb/OXeyy
	 4yVloFYFzyRhi45cnSxZu0yDNK2LoBS1NOmCXMfhxnGQpIW6pLu2KySZSLv4VkGUI04Rp
	 nFfGlWBKDaEVdUUAc16BUx/uyqwShq79a9xhIcU7moPwyEayS3OGwZPDOu2Txt2V+bKjy
	 n70bLHTnPcVWNsYbb7ftgPaHdToWydaidkrjCScqeRQ/v7sZIpqyrohj7iAY9yLQQ4V+O
	 QsEccpjT9g/GRzMC9EQRqF2VAcrygA7yGPbTe2b0d9ypRr1jMrWSJeFgmOFV3VjOIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lUMOGeFv;
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D718F606A334;
	Tue, 22 Dec 2026 08:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D718F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lUMOGeFv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928823; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RMGi2XbigAMU81+J+b4aWOT1JV1GHyTp5OaLJ9XPX/Q=;
	b=lUMOGeFvJ2iqLB2VwwjU75j32ZMtwmHRD8r9O1VaDhd3lLRzYVLmM0C4E1fi+2WwunzoEgh9tmKhgbjfM4KutIDOMUMhmea4s6+Tl+f8luiUSp1tF3Vrn3ZB9A3dewb8Dcjl5E9qn2u3K/7AEf9C1D0uURH7knUJdqRym2KcvgY=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07731075|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00225422-0.00168377-0.996062;FP=10031617889775882106|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kTc3L.8_1797928821;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTc3L.8_1797928821 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:22 +0800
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
Subject: [PATCH] i2c: stm32f7: reject an oversized SMBus block length
Date: Tue, 22 Dec 2026 16:40:21 +0800
Message-ID: <20261222084021.896686-1-liuwb@xiaopeng.com>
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
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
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

