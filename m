Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664232;
	b=pU4DGYvaB4oU0DpQWVdROm5jCh5nvk5jp6TVsThOjL4cJfw7Vmus0s2R/v1znSRkliBm
	 6ogt/9uwWgW2GzEipa5S5zuXG4xOSzEAuLoRzOqOvFtWjnPplkaJCsAd7gIg2+0sk7Pji
	 xbIPwgz3tDstXWJ9QS+Oetlxn9jIsOCH2zrTl1e4+i46lq3ZI6vyLGYLmEC42v9ZbRleE
	 7JAVIxJIr3UxEt6HXNq9RDPgQRBrun7xpAIPz6Cq6VnhdelLhZSy7Z6n485N+kJZENDYG
	 CBKHSeT036RFW3e5bRMgctmqAeD386IgUhnbbmtfE11FVfaWP73zp6N8CW4YYlqlfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
	b=Zk9Kv7jGh7DzBAxi3u3l1QDRBLdh8Jd6PpMIY/FbZUyX5JjwBwArrgKBpd9SWhlCcRm2
	 u1XWeTaapE+Uppz8IIKJcgKB9Is/C/VMcd3K2g26tzLf3XUH88CNjj1gTKYdh/m/nfkyw
	 l4sGkw6k0G/Sg1VouS+0HQbCM/qamvqGPGcbBuav5FWMV3so7NOBwMakI4I+yJtZ7Hwu5
	 jDTxGb0TXA0xoWSKU0n3gqh2Pa8x2si7fO/bppNdu4Ik9Fz4N+RhOQWx4t9ILdhYVOQHZ
	 P/mB117kKxxi0qOui+F0Ld53ZubX4/yaoUyXdR3wKXal660noDXYHUv/z+fWMcMW6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8476606A6A4
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8476606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0ivCNWV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3043867f8f.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664230; x=1797269030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=K0ivCNWVHQZ1hQYf3kjqp/zIY87JQRrMSybEQastDoLd8xtcAVmd4Xia8Faor3Jd5u
         ThT6/xSa4GJVwlhXxJM9wC6R8ibPbqvoW3YCk2qPSc3RFetKb3W9AMbG8wap73sKfuec
         cmpZbflTrm9FrwJ99M4JDzMSCUfqQu69KhW2HXIltqeH2CNCmGqsSNukHoDIWqihL1y9
         RI/84YlhMea4yGKrGOFOmhp2ZuCyzZhHMoZO3c+SV8HHtrVKBQB0uvj2X0U6z2Xe9DGG
         lvTGvApKifJnhYuU4kN/0pZhKHcNTsOrI14CTAb2CPlDCfyl2J8rbqbFhUSraaNMvuPq
         PmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664230; x=1797269030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xLpSxGAMB/1GpcHb7ZEEUoxiBlZaqFnFjzjTDYvtgWM=;
        b=F6Gz8VvLWweilrBlDxcdEYGZ3a3i3R55Xm5LS2QBfL+K7ClEQEAtGB55xN/uE485Ps
         I89AWH8K2vTw2xbB/+zCaIq2OIjOZK05kKtOuUo+PGGgP4unthTQ3/ezVmBQbRdASQgV
         LPUzx7qmqzBBKRgKXlyuMoIIdrKdJ8d0Yi/oqWxKazk6h5DL6fPpIW0ztJ2Az/rsx8bk
         FwuyqwDW0BM3VeUgdB1xSfo0lZqaiZJoUpdaWwj07Zp3jlTQjCzQX31U9vDaL9llaLpt
         /8L+w/HbIc/qJzaY3GEsh8gYQlmRBMTXPt3nstXzKJqhuM9VlVjUOsqDDYkQYnnFdb2H
         50aQ==
X-Forwarded-Encrypted: i=1; AL+hErF5G/F2suRBxD/Qy+D4zc/LExo4g4M+nJV9DLolp7h3nZcUer0rjavTH47q0OBefpzlboIlk4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKDGI31O8oOgKkCzE1D1RemI2KOPiyYqUW8mQoXPxzaJpWcWwf
	R2gm+8/r5JxGzL56s2poyfAH+NpzfQDuC0BYbiBF0b2fH8sA8dMVjSZo
X-Gm-Gg: AZFdTZdbEPu0ONKx9fUpLZAq9PeSZUOdAn1JKPgde5iWMgO2GE7NgRfSf/50SA6cFXZ
	Id/3HN+eGMb5ZtkwgH77pQZjJvw0uyXP34rRtXIyKsVQdb1f2RPY/ee1FxLadzi0WVDzjqMirhP
	PUe03iRiD2UioOpmeY/9IIXO4MXiwmd3zNJuLZ3UeZmcn1f/nxa0XFzHGafenw/ryih+lqU9dbV
	OZKYisFZ0dMNGkyuMbVw1BaCCadYe5I0LJ6DTCP0yoG2riW4NSIIRoCv0PRpnhU6wR1hwU4h6BP
	zvd4DPNKXWD2GEsx0Ipmfr7rE9hcKqbzVbg7UHOuB0a560dESzvSYfx6Ws5IxnoEDhRIIqRJeM0
	xG3MyvkishiR7x4Cg0fyemYpLX/MuT0QJadvjrMmPW1j589DnYMma2n/o7a/FyPKpyLT/PDJ4ox
	/ZOU7Iw7r8YoituUS1K3NChPC2g8Bd2ZwZKY99hbdkrd+QfGNnsR5LOv/YaZ4R7m+sIFeN2zNMJ
	mHPPMYXdujFmihS0jNM5QLNSNp7xR2Jk6T0HS+d5QN/wWh8k/rgDvMpC++zjoKHKJqEb2782lI7
	Fuv+2DyRwvcQevl69RKbfuZfBNHqp3FEj4I=
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr14763058f8f.4.1796664230091;
        Mon, 07 Dec 2026 09:23:50 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:49 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 18:23:44 +0100
Message-ID: <20261207172344.3616028-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207172344.3616028-1-mehmet.fide@gmail.com>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

When a byte of a DMA write is not acknowledged the controller raises its
interrupt and no DMA request, so i2c_imx_dma_write() blocks for
DMA_TIMEOUT (1 s) and returns -ETIMEDOUT, where the interrupt driven
write returns -ENXIO.

Let the interrupt handler end the wait when it sees a missing
acknowledge during a DMA write, and return -ENXIO. The last byte the DMA
writes is still on the bus when its completion arrives: look at its
acknowledge once the byte is out, before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..06b082c677a3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -480,6 +480,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1123,6 +1126,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1248,6 +1254,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 		schedule();
 	}
 
+	if (temp & I2SR_RXAK)
+		return -ENXIO;
+
 	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-- 
2.56.0

