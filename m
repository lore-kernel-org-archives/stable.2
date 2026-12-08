Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753446;
	b=K8XQEjDXcgoT+EJ017yLnrfsfWXUB3z1PEmJYVs2g/+vm3+ybWx01W0lhAFW2EynSpwS
	 a++w8RDZ84GrL2NFlBZbXREdB754r/ACe9RnadqaYYuqJMx6gl3OlkvIkcPrBXZX/u5Ie
	 qneK+OFROARy3UovN6qxn4Wap9F/NV1qI9xBN34nLFhl+r/RCI6O5xbJAaJ+TYdYElwgE
	 He4W/c2KXcwXbyj8M+9E5Iib9wIj4/ewSbObPxNANIBAITZph48L9V4YGB0FDxmZcvxka
	 rVu8k5EF92N99Va1C9DUYYh5Jbwa62VQdIGMWb6eUDkehBUS2TSvDAZluam12152gzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
	b=Zowmd0eKWATycjN6Udxs1CU5ysTEtJlIswZEoglewQeEvFF9/9BXdY+B81FkB2pGfBax
	 8NZKL3Owpeh9tladCtuUCxvRPr3QZflfEcjtEKz+7LiDw5qmS+8J0Tv24xa7kPA5dHCxd
	 H/DD9kyGDW55F9sl9C51/4EG2GsTCrhwh2kkHmL0bsBkyoPAEg8krsfrMRyVe1byXAKVn
	 q2HvgfFh0CYWed3Ya79w8t0WJJ7zyzr18rnNPnzHG9WOB1EC+3fD1tLSswWuHKzA1COJP
	 v0taZhH/yi4yhLVyTOXt5dd9f/RrPoiqyZgiyJphl9iPYoPc20kTPhlG98ra+5jDtJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QdCe7j2/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37D9606A693
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37D9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QdCe7j2/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so25205e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753444; x=1797358244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=QdCe7j2/ml1l+bO1T3/ihYZNJH7nIMU0MG+CdS7du0MW8smZ40Dp9+th8UX2ftU9KE
         VOWzoUbEex2XZxhSfOMEd78e+z14sI7NYqIh2D8AwKuLKtzKkUamLB8PKPCFIC/vvrMW
         otCl/E/agQxxgAMqxT5iXdTs7T9w7e+XKEbqOTM7DZZznC8XdsmppBxyqWyXhRQlFbpv
         m/lEdzqLMJnlUWQ9Hobl54mPbY+Jle/KEhj5xj701KQbF1OGaKVmSFs+OZ5yTB2j84Ot
         q074ubQ+Jq0/2oc1U3va5Mbpix7J4hJ6GoccUsEfUUpx5FIWjuP44bqTWYNQ4gy6/KDe
         SUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753444; x=1797358244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU72xEIEczb8OUYUpdjYIYvGD+weQfFkqki1rllE+qY=;
        b=sVRz5oImujC/YJahnQ19YoyF8hmIGz7saW65UeBH78c96+n2D2NeLi8+45C9hjKhSz
         UqTBmYOY3UFsFSXeo8IPrzrPQiJb1vu3LXHGRlgadIQH/xEzAx29Vf2v06JoqOF7xg7P
         rbRmQ2uFbSvbRp5FRCfa3IsY5HSsswROThQROe5yHYAWM950xm5oM5LIgcAmj/Vz0S4I
         bXtKRksoz5063Pc1z+vi+hom7adHMiGWo1T0sMMpE33LLD2jGey9FiJApWIeZTKiRM1F
         efOhrIIoT8aHcHfAOOk1p86piWcpRGnrhlQS1NPTpOXTqSlAEtGc/Lbt6AhzFRuCjSr5
         Taag==
