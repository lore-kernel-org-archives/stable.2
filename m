Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126541;
	b=S4ozkyeHZsyBhdqmMfPgfzmv5+CIcXGw91d8ox40Gk6mR+yCOr2Hj3nyDsaobEx29XpO
	 VG5ojylMXY5XT/+7kG4GuLmvZqIVKS45OBMTQ3KknB+0+rDpqWMr9uQ8Rd0jB4Cdk5vOw
	 mFvTtBjx8oa3Vi6BHhvMA0G8WPa7nvW+6xO45n5pBZH5wVXNyn6256X0mtRm5cGHId+uJ
	 fn9Ls+1bVWC7E4PaWDHBMW/4DYmTKlvPrzQHa7M8spv/stpfsDFknA+u0biOIkeHSRO59
	 7HsiYJ73uOF66RsmMNaOnN62j9uzDTwig5cp7ksenmKwpZDG419i0donlb9EL+2KaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
	b=Zmh6kyK/axrQ7834AQ4359CqWz6s6c0SrWSvF3ZD8rq2jRzBWQ+ltn8y4epTsBnf4OJh
	 6+tUcdfSvG8bDm1MgVJWULlNgXKUuLZE7PLRJS0pBM3Y61sGUGVttGrU35tEKC5MliOnY
	 Ch5G9XmO/4R3xXwrwOLZ8gYnUsAJlGQzPRTesl+3iVH0Sai/6o/v0Big+dl1hIpmY0xbE
	 OHkpjPJSWjY2KW9rGK+pgA8g0LRcH9/olIa7imtAhH5YpEJO/daKAQAcreyKbQGMXoNDE
	 w0rnimmcRMkKLDb+bNpfW1H30LFx+cMuf3PSFd9FiPUGf2JcXBhFy+EWHC9y3jPk8RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcWUBfD6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771B0606A33A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771B0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YcWUBfD6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso334044f8f.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:35:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126540; x=1798731340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=YcWUBfD6k4CJ8lUgs83pOcayi01W2DiIEIeYUDN2AJXJqqJcUxCoYeMuExlXxbWmUN
         OImiPIdTHU0yOHN38tqkWyO0LyaRhDYq+CaW/FHo6yGPYZi2x1012uc9yXhtbfb7dq5z
         I2Os80dhUggb3/6nQcoL0OdwBHx29wFrbb1cy3Gmn+nCeXnuO904jYGkai55vcIzcf5T
         lX7TiJ1fav3XgzyU+WHlnZxGyWI1gj5l/vR2GJNVN2RTZjmzFjKBXNyGCgfDt2OOwIZb
         TEChj6dABeZWOwmBAL/Bbm3xupk6+3RCy3CgLwHa779Lv1Z0A8IT9caci3r9YGEkZ/+R
         ky0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126540; x=1798731340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkeZUgFf0wAxibO8XoMA2xsxpLGVY0busSp+AZSayfA=;
        b=p6dDtXAet5nNcDBu/MepHu5lQYM3W1Qwx4OpkDXKFpo/2NdV9z+mKoYragtCcr30vs
         N8bHYyLb5Xg8Z4mbr9q7eTp/PeRo/HsIHUM9q6nowQxKFeYkwf9sFnDKyArhCVPho+6J
         anzcL6OCptgUjsrl/Wn/qKMiPqthAA4UxdtBijWPadJu0ZfjypumoEw3ObWhn09H+1jO
         XZHbBTVheHq9CQDFD9HfLrKg/VRWKSqGpdsZSp6yCaXncc5E8IZ+TU/XIGK3OWLADl0F
         Imonu7go1m/NTbhnDfiwhRRtQ/zdcJmgf5I0bS1eRuTD6EvQRwmKIdcO/EhRLOCwPNHe
         ZFCg==
X-Forwarded-Encrypted: i=1; AL+hErF4HbUBJiFBm952KneKir+eoAhZkw8QO6Pvf19NXHorxMXwISyGHxKaAZJNrdrvPV87U2PmNbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXaWziJ/c/aUjcWKGgAryFjuVqnQRYaBqrlnwE7R17ebdVWRh/
	frLND8ygRZPiVCLm0qNh2w6LkmWMrfA2xfkm/2VBjvrsk4pxXeN8y0E9
