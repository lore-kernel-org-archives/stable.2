Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394504;
	b=M34v3B9HwCCLlA7CYAzX47gl4uAV+cK9EsJi/cBG8G+BGNXRTR8vj4pj5va6g7wleiBN
	 wZCumUFZS2SAYbk5OtQu3ZfXT4LEBxLO2PVsAh6KPREHVBzl67uH0XdNeR4cRxaL+5PeQ
	 CwDqFJAaFD8eR5Vpywwxpez+hjo3/nGLQMs6J5gRIwcXRQmPk9G9tp2YVeiJCfYVhzoPG
	 W9YWnebv346jSdO6iE5tCWE4OFqp+yM0PIlGY6OFnQ9GEyl3YIcYITPBCPizUJX4mIVn0
	 iIaXN4BdIxqzggkKnhDZvN/soxxJd2Q22nxgYVKxmfw6Ff9LNNM79LqvX//u6+c3utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
	b=Xpg62vQbsntftn2pN0mFv+FlnTZ+0qjdCULqjNR74rJscf8FpvUGL6ilgmplBtG5/Im4
	 69RSxYJsuXAgzaEDLFFJQldi+QO7y69PgRWihxAAr7kAq4XRDEiNDFnUK1nYqPvV0k3mO
	 37E8RENHU5CLDn6fxdfzsetX7X48CXb2eK3Qqa01An6//TERVzV4Pvr1KprssFgMu4oFN
	 fEZjmt4DIrB1d5E4Mm+50JpRfdCLLhjAr+hEmEAmmEkF2n0qskgibw+wA3QKFpe7Wl/J3
	 t32LeOLonP85dq9kfaHLlmtmu9EEhMCEHb2GAZr3HVqDeJsEpwJH/X1KvBbkVIi7E4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fi2VS/FC";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C29606A326
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C29606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fi2VS/FC
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2064511f8f.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394502; x=1798999302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=fi2VS/FCMFP1bKAsi35fYbfpDtMc/W0j7IRK1opH4XWfyb3TBbWlAEzadwLtwNVyM8
         3IrRvm0fIfPO9Q9Phc+v9mrIZYOfxiW5ikYx/onvfgW366xHSnMd25k+XDbWuT475qJk
         VfKr00WEJlAbTzVuapT29t1b7bEIrpRNvIe1aIvCHiRjzpUFjhALqtf7ZwEbMwwypyGp
         XZ9jGERQ4TwZVo8ag0YgEeFhw8hHS2SmxLviOO/R3/KgiBQJmu8MtOwP8+oMluDlM7vU
         kq+znmehxU1P4qc2M8bNkG8B+M217AZtguogGoNyDI6SG02sfr6Ps8h8tpOb80FIvcmQ
         TZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394502; x=1798999302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uboekqwtuk1AcWh76UFxR1+Edu79NP/BdIRD0uCxwTs=;
        b=T0lpX+gE9l4HSfyrBP07Ks0/3+Nhdu3MN9FqbtQ/ap+4Pi1hf/ZGYaA78pMdh0np4m
         0V92ukDvgjlkF2Ce3hekMrD8iz1sS43JRBOUVI8h3isu8q08tbUhWKPaGwqK6Jpr4XPV
         GB0dFR9k6bi6hbZihpO4s6hF6JLGc7JlTJqz2itPIsyM+QgNAM1lpavDlR89uIWL+vmD
         +1ORwnOPAQYIjoz2LIVHwWsZJZrCmfzoy6r7LF4ZdP6MP91veFPvSMH93cut+dOPTJlw
         lozmSx27R4Xxkc7kn2V8F0GXKF/ARsr9yiaENFZuN20pECsBuDULWzM1iWr9G6D7NOYh
         ViHg==
X-Forwarded-Encrypted: i=1; AL+hErFXUb/JPUwrezgFGpzK9deOEq6tNWqN+31NMkxBuwbTkGNXh9D18M1QP2W/w5rKmqTIozV/7qk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr594mlLGtqxA7rj1PHs/j/A9cQqDIX1Rpd8M2RKEJNV5zamG5
	E1OCCj+FoazPuZBm70jB38HWLFUbc5xTI15tnLNBoxVTw0FQXabHXW9J
