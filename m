Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195299;
	b=0uNAPIBDzbGHGgUInZtLufJj/FjgissYSemFbLq0H07w1txYqG1bDBeu5uU5iE5s1VGr
	 XuAjdhtRIj4ErTU+PSicw1t6nYv5OMaCDrT3bMq2NkeuiwqIN7akXdq/iQwOpxjCfrXo5
	 pjyG+8XmAul7dVbapUHEV1Xqq4Uy2EXxVHWKNwNud7QdkBxZAkvTFPbLs4YnAAybmL9Tc
	 zwi9Y6k1CW3DBTQzrN3OBlxp6u200mPpiIODSVi2frk80s7D4Dr5AuIblB8BAvFoy+/vz
	 X1I9IFgorBNnMWO2mNYMoqgSqjrlTrVKPypZniZId+irmRWqxiiqPY8i3sL6KESJ4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
	b=2oKK3pR4Ybk14SvFdmclJkeRnMZ35YU1EHqnH2vtI4feT6TrwjwYXqr90SJArLFybQE1
	 PJ+drEdjnf/znFhCAOk0xeu7hTKU8KaLNAOFgNn1Kn6bd0qlzGTtoAAVX9Oz5kC6ndPEd
	 GSji+ygSEdNjevpmvfX6TVwnL2/JANQ8LhfQUmE+tKEC6rRoeRxv9vLTAOgfBRUU8Gg8X
	 jc6K/3Vk2o/BxpVJEc+ff8CvMXSaTi8hIgqQUgxd1/hlJR51ckrkMg17r10bMfnFFuUYn
	 oK51VEiH9jA7lkKl+EGjtRaMary2rjtqMXA4JLokw/EzwwgyTymvXPCoiUWFK9jHDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27D1606A684
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27D1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWO0iASH
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso31918555e9.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195297; x=1798800097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=hWO0iASHbtAXKUZhyRfO5YBDagP/Wl6hOObs/GMpnVklSIEs9zTXlUSgeBas+JRrG5
         Wz6JEZnWnhsxk4xEvoMeqow8oJwCFVJan0+oAr7i8GLaYX33s0urN7GNsnWScR+7Ok67
         eKvu8R5OGqeED4RHYiRrdLdjdR77c+3FZVi3mskWE4kGHmXZAF7/wvAJHpi+8aq5Rvvo
         O5fXnDHpzhj+8yIwAvsJo8Rq3Tdt1smIkE70rM0WIimo+aChjBevTdoE3Olq906vPOwx
         R5aybc5kvTd+s6kPsL6Dvm9gAMJrHbsVHBvBrE3S/yPrivbtQeWAggSTrdkqusJSwm8a
         i9SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195297; x=1798800097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2L9y+0Z71+ifoADp+kP/dt5hToQAqRjRHky5Ov5gteg=;
        b=UOV2fMgkC/SoBcmZEQ2QBI9Gtak9tQw0P+xFMG0meJ0Gz/ZvwH7EDvQm0MHQ/FLKJq
         2w4M1v/Q9q6EPTSVkg6H3MKbHMDND01DeqywEWRA/+B0dq6F5qNcV3UjFNe0kdyHI8Kn
         3vsYirYOrWHSsA0ghuEzJ/uLwkWhkxPcAYKY2kJL9CxShaAHiNBoceFjPWK/kZHx/rE5
         p85Pj/jXgXtOtYuo6xF2fnsUVBLjuHLcS2GvrVMI62W4+skjiNgPVkir8TbDRLuqssRs
         1IS4AAajMwTvqSdcLXXQACWgZFV8wMFE8u0cbRS0pwEoTMPHEgJl+/tdzQS8zP6M7iKv
         qIMw==
X-Forwarded-Encrypted: i=1; AL+hErGAuFtzhDH0ota3VZoDJ8coXOgNxo2qLDfO4ydIvS2EnYfHbXsnyMXp28aSx6dkUKgBQnhTeOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDLMq7VEZAu/x4hY+cq5xjq+Spo44Ab+nM1baaOsDIetMABdz/
	fI30DqSIR7zhK+pt9t4A6LOQKh2tAPgScrlPfbqstRbZrMorygyqqGN7
X-Gm-Gg: AZFdTZeP5d04O7VVcp4kDuKqxY2cOqaY9edBBSTgnjx2a4WnrTpAA949iO+dGck+0Vx
	r6sTj7OMSYx/qeS7wiJB0YlPbQ6gqB1K9OdHfur65fhiW1Cmlh1LwQxwjK0Co2odk3Fp7ZC1sIK
	9UnP7piPkKjphICJGLOt9TvttyMZgLWRjzRORm5D1dNajxejJm5vrloqElWxOJF5J3E+9hmvCQh
	lYk8AEcYAyz970IN0m9m734MpXltGJQ/Jn+stw4gh3Y9cp5L1r/MLjeKi6r1IK5yPwg0NQcj+MG
	aqzE82wrgyWiCDBPkkzNCJWcCjgrbPXLIZOSpAJTwCxETh469BOjacq2SBf4jDsmrFDkPUaObsa
	2wCc6VlQhh3VdY8WTPFBWuGkkEbopFIVtYxsVA0gQjo2tc0kFVnn7yurMVqny+HQUUB/YLwer4c
	X8+oxBWDy8E5sFE9LBu3tpazXYCkzPCCAbWII8krM2ju1lOg6i2FS87G92Ogeeai8vfDr3IV0A8
	m2AgUBB6mKQtw3m8cJs3MFIojDqqk0T4ThQh/nD9kpsb8bLa+YP3Dkvw9yWE7htiIojAsyOrsI0
	88rawFalkMA4lAEAAeYaXpgIHS3QD+mvcWDUe/ka/pak2d1zxFpBVjKf
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bdcf8cfb56mr184125995e9.25.1798195297136;
        Fri, 25 Dec 2026 02:41:37 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm57155215e9.9.2026.12.25.02.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:41:36 -0800 (PST)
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
Subject: [PATCH v7 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Fri, 25 Dec 2026 11:41:33 +0100
Message-ID: <20261225104133.1249134-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225104133.1249134-1-mehmet.fide@gmail.com>
References: <20261225104133.1249134-1-mehmet.fide@gmail.com>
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
index d0e2b5d2edbf..7c0359a8a087 100644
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
@@ -1135,7 +1140,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1149,6 +1155,11 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+			i2c_imx->state = IMX_I2C_STATE_FAILED;
+			complete(&i2c_imx->dma->cmd_complete);
+		}
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1215,7 +1226,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1273,6 +1284,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

