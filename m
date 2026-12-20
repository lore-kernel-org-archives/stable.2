Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795019;
	b=VGGYQTJtHuiMle9kLhU7vmVL4MC74ffZvSyeEEw+1DzNPvrpk/wGH5KrYwCxiBo2mZLD
	 eHGf9KD6HzU1ZZgluKbcxlqc7EqlPIN+RDwCHeFNwpkmR/H2FwHkBU5MXtiLoy+5gQo8X
	 T9dbl9T0/fUqgsJKnokFJQ5w8nwH9S97E5QbhabD0sHI5r6uDioiMlvDTXEBfzOujfoZQ
	 SPvmW0rBgM52eJKXZ7OxAJ9KmuSFy2Qy3XXX4M1bnRNG4xxgMN7UHN7Q/F2oDu52JRhCM
	 Vbs+t7sR9M+YTmeoRXczCYUCPHJgot5HHQmnrAyUPSO2gGfvU13iWQbQGg/aPUqG7iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CtEBNIzo/1ekkj2hEbbdngIuOmKKiuij4gX3SwCAk9c=;
	b=MMa2+n+wvmyPebg/l9aPbTH4rd8R+/ycpbIP/garDR3FXizxbkRPHNhUCy0zujmqia3l
	 UIH+PpgIhnPm2SrX9rNRV8LI6MEUCGEQs5mwJwv7z2HmVXvmOwITE+hTuVrMiZjLa/Y8z
	 pP1wEFpagvMLXx1k6R7Rk8Uh6UumoDGN1HmhHIYYLJ7x7eGo/+av/Ye6c1HBZ1yrbhjJZ
	 GibR7yMPwRvWFhRTxUU4oO6b41JNqsL6fb5jKrKFt463x6z6YClKWtFrrGI73+hv4u617
	 yYDxWEXvGshAVPzF0rYNGQB2BL7nsSWWBvLwZH+XTqhj9Y8PJp+Q4U21dmr4t6B8Qew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfQTOlR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369EF606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfQTOlR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BDAE1F000D9;
	Sun, 20 Dec 2026 19:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795018;
	bh=CtEBNIzo/1ekkj2hEbbdngIuOmKKiuij4gX3SwCAk9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UfQTOlR3/7j2kzRW7HtQrR6rF7aK7MWQHOvAEcY0il8ZAha46lGpg/uH7Y13thmo+
	 +9nRekstDzJeG5LARMbMe5u5Cavghv8bC4QsvMORkILbhfohiJwd66WJX+3ic+KPaT
	 dHwcQlQnPGtVmZoe2ihM32PTuS6xCZ+dYRTSrsYbeUdeTmNqhwZrZw/Ew75g9JFst9
	 mNCa92gW9Pr4hon+3wUT7MsPyKbWbbJKw/M00YmaVXpSxh1idijeKPHsmHsOiqp9H/
	 CasP6Tliqokj00EBNyfczg3B5JgJnkqP6hiqgqJetPrrplqvPt6WXbHWpRCgR9mi2Z
	 acslAFyQB+Zhw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/4] i2c: imx: wait for a DMA transfer in one helper
Date: Sun, 20 Dec 2026 14:30:14 -0500
Message-ID: <20261220192953.499987-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220192953.499987-1-sashal@kernel.org>
References: <2026122014-smoky-twiddling-36da@gregkh>
 <20261220192953.499987-1-sashal@kernel.org>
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
index 0e060120367d9..de2b68bdf8e87 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -441,6 +441,21 @@ static void i2c_imx_dma_callback(void *arg)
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
@@ -1123,7 +1138,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1148,13 +1162,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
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
@@ -1223,7 +1233,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1246,13 +1255,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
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

