Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794506;
	b=FkMLjyc4T1FGbkf9zvBlw2H+Yrva1jeGL2R5evfhY+TyRz1PYI8LxvIkhWszO7CXUKce
	 ZaTeQ+78opAYebNIrWLiZrTNkTnKyTAqYPlsvG/8LnE0reHDU4t64dS8ueuiHcxCa/KgW
	 A8zXS/ucE6iXghaYyNGng7TL+iZm5td/58s86gzZZJfeSaqNb10WNDe5sRJ0tWKRH3Lfm
	 R6VC4U8oKe7mFl7jKdDb9I1nXyb7c1tb9iZYdWJ/oTR/JH7Ou5j8IwOAde47pjMlsJ7am
	 oXictLo5Zu4iohRshyHThsrZpNY2BTgdUJMAKzpM8abaCyRcL3dgMnrX+Xz+GgDPl6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fiCzpyaCl3wJjyxr7BFDXPuYkytapNYi1TcPALSpjIE=;
	b=pUjWGE7HZo8bgVW1Pxdk0CCR1TM0Xqi0zzkCG1iHIWCy3vWGX0wRlPuzbgL3r1TlruAl
	 xd4IfcawdS8UuK4SUZe+55V6A+w+bsA/8NI4kiu+iPF3n7Ii6dF1i3cQRI9INZSo2ftIA
	 5GN4ispgqhfNDxl1QENa45PWrUqoIiBN9I3ipI2F73d9VF7h2qRvhcYKkDaCK15VGYSZt
	 9OvX3KIO6K9Xp+11YuGOqe+/Tif+MB1AwnQ1rwcqhQy3DOvbSukvF4743LLuR4cSkZLsY
	 T6CMpiE19v9CygJp9SapKxVF2WwzIm4Qg/uqKVMfVLgjlOwVQFC5Ue1a0VaXyTz8qtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1hymVIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A4E606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1hymVIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE901F000DB;
	Sun, 20 Dec 2026 19:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794506;
	bh=fiCzpyaCl3wJjyxr7BFDXPuYkytapNYi1TcPALSpjIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1hymVIBYLw88OcHGJVUgfYiHGGCUguCnkVQ3Rk0P99oPdt74i47Qny/JjOfO534E
	 OH5hmDZbcGNksm7HWsg9AOwQc6hmtBSXvY4wdaKjWPASfZtqkzV7QLBiGteFKxVQ/H
	 /7YFZ+v+XhVKnA+zsk09955p43CFpyg8p3yEj/WQbxkr117zaus2rx1A/syE/6y11I
	 HJyZ7jWHIX/yBmhkl0yrwf580plCjlBXeMoaNSVNibaQmV840vS/Tz8we9ThVTmz/y
	 el4Q94VRBDJrRPy4GBs2wZFsu7yluQ/O12TFtlYn8joRQv+zgPra0nfVaEzDXAVzd4
	 6PBXnDuqm2Rxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Frank Li <Frank.Li@nxp.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/4] i2c: imx: unmap the DMA buffer when a transfer is terminated
Date: Sun, 20 Dec 2026 14:21:41 -0500
Message-ID: <20261220192118.307862-4-sashal@kernel.org>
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
index d1b5abfb9487b..f88589439e03d 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -432,8 +432,6 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
@@ -448,6 +446,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
 
 	if (result)
 		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
 
 	return result;
 }
-- 
2.53.0

