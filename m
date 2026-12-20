Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797793546;
	b=H2g4ZuTEVa+qNB+XEfNCsPgUxubvyKkYMSfdkC4Kz9qJ23wsfw2dqdF6tqn1hW6yRTnu
	 ouSilD03TfrJ5SkPphQB+D7he5vd64W8nddsmKdGvJTpA6n19sxDeS1YT9a0VeTqQyQMz
	 0Lg6reObk73XSAMNA2EKO8eBs5kOp4YhVGorBF25s7u49LzosvKW9ZW5o+KJQFoW/TkUr
	 P917VMM3xwwtzN0gSPqt/KimU6WquTK7T6vBqr7iy/+QWjXh69lfWD6FSXBf48KeR5yFL
	 awVmColyyetFyvn2dz5Bvj4Ajby9usUDxSppGOmkAXpv6lE2LwpkHaATRRzS79jtpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797793546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5tuJXgDnoe7Su4mX+WV5LhXL12j/2Gyd3lA8TlXhw+I=;
	b=XAtpKA6Ypmcz5Mdd5dfn4bGbnKFnPCVjW+IiGZls7W5ELNvZQ/3ZDEN8AkRRmR0LQf8i
	 ccw69RzeP/d24maQ4OBSMHA6BYAwxoXmwMpHnH53gK5s3TQA4W5EgmKkbxUGRG1WbQoaE
	 6gIZXfeeAiT6NoosymU6ESvAvHeJPOS6FIiE65BGq/wG7PK/TtWQ1GScvrl1Sq+3L2Dzy
	 qHbRkuoAV2wcnWi0Rw6GEri5uju+JcLn1Bvd5hY3YM0PukOTjBmweT+3TvisjB2bDpXmT
	 pHKLB0ZczQ4PLxIBKfszygyJgl5Vv1cvwRvB2TLgCIZHFrho2vNPr+8mPmysaSLFBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXImB1BE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853E3606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXImB1BE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC891F000DC;
	Sun, 20 Dec 2026 19:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797793546;
	bh=5tuJXgDnoe7Su4mX+WV5LhXL12j/2Gyd3lA8TlXhw+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aXImB1BEjyVc8/ViytcyycVnkzsl88fx7fjjfPeo9fL2YlECxPlfr7nx7qwxJtWlr
	 dwM2PZxWlNdMCqMwHhSoX5rGuzmTkn4HS8ibxLvO/halxlkCn5pyg4rlJ4JnrSlrFM
	 SSVOiC62b50U0nHm1RKaJfOxI7UjgFLkKByxooi14uLEGM5GjF1RGcVK0EsZJdNYe+
	 n/38GGL+xxiVOEL50iYIGCve3h9dOzTlb6PDVbeS7VoNKmDk/+SOcnbKmUaIqP7WcV
	 GGAzgykhpcwyrcHpqf35kUj2ld5RhjcG/PSqMrGlz8DIcNJK2lhCxCo4CJ98PQan0q
	 vbqIP2MNOu4VQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Sun, 20 Dec 2026 14:05:43 -0500
Message-ID: <20261220190538.190331-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220190538.190331-1-sashal@kernel.org>
References: <2026122013-jawline-hangnail-874d@gregkh>
 <20261220190538.190331-1-sashal@kernel.org>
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

[ Upstream commit 603d50c9660e3a1ea29c97183c4ea48e1582ac73 ]

The buffer of a DMA transfer is unmapped in the DMA completion callback
only. When the wait for the completion times out the transfer is
terminated, the callback does not run and the mapping is never released.

Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
or has been terminated.

Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
Requires: 2c5dc3ef342c ("i2c: imx: wait for a DMA transfer in one helper")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Cc: <stable@vger.kernel.org> # v3.19+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261208181036.1795541-4-mehmet.fide@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/i2c/busses/i2c-imx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index f788eaab1a79a..da13ec65b630c 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.53.0