X-Gm-Gg: AZFdTZc0Dlo9JTZWDUncrJyQE3BPTin0bV+/g9Jm2f+ru4sMIwFD3eDvrqxMyegMsDm
	GuoIGDccajbJTKKKO/pkUjCjKz7EYCEIuwbTzMys3yv+EjuSF+PssG0WRWKKnlu0DtYXZrNML0j
	EV/SyG4awfEj7btOq8SSYVN+NvrNk8RWFXwi0t/HAupp5ZqDM58itOeLFEoOvXYeTM+qBFrCpYr
	OIYXsZBU/o1kslKlT8yLazxsXniywiExdu6ObzD646Gj30pMuf1w824qbhzhDFQ1Wu3saijI1za
	sThi0uIPOzR7bMP/HgcNjFD9v01AF7GhqFvV3v4v0zSwf/lm2Prlg6eBQmTrBdDG7pqAYjKSLlk
	gBDSGpXV7/T1Eseo7AHdcZkRYdl5f6NYLHoxCENFxW4VnsSwDCNFVxhzO8YzldQpQHC1N0Yb8gQ
	UIxX67YhI6Ns3iCWXZNJRHGVVef4m380x34kRe0y5YKInOIyjj0QkUPpTYSizsFcShDqp5eH3UB
	NTH05+bMLX5bhn24SA6rEIr9KNlwF4IZk5pdmzDNj5+RuImMB+1J373L7d5tWXgl2fKo9DrK4WE
	4ue8v9lmedqJvPcXM/crgs9i1IcAhXhTN2TOQu83lsc4HEAR/UlRwNgB
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr13490707f8f.23.1798126539879;
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:39 -0800 (PST)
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
Subject: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 16:35:36 +0100
Message-ID: <20261224153537.321345-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224153537.321345-1-mehmet.fide@gmail.com>
References: <20261224153537.321345-1-mehmet.fide@gmail.com>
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
set i2c_imx->i2csr after the next transfer has cleared it. End a transfer
under the handler's lock, interrupt cleared and controller marked idle.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 59 ++++++++++++++++++++++++++----------
 1 file changed, 43 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..f7f7f33d9255 100644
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
+	/* For slave events and for the start and the end of a transfer. */
 	spinlock_t     slave_lock;
 	struct hrtimer slave_timer;
 };
@@ -733,17 +734,21 @@ static int i2c_imx_start(struct imx_i2c_struct *i2c_imx, bool atomic)
 		return result;
 
 	temp |= I2CR_IIEN | I2CR_MTX | I2CR_TXAK;
-	if (atomic)
+	if (atomic) {
 		temp &= ~I2CR_IIEN; /* Disable interrupt */
+	} else {
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx->state = IMX_I2C_STATE_DONE;
+	}
 
 	temp &= ~I2CR_DMAEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	return result;
 }
 
-static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
+static void i2c_imx_end_xfer(struct imx_i2c_struct *i2c_imx)
 {
-	unsigned int temp = 0;
+	unsigned int temp;
 
 	if (!i2c_imx->stopped) {
 		/* Stop I2C transaction */
@@ -755,6 +760,26 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 			temp &= ~I2CR_DMAEN;
 		imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
 	}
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
+		 * finds no interrupt of this transfer and an idle controller.
+		 * An atomic transfer has its interrupt disabled and needs no
+		 * lock.
+		 */
+		scoped_guard(spinlock_irqsave, &i2c_imx->slave_lock)
+			i2c_imx_end_xfer(i2c_imx);
+	}
 	if (is_imx1_i2c(i2c_imx)) {
 		/*
 		 * This delay caused by an i.MXL hardware bug.
@@ -1121,6 +1146,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	 * the ISR, SMBus devices may timeout, leading to a bus error.
 	 */
 	switch (i2c_imx->state) {
+	case IMX_I2C_STATE_IDLE:
+		break;
+
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
 		wake_up(&i2c_imx->queue);
@@ -1172,22 +1200,21 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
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

