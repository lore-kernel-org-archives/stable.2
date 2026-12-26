Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302159;
	b=ZLyTaEIIn996a138N0ajkS60Hhhc/ZD48fiqQ/9hxxftKSucp0evsAd/xmjWAuFHWeH2
	 jMdp7lnwni/ohLpi9PflrtgVUm37FbhKQhY30445eCM2dJ+ZqPAGR11zTKbp+wiWYxo4s
	 h4F+nTnlhIwQMExmIGr/hwmigfL9NmzQH/VREmJGZCqRFPgKlnLRZdb35GBsYrrHexvKr
	 yCoresB5ccQMv574rR7mSgTkX8oAx9Oz5kDvTiNLkybKFCdQShNEGt96fMHO4hByZHj6/
	 VgMlTyTRyiXcYKzYllmrPPov35r+RzZTw0oJI6ZgEUCK40m5iXtOblC7J1wa48daboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
	b=SseklIM7xZcRAlsV6Lzt3jnbrn1aVBcCXNvy+E+sNkJJJEPRTRrEETt4hkmz0ZtiCkBa
	 ztp6jrPdcLR1ptRiLTBrrhyCov1w8ym2Tf9+noGWKEAtPpxJWnUOvfYLob/v1RzDzvEpI
	 POuC9KdVqTyftbDvA+I4GcdygSqBwdeP5CR1Lxy2OB86z7t1E4Po1WhL/accp6j9UuBG8
	 l3R8DXrBIpGAUsUgrCp54krZOc2E271e+oDX7/0V9Jh7MXbPuyYhi+HJt9XfDYer80f4d
	 jc78uo5E4+arE4YL0otdaWYGx3sMaE5fNzKDJfhGLMeopzkBWyP41noZFBCOBRczX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAdn8DlF;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0750606A33A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 16:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0750606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAdn8DlF
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso27985075e9.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302157; x=1798906957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=FAdn8DlFfwpFy8fGMLIvE/ZhmPxt5nocLiFvfexld2dADw+l3JeuUuLAkbW6P7d+hh
         r17Fv9pAuo3dY1EL0TBTMleoryzCB+Y5BpIaxcO0FzdiovHv6Kx58q9GE7NTUJ31g7No
         CCA/lWirPKtV7fxqazszSj89ehk4RP0EVau4WuFRavaOKDofhE1Wu/28kRl6k9C2GQfe
         0YOSnu9coJP+3W5ADXE82g/bOkYn63xuRQI8guxGxB5U8ZtHpQ672bKoTr8MdoE1HHMv
         hNJ7JW6bJlB4XrEXaHcZ73DtS+yUUz7aNRaGY0XG5Ff/PjbXiQ4EBhqxGzDx7YWd03uz
         O18A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302157; x=1798906957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqiy0Eq0tCBi2jOaOGlxYZnj9CklQesW1fy9rKBAwDI=;
        b=yZ4qAexaNtm0JDqrWM4gDscr67mq3yv3Q3P/a7EgAzA/0DyB/eHRxTiCdlYcCIAT8Y
         txIO8PJ4s9ChB4HyvvEmMQOdltl6mMglEerSEyaZo716uG0V9YUln9EtJ0J1mbWGJRx6
         gcoI5xwFwBgz/RbZ3nZFEhdqWfWqW7BF6mud84lfYnp6jXQosaNF2+DN7obx8bxr8dIx
         N3dD6LForVMXdQv28CWlsUTNdDxCTqM6kp464UffRkn/1O3QoKbAR9urmi7mrJMJONAJ
         w/3qSvD4/ltmW334WJAeYFz4rEk69LP6zuSizJanst5ITTnZZQUdn7bWIyTXLXPO+VMr
         3eLw==
X-Forwarded-Encrypted: i=1; AL+hErEmGJyJ5MQd6Y2MC+Aps5gsyYMFzFsfsdyh1ykzzJ9lKPPwNXjTQCaWwmwSuh4d9CLox2sCVwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+L3ppIxuz6VCpIQ89VA723dD4RTATjjOxf16+xVaS+EMkXbnt
	hTRt7aVRvSBEjv/7MnPOR6rb96uV86feng+8BG0QoLQtTKwEk7S6IRjT
X-Gm-Gg: AZFdTZfzv8kyZ+L5HZbqFIQtmuuHIJslnmW+2goIXBEVsq55Uw63uN5OQDsRcUHx9qN
	6Us6aeGEHs4q2EIMaMjxj5Cmch7FnJmIbHD6KbJVvUpQ+iysYAHp27TSAKg7w5CzqBRJtoUKIzK
	RI1VQ2owBOYU50HFtPBZURJM9shbxGpBIAc4MbrV7uVj4cojOnzj24qVaWAcTCpZ95qThBuviWX
	jpR0YaCXOJXZrMbinrqxIKo+0KQVMj3AMyx0ScnNaHcX7TjNGgMFIFUcBF9Lx3HfolmLaiWi07W
	7cf8W+cdftbwGejITJIzywA0PY5Um575R3adXx0P5VD99eFZGF9E5MgkCpbcgwH6bZImuVPDVt9
	RHDTwyFr1ZUeAkLUOYhz5e6QNJu6yqfgrAETOspC3hh2Zv/lNKSP0DUs2vIoGhekmg9U+FPKy2C
	T9R2X07yNZxA76IsyJFRpZhwGRDagthrWiw0WyF+CII2UTKzEf7J/AKq7W0AQaYfLvUGtccId98
	U8u59jKPoo1+cX2OmjGvl3OlwOSerK6U3GCyLw7mPwvZ0yImCQbzMeLaDwIDmUcWaJXx6Z+z0SA
	57m4q8+1MbXM3bmuTsJrz9wvzMLSZ6L7s4yC92/DbWFz+3/nuTmhN29U
X-Received: by 2002:a05:600d:82e4:b0:4bd:a1a5:ec5e with SMTP id 5b1f17b1804b1-4bdcf8de21cmr241368705e9.29.1798302157108;
        Sat, 26 Dec 2026 08:22:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm604486795e9.13.2026.12.26.08.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:22:36 -0800 (PST)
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
Subject: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 17:22:31 +0100
Message-ID: <20261226162231.1483233-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261226162231.1483233-1-mehmet.fide@gmail.com>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com>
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
driven write fails with -ENXIO.

End the wait from the interrupt on a NACK while the DMA runs and check
the acknowledge of the last DMA byte before the final byte is sent, so
that the write returns -ENXIO at once.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index d541c4e4f7cb..f20f88ab102a 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -479,8 +479,13 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 	int result = 0;
 
 	if (!wait_for_completion_timeout(&dma->cmd_complete,
-					 msecs_to_jiffies(DMA_TIMEOUT)))
+					 msecs_to_jiffies(DMA_TIMEOUT))) {
 		result = -ETIMEDOUT;
+	} else if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		guard(spinlock_irqsave)(&i2c_imx->slave_lock);
+		if (i2c_imx->state == IMX_I2C_STATE_FAILED)
+			result = -ENXIO;
+	}
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
@@ -1136,7 +1141,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1150,6 +1156,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1216,7 +1227,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1274,6 +1285,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

