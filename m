Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322754;
	b=nYZCjSJAh2crPcVuOzGf5uMITvnHCROmVlv4R00767IW+l61R+QgkZ28KA0SqW5g+yfQ
	 C5SE9QBjrsGaPhIoKfKVeYc1ch6maQS5LdV/sJe3oqMHM35+qI5w7Mwm637VoYkrOOfeL
	 nw8yW763CfRZn1bVFQm+T0OkQ/Pm5W1GxAecf/0mQatfg4wprPQ0+dmt2FsQu4Knz2VAW
	 rS86kjzxYFJrMXUQoS7G0rnhIlET6/hbaalkHFgZuNfHMB/9clp6K38sSJXDCSklauSMl
	 zvawRIiPWwUzfmM1fund0RESa6pcFDhf9RWi2qyqoNL6aGqG66ZP5mYrvQkZWjtR36g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AlKofe6no/PKmOjrmRk5fjYD+iwN03UqFIhSF77wc+w=;
	b=rATyJXAauWGB2Jbb2TUEkz2CbBX4HpgcwkjhUxxTpkkKdgAE4YBLVaKPAPFCaIq/n99e
	 07DtFN3yG0oAYvdcIcwwpLzISQvrCjG+B+godqeiO96T9mNvpkhQf2jNXAvsnF9+RcLdH
	 N97mUWS9qwmMa6zDAtppKDJqaGLtB6LgQny6svOkexA5l/sjmaEYaEnf10CndDCeEkGqg
	 5wtz6Xv6gEJaUzw+oZcriJgqk9paAjJT/OscYnEkSZXodXuA6DZPUAkfao+6FEd4vNr08
	 FFXnVQwkrH7XsqqAe7yFxstUEGL86CV007l63LlAix/AYWEJbHDwB/DnDB2FUlPgsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzHpocwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D1606A334;
	Thu,  3 Dec 2026 18:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzHpocwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4801F000C1;
	Thu,  3 Dec 2026 18:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322754;
	bh=AlKofe6no/PKmOjrmRk5fjYD+iwN03UqFIhSF77wc+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dzHpocwqXkO2Lve8WVPBmXBwv+zV7wd7KGcarqpCYbp4foc16VQrcHX+nUnXr4pTY
	 pqLNGeA9KM+goLXNtZrGRQmd3c0niDAya0D2orRiq7fRc8BteR2NmCn5jk4Ripo7c6
	 xuy2dZJ892ZjK7u+QZPdYM2w++O7Hci45jGdq6/vd2DTkYkl42lwcFcfBMGe4pCum1
	 2Oo2qZQ7Lgd+DsSWL3gRHgEHeD8MfPUECZs+iUCY0Tr91X7uQOqvqRKvqHPTvJvESR
	 lDbqwNAIY0laK1j1G1Knua5HDceBkhDqqLdqeUZ6oPA4jei1QYnC0uym23MMhArMAp
	 /u3FiRQruwTEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Gao Pan <pandy.gao@nxp.com>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] i2c: imx-lpi2c: Clear rx_cmd_buf pointer after freeing in lpi2c_imx_dma_xfer()
Date: Thu,  3 Dec 2026 18:31:05 +0000
Message-ID: <20261203183214.1939736-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203183214.1939736-1-lee@kernel.org>
References: <20261203183214.1939736-1-lee@kernel.org>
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

lpi2c_imx->dma persists across transfers.  On a DMA read, the
disable_dma path frees dma->rx_cmd_buf without clearing the pointer.
If a subsequent DMA read fails in lpi2c_dma_config() or
lpi2c_dma_submit() before lpi2c_imx_alloc_rx_cmd_buf() runs, the
cleanup path calls kfree(dma->rx_cmd_buf) a second time on the stale
pointer.

Reset dma->rx_cmd_buf to NULL immediately after freeing it.

Fixes: a09c8b3f9047 ("i2c: imx-lpi2c: add eDMA mode support for LPI2C")
Closes: https://sashiko.dev/#/bug/linux-17d925e1-8c99-4efb-a920-2c90ce2b53b5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/i2c/busses/i2c-imx-lpi2c.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-imx-lpi2c.c b/drivers/i2c/busses/i2c-imx-lpi2c.c
index ecf2bed01b29..f911b3b7367e 100644
--- a/drivers/i2c/busses/i2c-imx-lpi2c.c
+++ b/drivers/i2c/busses/i2c-imx-lpi2c.c
@@ -1097,8 +1097,10 @@ static int lpi2c_imx_dma_xfer(struct lpi2c_imx_struct *lpi2c_imx,
 	/* Disable I2C DMA function */
 	writel(0, lpi2c_imx->base + LPI2C_MDER);
 
-	if (dma->dma_msg_flag & I2C_M_RD)
+	if (dma->dma_msg_flag & I2C_M_RD) {
 		kfree(dma->rx_cmd_buf);
+		dma->rx_cmd_buf = NULL;
+	}
 
 	if (ret)
 		i2c_put_dma_safe_msg_buf(dma->dma_buf, msg, false);
-- 
2.56.1.911.g883d8bcb20-goog