X-Gm-Gg: AZFdTZfVvu65IqNaGGSYK9m5vn/GrmX3RlhiInqXaDu14wuD+lMIUxBA0qJutPSO1e1
	nif6KolKQeJJqW87Xak9RNTj7MBczpgI39Q3yxaqKeR2ApWOPds3UXIdaVKO9s0r4doeEWL+eU4
	oBEwo2aGhooLuDSOyzRcnj/ea6wTTNvmyBZJPJVNnfy9s2vUGp2jG1XJ57SpF6GvnrexDDuy4oT
	PYVSFrmXawLUrxpcv7prRkm3p8Sfy9gaTIJMtYbxzIQVnjGmQuuxbCCmFwQBQ7NeXL8lTpkhs2I
	6BpH2vp8pCRqdpxOs14QsslSpW2TQhFb1eWKGoSKfxN/w+1vR34RLKQdTFpl5EPnXKkhcG+nJrw
	wFQhMI3dhJeRfqxiuycFnYWbVjppvx3vIHdhOfYTLKU4vt8XUYAGI0HM2kfuqVMSFlwFXWBE+op
	WAEAoG3PR5QO0gvi0x6nkRfj1iea0fOTKeklU02biLuZFWjTsHwqrbdi+rLaQ5UNAK/J3xa1YzK
	edXeNhc90p/GXxG0qd81PCGRmFI0pV4gH7MNvTWD3PMuQVo3qu8oBVljtd1hU2UXOgHbTG77acr
	tSgqvT8My2m3RnMZTStmW8a5moHXfeNfJC8Irj2PaAXHLMOo9oWi7ipA8WJvqmyPgnxI+TBgXXK
	mZw==
X-Received: by 2002:a05:6000:1845:b0:4f1:4df7:5270 with SMTP id ffacd0b85a97d-4f14df752f4mr18695909f8f.32.1798394502087;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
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
Subject: [PATCH v9 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Sun, 27 Dec 2026 19:01:38 +0100
Message-ID: <20261227180139.1786983-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261227180139.1786983-1-mehmet.fide@gmail.com>
References: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. That transfer
then finds IIF set and returns before its byte is sent.

End a transfer under the handler's lock, with the interrupt disabled and
cleared and the controller marked idle, so that a late handler does
nothing.

Fixes: aa11e38ce6fe ("i2c: iMX/MXC support")
Cc: stable@vger.kernel.org # v6.13+
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 60 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..d541c4e4f7cb 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -225,6 +225,7 @@ struct imx_i2c_dma {
 };
 
 enum imx_i2c_state {
+	IMX_I2C_STATE_IDLE,
 	IMX_I2C_STATE_DONE,
 	IMX_I2C_STATE_FAILED,
 	IMX_I2C_STATE_WRITE,
@@ -262,7 +263,7 @@ struct imx_i2c_struct {
 
 	bool			multi_master;
 
-	/* For checking slave events. */
+	/* For slave events, the interrupt handler and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -737,23 +738,46 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
 
 	temp &= ~I2CR_DMAEN;
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
+	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
-		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 		if (!(temp & I2CR_MSTA))
 			i2c_imx->stopped = 1;
 		temp &= ~(I2CR_MSTA | I2CR_MTX);
 		if (i2c_imx->dma)
 			temp &= ~I2CR_DMAEN;
-		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	}
+	temp &= ~I2CR_IIEN;
+	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	i2c_imx->state = IMX_I2C_STATE_IDLE;
+}
+
+static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+{
+	unsigned int temp = 0;
+
+	if (atomic) {
+		i2c_imx_end_xfer(i2c_imx);
+	} else {
+		/*
+		 * The interrupt handler runs under this lock: from here on it
+		 * finds the interrupt of this transfer disabled and cleared
+		 * and an idle controller. i2c_imx_slave_init() enables the
+		 * interrupt again for a registered slave. An atomic transfer
+		 * has its interrupt disabled and needs no lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
 	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
@@ -1121,6 +1145,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1199,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 	struct imx_i2c_struct *i2c_imx = dev_id;
 	unsigned int ctl, status;
 
-	scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock) {
-		status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-		ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+	guard(spinlock_irqsave)(&i2c_imx->slave_lock);
 
-		if (!(status & I2SR_IIF))
-			return IRQ_NONE;
+	status = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
+	ctl = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
 
-		i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
+	if (!(status & I2SR_IIF))
+		return IRQ_NONE;
 
-		if (i2c_imx->slave) {
-			if (!(ctl & I2CR_MSTA))
-				return i2c_imx_slave_handle(i2c_imx,
-							    status, ctl);
+	i2c_imx_clear_irq(i2c_imx, I2SR_IIF);
 
-			i2c_imx_slave_finish_op(i2c_imx);
-		}
+	if (i2c_imx->slave) {
+		if (!(ctl & I2CR_MSTA))
+			return i2c_imx_slave_handle(i2c_imx, status, ctl);
+
+		i2c_imx_slave_finish_op(i2c_imx);
 	}
 
 	return i2c_imx_master_isr(i2c_imx, status);
-- 
2.56.0

