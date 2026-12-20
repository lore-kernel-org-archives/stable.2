Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793545;
	b=5QJ15nIWyJcGVB6MFKffSJY+EITZuDseESXQZbWlueH8mOFO+auRjEO9wg8KjUGsteNG
	 L4UXkpcRoCCxqUyb1uaHPPRzKyllC2zUtxdTKS942hJGaeqWHKpt4i61CVIj7+7i9oNih
	 UIyPnD0Jk274icZD6UV2c4rbNFO4S7txG/OThK3ZSqZf0/apYYUgvdtphnDWq84NoC4SD
	 405fJsNPBGltNN7bo+yXzjkwirfwuX3vnQu8lV5KfcFK24/+KlVLtWKaIQSEKQ4SuZh+9
	 Pc4odtw5E5IXd2WKZLGD2QkcBMEXe3PEm9Kauw33EJ3A/7ljUii3qSIBiqui0FcKqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OCYySwBsCUoCi10Dr4I4rUZ0hvS59HPX4Uo5z8ItQYU=;
	b=hOLgZhs7dtJwNLxsz0jimNN/YxfvvJU8LJZYIZ06xdtY3ZzztuAz7vOWRQmzefRWYJaa
	 XnqZGkWna8ekgbbzsO5NPeR9ElcvAkyiDLWKaQEoiN0bM1mFZFErHpJvEKCC1RiVBzVRV
	 nhDZ525+mA9NbEXtZR9rt+PeHw5aCtuEgjfMW34EQgt7zAAriHt1wmGKz+cv5svShptAu
	 REBypmbHXCxo1i5Nr5tm2rqwG+4fYa2dEUSXyGIADtwqFmHhKqZmDWUV6nJWTI42IgQaz
	 sXu1zdHZ/POrhtb0zd7tUNoT9/ngEJdHbOlf/7+EcUV7MFMsQ4pHMbf6ZAR7vJdGnTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXdwyhoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFF7606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXdwyhoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D927B1F000D9;
	Sun, 20 Dec 2026 19:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793545;
	bh=OCYySwBsCUoCi10Dr4I4rUZ0hvS59HPX4Uo5z8ItQYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXdwyhoyI/PFD7RYvHwO0Z+9BYy7h4vNqAeRd4dfRl4DuWQcgaCdhQiDVkI44xjni
	 s9xtM1C5uoTfTz0vgQGPXkR2Bddy1J7X/3ntt49657ukBA5onA1govlK7rHxQuJkVn
	 C1E7KNy3N+SzFcNiWshAJVzcByFf0a0vYQpu6qHU88NVjVn4OMz5l0nMvOBATgieeG
	 XIaGuntpmlWFKsN2BCfZkdogOOwaDmkPRw1yahw3BcL+s66fNxqtpCLlqQmiWPKo41
	 RvfqjvHu+RAuWo3G6PNkYRZ7q+luMTNRZtGN3QpzMB09uO25rwgOz8qU7y4jSUrvpH
	 MG1UAQeBZVd9w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] i2c: imx: wait for a DMA transfer in one helper
Date: Sun, 20 Dec 2026 14:05:42 -0500
Message-ID: <20261220190538.190331-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122013-jawline-hangnail-874d@gregkh>
References: <2026122013-jawline-hangnail-874d@gregkh>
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
Stable-dep-of: 603d50c9660e ("i2c: imx: unmap the DMA buffer when a transfer is terminated")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-imx.c | 37 ++++++++++++++++++++----------------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index 4ea36c04fcb74..f788eaab1a79a 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -474,6 +474,21 @@ static void i2c_imx_dma_callback(void *arg)
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1176,7 +1191,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1201,13 +1215,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_8bit_addr_from_msg(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1276,7 +1286,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1299,13 +1308,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
-- 
2.53.0