X-Forwarded-Encrypted: i=1; AL+hErEZtMN9S/qb+NjSdzbmAXO/d8EguwP8ORFrotcVXMZVFXYDcNzaVy3B1X3QAmDY8QWhCMCcWT8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CzR75IbqJ5mm7LjateX8qO4cnF+UKetVPr8ECIGlXPECzg6bH
	MeFqNeQirQ4CisbjkxP56TSAXpoIbZIBcZkLbBBJ9NZBehz4N44vzoKq
X-Gm-Gg: AZFdTZfe3057QshB15BZ5kD4WD9UUA3nDHVTkSWpo8/7+P1kFGJDaYEBKs9KZ/edRUn
	f3rIofrusNpMiJDo5C/qI33rhQCLv30iCp3K8hiuYwEyG9i0BbNZF/lUK/whxQ2cnLUzlBHsmSC
	sg6OByPsdX77H0tWVqbkBlxjzTwe+ig+Pdppdg2AbmmPOs/sfxpUFA7brJThGmWxZ78Pp16qv88
	xdMKaM5nSIpuj9kzNiAE9qiUcZQl6TZ365Hm/KMsfDBQP9i/1a21mA0NXl/nkuummbvdyhDZeE6
	pjpWoN3rwZW/JIeXZzgXMBD4XKNe+d87kfuQYf/sLrglKLfmIhanTTPJHMC96fyYYbFbzOKn8Se
	/OVIAodRF3onVK9s3MzmNEi1tl006Gwncy4Lw4tNF8Fpy6Er9H6Qbv828AGCO/NRb2/4OClXfhW
	vTzNCAYt2BbS7QP9XanLzrIv0/UQdW9TsOtLdKaD8s8qlnhvecyw8qdLpqlkoOllW3VHrnAGfyV
	uUXAoz6qQgwAWeBrNSOOn9UVCEGuuhdAbL2KVLdgmsf9u/GCqkzO/70QcCSSuMn3fzJVtSw1wo6
	dNs8sq+5CCJ1QqMBmVOnwAurxXI4GFFGwe/C
X-Received: by 2002:a05:600c:630f:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bc0ed114femr3090635e9.14.1796753444349;
        Tue, 08 Dec 2026 10:10:44 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:43 -0800 (PST)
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
Subject: [PATCH v4 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Tue,  8 Dec 2026 19:10:36 +0100
Message-ID: <20261208181036.1795541-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208181036.1795541-1-mehmet.fide@gmail.com>
References: <20261208181036.1795541-1-mehmet.fide@gmail.com>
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
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..59aa9240eee5 100644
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
@@ -1112,7 +1115,8 @@ static inline void i2c_imx_isr_read_block_data_len(struct imx_i2c_struct *i2c_im
 	i2c_imx->msg->buf[i2c_imx->msg_buf_idx++] = len;
 }
 
-static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned int status)
+static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx,
+				      unsigned int status, unsigned int ctl)
 {
 	/*
 	 * This state machine handles I2C reception and transmission in non-DMA
@@ -1123,6 +1127,9 @@ static irqreturn_t i2c_imx_master_isr(struct imx_i2c_struct *i2c_imx, unsigned i
 	switch (i2c_imx->state) {
 	case IMX_I2C_STATE_DMA:
 		i2c_imx->i2csr = status;
+		if ((status & I2SR_RXAK) && (ctl & I2CR_DMAEN) &&
+		    i2c_imx->dma->dma_transfer_dir == DMA_MEM_TO_DEV)
+			complete(&i2c_imx->dma->cmd_complete);
 		wake_up(&i2c_imx->queue);
 		break;
 
@@ -1190,7 +1197,7 @@ static irqreturn_t i2c_imx_isr(int irq, void *dev_id)
 		}
 	}
 
-	return i2c_imx_master_isr(i2c_imx, status);
+	return i2c_imx_master_isr(i2c_imx, status, ctl);
 }
 
 static u8 i2c_imx_addr_byte(struct i2c_msg *msg)
@@ -1248,6 +1255,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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

