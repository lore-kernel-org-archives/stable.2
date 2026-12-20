Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794505;
	b=FjhdMSQrCi0AsdKLWYUHy0R/3JZJd1i9fRrMspTidSCDQghSxGeHj4roWVKVtgiYgEzb
	 MCRRnVNsalwB+DsGRZd6iaTp85E2zYSALT24bZrcY9hDI9tSdeeXZP+MNMxAGHsZjjfmT
	 dqygmNbAWURXG7XtUZ5B6pGQs37lnxnSae39IeR+1xS5Om/suuZ3dqzNnfmu6h9z4Ou7K
	 zbFcECDCtXgtnV+VBfsd920WzFOWL3hdD18wZSBryu1cmsDdmHc2rAOKqWGCDpYymNvnZ
	 kqTLKfLnkDp9/GRMRlxr1+5UAFkLZNw9UmAWd6LDKuvYFf0aMcXfmEclgtuHbshRYsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ttvwzVbIrk6r1ppWvKfMTVgoh+6V33tkZpuoCAB3ATE=;
	b=yzXKHMMS5CfSw6my8rw7Di4bJeBFBBsK4kDHrulwQ5fIOqTkx1CkE9X0Z4qXbNEB8K3W
	 t5w2LUqWrRG9m+2vMT+NznY1t2OAwhpCPR1Rge1vwbRA5QBFzgKcewQOnjDOdECj8rIrT
	 pXYi/8HXWkWPo6omDQKr/fpAngOdbAiecHNeye4prpzgSVGUBp4FJFTf4Dle/Ap5XvA32
	 V8YgsNbOqSOITnD8WbUN3VTdrX+8kKlIubmrotym9dulzLkSn9uszvl5wowEj3vMhX5HT
	 CwVEG9ee8YP2IhtGrhuZRsszj+jNjryiWxnd2kB2UOswlaqz/0sLiMpSycEQSeXW37g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBAU+9w9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6EE606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBAU+9w9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04211F000DA;
	Sun, 20 Dec 2026 19:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794505;
	bh=ttvwzVbIrk6r1ppWvKfMTVgoh+6V33tkZpuoCAB3ATE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBAU+9w9bDcUCzH9HNAfyotBLXa++6vSAI8XFfzaiI70zimMBrajfK2xo7ue9QQPV
	 uc4VNntc+zNzPFdD+u/Y7s/5/PhCnFOIcs9dAF3TJsI3mFWxoLM+l0I9/eaZ9EKQIg
	 76FRCsxAjs9GI6bNgDpvoQ+zPrX9jCra54ZdznJrg9QxBQgxRj6H5JcOu1d3t58UG6
	 IRPiQhn4DXnCxzU4vz99zXA430c3dMrCYcsQ35mu4ooxvz30UNMyLObm+M5gxoD+bq
	 AFRAGWl4brWfgFkBP0ZsDO3QqZxYig6kaGa2g8h8y152jSBayyixX6fJENzeRhO/tf
	 NPLF28tJ7Qcsg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/4] i2c: imx: wait for a DMA transfer in one helper
Date: Sun, 20 Dec 2026 14:21:40 -0500
Message-ID: <20261220192118.307862-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220192118.307862-1-sashal@kernel.org>
References: <2026122013-tusk-scooter-e867@gregkh>
 <20261220192118.307862-1-sashal@kernel.org>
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
index 5ab687e267731..d1b5abfb9487b 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -437,6 +437,21 @@ static void i2c_imx_dma_callback(void *arg)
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
@@ -1119,7 +1134,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1144,13 +1158,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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
@@ -1219,7 +1229,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1242,13 +1251,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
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

