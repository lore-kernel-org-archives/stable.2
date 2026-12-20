Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747038;
	b=Btwe5lrBJzGm+r3vDrGWp6LXILEaHy7VlVo2OGiUzzwCp2uqSJOrHHc61I+ehZL8ISLa
	 9FttcWaO4HUpeEDHW8Yu5Avi2+jt9xNuFHlVFHmxm3sQz2grHOpdl3PxMbL66IFrwYQuM
	 qyEVVLqd/6o+mmcsUuT5M4OymnYSjDeuMT0PMGFTKGRZ48J4727oOLq0f/ue8yUmf6cFU
	 OZTsJFTxvDwZ/mbsLjJNp7g4QZmvxa9pCaAmlmUR1LBEls3k428NdLzouDrkqEscQWR0R
	 E6RZXjm+NBKutpmA/BIlSd3kvNyc0gVLbEgBuxYa6d0fqshhwlG85CVr9LAGl7L8KeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747038;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UjrdH9VLde1k5hqXpoeym2V/xTa5UIqFrvVRCReOy8M=;
	b=NBQ7CvxJ5PZ8ckMpjTKTtB4ZqkpGfWP5QmDzR9kug1PS+IOsfDEtu7anSutxPYWPRz3E
	 xQGY/rd+zclY0aubdxpmWizoTDAGyNB8i1j5QXaMD2KC8JfNUifN0AjhGS6mrL96c4RDj
	 zwCLwmDJNfvI+ZysmJinUeW9Dy96jxwwt074qD/rElC8TD0+ym4lz3jAElWJRyaSsZFY1
	 FhK/CM1g1DNA1AE/LCHvLRZ2gmMT672eHTxJnN5RQaBEPS5L5+kch95kAX5j89Kp7HrLW
	 Yi4W3W4xLv2iR9S7lbhYWq9SHp3cExYP4jnIH4g9fZr+TlP0yTSTOPm5p35cJbH53fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dADojtEM;
	arc=none smtp.remote-ip=115.124.28.76
Received: from out28-76.mail.aliyun.com (out28-76.mail.aliyun.com [115.124.28.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9D3606A31A;
	Sun, 20 Dec 2026 06:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dADojtEM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747028; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=UjrdH9VLde1k5hqXpoeym2V/xTa5UIqFrvVRCReOy8M=;
	b=dADojtEMijLLPVkFZk8k9cPi6CBMGJB4hDPfXx3xJ3RxaHSOm+lI47KNYTCdGNSEOP4IILr2gAmdoaKlQWbuyPU7ln2nte3oIucVXV7UqJ15u1AS9egciph2mV5eot6NJSZZ9XgeJkqBuVlUure+HtgmzjtWFs+BIuDRUxEdZ9M=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08187443|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00180625-0.00112855-0.997065;FP=11483611309053454577|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=8;RT=8;SR=0;TI=SMTPD_---.kRxSCfx_1797747026;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRxSCfx_1797747026 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:10:27 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Jean-Marie Verdun <verdun@hpe.com>,
	Nick Hawkins <nick.hawkins@hpe.com>,
	Andi Shyti <andi.shyti@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] i2c: gxp: drop the transfer state when the engine times out
Date: Sun, 20 Dec 2026 14:10:26 +0800
Message-ID: <20261220061026.1705041-1-liuc63@xiaopeng.com>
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

When the completion times out the driver returns straight to the
caller, leaving the message and buffer pointers in place together with a
state that still says a transfer is running.  The interrupt handler keeps
using those pointers, so a late completion writes into memory the caller
has already released.

Clear the state and the event register on timeout.

Fixes: 4a55ed6f89f5a877a39b7d06620457f0c4913c42 ("i2c: Add GXP SoC I2C Controller")
Cc: stable@vger.kernel.org

Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/i2c/busses/i2c-gxp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-gxp.c b/drivers/i2c/busses/i2c-gxp.c
index 6a5cef7e4383..a1b57ad9be7b 100644
--- a/drivers/i2c/busses/i2c-gxp.c
+++ b/drivers/i2c/busses/i2c-gxp.c
@@ -126,8 +126,14 @@ static int gxp_i2c_master_xfer(struct i2c_adapter *adapter,
 	time_left = wait_for_completion_timeout(&drvdata->completion,
 						adapter->timeout);
 	ret = num - drvdata->msgs_remaining;
-	if (time_left == 0)
+	if (time_left == 0) {
+		writew(MASTER_EVT_CLR, drvdata->base + GXP_I2CMCMD);
+		drvdata->state = GXP_I2C_IDLE;
+		drvdata->curr_msg = NULL;
+		drvdata->buf = NULL;
+		drvdata->buf_remaining = 0;
 		return -ETIMEDOUT;
+	}
 
 	if (drvdata->state == GXP_I2C_ADDR_NACK)
 		return -ENXIO;
-- 
2.50.1

