Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795623;
	b=QvXYcm/Ajw+qOlEgFJ251zTK0OKaz/CJHJGqvozuMFdT3SI55i4njLgfaQW0Qpfm3KIK
	 SvATL+l2U3LFvc9AXYGmwy2K20YZSAWbbvXHVWTXyPg9VRB4u6vhAwX1D3OydL9iUIdRA
	 8GRJgHQU/HDlJ15Ifyl3jIvjGt+ahrlzR4vmRgMcWiLS10Xhu4VsMBUK6agPjQrBwMUuO
	 FFi/rB3JWY2La5oLX1dZY+QU0qREuJpqcibgNdWANcIhWElL9XazOiZnnoyOuW0LHhkc0
	 lQVweYd+lbBW0TTEHs+Xz/QGK3f35OoNlLPdVqMlh8cFcWJGQ9XnBBMSZ91kH1EUGEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yb5nHSWFjPmUo9S/lDq1u7aJsN5ruIBR+LjrfNdrxdg=;
	b=VSfOXEsSJFPVH1h1dKQDY59AoRbqI768ybdz+Nm3l8nbAwy25tupWVMdu+mdAXNHkEaD
	 2I3zDs+ty7SPy4wG9w2dflaA0vIXf3dseTEbFyrvRE/WHxe9pIkjpF2FvJhoh/MYG0mc2
	 KCsZncoYf3wHUmhWiFCpudTnL61bII+P/fp9WutKb/RdpW1n1HVZ5UVCwDuDXqK85DYe1
	 81nL3G5ZnFVUZGlMNaJzp6hfH26HCwQOKSgENC8TfTCc+oSoUvMqYQbFkayffgRGkwQFj
	 1XhU4XdXl3gr4yNJbbWhSmPjYj4IwLj6hiqtSzRFsrSC/Pk01hd+vlMHIW2F3UorYRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0FSWhio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BC1606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0FSWhio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410371F000DA;
	Sun, 20 Dec 2026 19:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795622;
	bh=yb5nHSWFjPmUo9S/lDq1u7aJsN5ruIBR+LjrfNdrxdg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D0FSWhioVtuu9/5BQkXmTg9HHN7dUWQ0o5mWIN1Hrpg1KKhpyuugNa9lv1sbr6ygy
	 m0dBby2qZv/gkr/dHGr0HQ/7krF4qdWdsQaxzVKnfoGVGQ1n6iTZKEMcE/25BLTXbH
	 1/Xdf1xsjDHGZdYQzADWdrR9NsybUWc6IY0hJC/LTSCoRh6Yn4QemLJHF4oBM8P9F9
	 TCBYvP+y8Xomp59oI68E598ts6EoEBZ7nvhiTuoYwbSPyVi0KgcgebkksJOmLhL5LX
	 dO2is0t3tLMIbShD766kxabV7YYhmpnxbic33kA9Tf275gcI1VvPu6NHB18/D3FRfU
	 tiduirUorLPrA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 3/4] i2c: imx: wait for a DMA transfer in one helper
Date: Sun, 20 Dec 2026 14:40:18 -0500
Message-ID: <20261220193943.534030-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220193943.534030-1-sashal@kernel.org>
References: <2026122014-mashing-esophagus-7c9c@gregkh>
 <20261220193943.534030-1-sashal@kernel.org>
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

[ Upstream commit 2c5dc3ef342c1c41b5a4d1f95f6858c7f13fcd1a ]

The DMA read and the DMA write wait for the completion of their
transfer in the same way and terminate it on a timeout. Move this into
i2c_imx_dma_wait(). No functional change.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-3-mehmet.fide@gmail.com

DMA reads and writes both wait for completion and terminate the
transfer synchronously on timeout. Share that sequence in the existing
i2c_imx_dma_xfer() helper so both paths have one place to release the
mapping after the wait.

For writes, enable DMA and send the address with i2c_8bit_addr_from_msg()
after issuing the descriptor and before waiting. Reads already set up
the controller before submitting the transfer. Keep the setup error
paths separate from the wait so they still unmap the buffer on failure.

Stable-dep-of: 603d50c9660e ("i2c: imx: unmap the DMA buffer when a transfer is terminated")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-imx.c | 71 ++++++++++++++++--------------------
 1 file changed, 31 insertions(+), 40 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index e0c963458f660..c44b413c16f0e 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -449,12 +449,13 @@ static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 	struct dma_async_tx_descriptor *txdesc;
 	struct device *dev = &i2c_imx->adapter.dev;
 	struct device *chan_dev = dma->chan_using->device->dev;
+	int result = 0;
 
 	dma->dma_buf = dma_map_single(chan_dev, msgs->buf,
 					dma->dma_len, dma->dma_data_dir);
 	if (dma_mapping_error(chan_dev, dma->dma_buf)) {
 		dev_err(dev, "DMA mapping failed\n");
-		goto err_map;
+		return -EINVAL;
 	}
 
 	txdesc = dmaengine_prep_slave_single(dma->chan_using, dma->dma_buf,
@@ -462,27 +463,44 @@ static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 	if (!txdesc) {
 		dev_err(dev, "Not able to get desc for DMA xfer\n");
-		goto err_desc;
+		goto err_unmap;
 	}
 
 	reinit_completion(&dma->cmd_complete);
 	txdesc->callback = i2c_imx_dma_callback;
 	txdesc->callback_param = i2c_imx;
-	if (dma_submit_error(dmaengine_submit(txdesc))) {
-		dev_err(dev, "DMA submit failed\n");
-		goto err_submit;
-	}
-
-	dma_async_issue_pending(dma->chan_using);
-	return 0;
+	if (!dma_submit_error(dmaengine_submit(txdesc)))
+		goto start;
 
-err_submit:
+	dev_err(dev, "DMA submit failed\n");
 	dmaengine_terminate_sync(dma->chan_using);
-err_desc:
+err_unmap:
 	dma_unmap_single(chan_dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
-err_map:
+			 dma->dma_len, dma->dma_data_dir);
 	return -EINVAL;
+
+start:
+	dma_async_issue_pending(dma->chan_using);
+
+	if (dma->dma_transfer_dir == DMA_MEM_TO_DEV) {
+		unsigned int temp;
+
+		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
+		imx_i2c_write_reg(temp | I2CR_DMAEN, i2c_imx, IMX_I2C_I2CR);
+
+		/* The CPU must send the address byte to start the write. */
+		imx_i2c_write_reg(i2c_8bit_addr_from_msg(msgs), i2c_imx,
+				  IMX_I2C_I2DR);
+	}
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
 }
 
 static void i2c_imx_dma_free(struct imx_i2c_struct *i2c_imx)
@@ -1124,7 +1142,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1140,23 +1157,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2CR);
-	temp |= I2CR_DMAEN;
-	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
-
-	/*
-	 * Write slave address.
-	 * The first byte must be transmitted by the CPU.
-	 */
-	imx_i2c_write_reg(i2c_8bit_addr_from_msg(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
-
 	/* Waiting for transfer complete. */
 	while (1) {
 		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
@@ -1224,7 +1224,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1247,14 +1246,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
-
 	/* waiting for transfer complete. */
 	while (1) {
 		temp = imx_i2c_read_reg(i2c_imx, IMX_I2C_I2SR);
-- 
2.53.0

