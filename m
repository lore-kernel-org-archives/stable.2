Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793003;
	b=4UFBWPsZihS7Wt07ICWJXsWffuibtqPFn9mVf85xfkBOvLu2G6fyDpqCAWt2nEktd7yZ
	 KdN+6xOik2z8w6NX5gROUuwEhDM56q+9Ddph3n2G9YKpV1YpXgvuzOGpbrO3xFKhB7eZ/
	 +n6YfnjaaZOQ37OeFgHX+48Nz4ZfYQVLkdLAeHUnsEPXVficTSH0Bnx11eMFuwI439kZq
	 TUgdJ4f96UbtMjD7FQ2rPy02g5wlGZGtWVA99RigDn7bMltNNcR4nlVBzIQ3tfL09ESC8
	 0+PdcLxNCGuNw9GyYbF58MRJIihnTxuLauSTuIDc9aW7nx1nPcKGlsPX7WCM/osGQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VnkccsuIEAi92OTwN7tXwxYki9nOALn45/lCI8Zg2z0=;
	b=pk2/xBofQJhTPInNDKbuf/yQuwc0aB6Cj1ASheO5VTTkY8X2SF1qcqQ81w5yt4ug6X4E
	 jMDdVjZVHXLEbK/wYi2vekVsMSllLj81p0PQVhMAicnz2tmwaecQwmFwG2RPVqIFrj3dP
	 RF7MLLLh1vWPz6rqo+gaYBLZRlkmOFHJ2/JQg/82bvVc1Fqh8qtmqGXBhipa0zwqIQazK
	 nhfO3puXGMp9jUsOH5nRzDsORX/6nisMifEMBPEs3C/uGA2Xix6OEuHCZzfO2iZEUuR5h
	 eYUSddtMKYh32qn42fNn2Dws3tBHNNo6VdsHJASE4aRokMdOQ7vJ8IVjeVGqCyTiVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5aAa+C4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B424606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5aAa+C4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A34C1F000D9;
	Sun, 20 Dec 2026 18:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793002;
	bh=VnkccsuIEAi92OTwN7tXwxYki9nOALn45/lCI8Zg2z0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a5aAa+C411ugcvB3F5LVPxXa2tnYXF0ryXIeBwWk5u+jjcSeHG0MTFQMeiiq3/JAa
	 sTnM9YJji174PFYASOKAIDtkHXuk1q21X2CLWNhBtcduwyHy44ZQIFK+Qc5gIEHiQU
	 har9U58eh2DbuLAukMViHjOTVpt6sdq7hwL+i3CJ2Hhxw7ShJIxPMNAQZxZ3bIlJ2Y
	 eKHfOU7ox589F46w9B8lK8YueHfFufcXoKc1dG3hTq7KjoiA0KHTZ+zvcTbyxiDZB3
	 hAWTsQNTHANXgBBYmiZMlklMW3Useiocjtt3i3/NILSX84lEuxYhqhc4z7zsbgNIRi
	 Umu58Nh5fDGwg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] i2c: imx: wait for a DMA transfer in one helper
Date: Sun, 20 Dec 2026 13:56:40 -0500
Message-ID: <20261220185635.134826-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122012-utensil-exert-d9e1@gregkh>
References: <2026122012-utensil-exert-d9e1@gregkh>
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
index 6d1e7f0fc5820..6b2dd0706a46f 100644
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

