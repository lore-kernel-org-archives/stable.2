Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359398;
	b=z/dlUN3Kh/AYV/FSTu/4IqW4FqaGk1GD9KgVLCwx9ur+OTWy1fuJNJM5pNSiy+kpV5kx
	 qIYyYWd0BXtL8Ae/YSP7nusyLktLNDpobAImSJxpZmY/yT5BK9IWGEo/M15Vtv1X2YpnD
	 dvP/cUZ/bLAFaPvglxfL9zfDTd+aLkPJk3jrof75gheBHZVz7iycwqTez3W+GItta9O0n
	 0vvxiD0ytmY1hv05yN2IzjtQDxnC8q47BXcv+6Pigk1W3Ufs8NK0JrMFvGl7x1l00M4bW
	 We7OuiAvo23fhY3iJ02nUF+t7r2NpTeeKJiLTr7PZhulHGeKf0bUFarh6JJ28AVKZAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
	b=GHZ8FmzdgQzIWQU6lQAKaBPJQI2iIBg9MvkZhQyHsaim9Mve285bcv4NVIrn0JLVYu82
	 5mVNK3xqz7wvLFHDarvmsdj+RQrcNnz9b0gWDIEbRu2Fwo4kzV2T7MQBK+FLxdnRLet6U
	 Tg7mxA8Q9QbBxa1a91rk5eHJyC5/MDOin2M9zBkaS5uYm2JDhS3HEXAc3tVGoFHygOFTq
	 i3dgbRlGqdxq/vJb397BWeGFEZlA4XB1W53wE+aMlZe4NvxQsrrkztfspZqcK+l1I0sj6
	 VNK+6KjXNeQmaTOfXMhszez2EClOH6FbtgfgpMYSsPT/8IUu9yCukWBM2SHCscLdwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCKcXujE;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B5F606A685
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B5F606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCKcXujE
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a9be758734so731884f8f.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359397; x=1797964197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=rCKcXujE7AEi11B8wRPxpwValpzfz4WtIsPEkqnAvyJjZsyUDGJUgxM1Q4k6OD1hkL
         GzmRMRcw+Pap6G6lHcsaaJY1aiEdwB/xXMlI1GloztFcdpx07abyncMyaI23EXBufBqX
         3LpCUviGVnVsBQk8rCGgMyowpP7AEltffP5cIURGxnOBVJO/MJk0A5xYrixxw9LVv0Ac
         OIEV6IjjQIwlMEnILLBszOmLxfXOJJH3EHauoo8ZyXYpPdPlzaRKe/4+ISup78Yyo/MT
         pWknhAfznGeJULxHXtqshjy6cojuKSB56t93hJP8fo22WP5hLLiB0eI7jBFiqhtOdS+R
         07IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359397; x=1797964197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5eJNkuxNNUlmXhs+jm1ZkIewPIhJ8V5sXISaHbAerA=;
        b=QewJ4I2m0p7g3xM2CYk/Y26UrfeZ0lEk2jUnz4pmISz0X6gmdeWT6tXDFlV4jbN4u0
         oYXtFpSFrJIvtLMPRwX1UxH6fHO9kXzKhBrAd5pDJySaUP6aXGSmoU9RnetNjg0Zy0wy
         tXLZH/6KR+sj94coCio3F17PRTMwmadMB6JrusAnzOVeni3bxvCrSr8OwzUb7oUIyAso
         3CJvcalr3ngyV7xDnkXTzKiY3jXxRJ4BAQQrUrd9cXol1UAv3vt4LkCxEiTEkkAYKOQs
         vblfggrTWuz6rO09yWuwz8GuiN5ASnCJ4I4ORn0rKoEOX5JW73+t1cEqovoeGtjnW7W8
         R7sg==
X-Forwarded-Encrypted: i=1; AL+hErFVzByb6OidtgeutWg7rvWR55ZTPyxCwcgZPxk3HnHOcS/dbZQFbDs7E5g2xHSbo5UI4wZAfio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWt4CGgyugII23pMhDIA6SNUd+DA8EueTSV5mVugnhDq3vSrWs
	SdnucdaaJsBo45ZothmdsCbHniX8qUZItvsda0FEwQks54+fh+Sc/zy/
X-Gm-Gg: AZFdTZeF617wzNLTOjiq6sBDP9U1Az1eOXIv95PqS+cc2QguPs8MN3VRNNrcf8jZ8Pe
	7FS8pCfABIwcR8WxZcYAE483ZlXum+DmfzmqXpDOD/6iSMMK6gjT3uGNEVUufKDG88OaV7ZneZZ
	uXARGvmlBHk6qPXxaRISRROhiTB40p5nkbRFc/TbX1byImkQyz+KcRIzDfvFi+v8PCLrWzs0U6O
	A1lNDaWjZJ/o6+tKqOaRp9EstZgcoY/bQf0hJactEmS3k/ur/8V4sRWSBM6jrxTDvx9mV/4Bl2b
	exQA1F+ucjQH3VbFGgQuULvQF9Cl+MHc+LTNzzdb8end046zWtaB6sBrXKCjnSZ8/Nf2CXDe5yO
	jMZ9L9o3+0Hl4+rL/8MxZhAryKLLupS/1D/pHbQhtUmrzBarJiVSiXm8bOFbh0v4Yj402miaIIq
	tA8AuDqmwtJm1p6uvy3BUvqTtEZOKf/4/QuxifO3IotyhYdTjhPhyby+PqbpFodBe9Z1t5OU2z2
	wM5SvZf6cJRpU0AjpKhAExBRYYTlWaEssoelfEhERONwiU9SQbmdl4XTFAqIBRG+e4POL3zekYn
	bRahDt9dTxdjm7Bg+57CmFzYN5zkXMh9eHU=
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr1047475e9.19.1797359396456;
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:56 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue, 15 Dec 2026 19:29:52 +0100
Message-ID: <20261215182952.2883404-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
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

A DMA write whose byte is not acknowledged gets no DMA request, so it
waits DMA_TIMEOUT (1 s) and fails with -ETIMEDOUT, where the interrupt
driven write fails with -ENXIO. Let the interrupt end the wait on a NACK
while the DMA runs, and check the acknowledge of the last DMA byte
before the final byte is sent.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ae2ff8689435..aed079f776f3 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -481,6 +481,9 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
 					 msecs_to_jiffies(DMA_TIMEOUT)))
 		result = -ETIMEDOUT;
+	else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV &&
+		 (i2c_imx->i2csr & I2SR_RXAK))
+		result = -ENXIO;
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1116,7 +1119,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1127,6 +1131,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1194,7 +1201,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1252,6 +1259,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

