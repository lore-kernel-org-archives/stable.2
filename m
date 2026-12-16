Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448255;
	b=UUb0vLvrsfcSkhI5L02kf7w3CZTxbcsBj1BpastveQy4kHJWOq1U03/CFpdCE80dFtdg
	 ZtdYqSeJqQ3VmrwrkcbUKnxaY788LbsuE+xnS9pwuJmGZcbNU29UStkaY8HexW9k5PVSl
	 U35PAcj9LcTt6kGX4HzLParlSshIDIirGl6+XfqQe/KzYSwAA1thC37MQQJIs33tmndwE
	 RPzMU531l3FQvCVuf4uLe+85ccO2pPvNFnpJX4AX/o/frqMmCRVG8Q7I/w/RpJqxq9UFa
	 NS22B9mAFmTWAg4ax3WCIN0KLgnb8cNWvlhbfH+XjtllgFCZn0Spm0egvZq5kx4kGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TbCejWuVG3RGofOgTnO9fmegAqAO92NCGguTM9R/MUs=;
	b=KOzaMMjNLHNE2QyEgTSA6UyjQm5jqznBB9uTiEl/XM5VFOEmOspRIHGaViI5vb7TKSM8
	 s5EZAaODCWNqQty4ZKMtIDRheI7kAnSZn1YUNJ//7bo8VSo4rXwQQHwsSUT3VXvqWRM8w
	 XUwdo6Y+wvpPe5G18pyB7MClgPH669Q+x+auYhr/RcK1DZXNMDiXSin12egLn4fRfsR8R
	 hoj/NjnJ3PjQ+7wO1+Gixf7g0ijGcBJnHRoHfjOC1O1sfN+uoZ7wPFsR+BY5lc+UxkPrO
	 7wYLMUOYMATZQtg3DhUttAPs0bYLtlVa5EiMiQkRNEX4ahfKuLt4lO8h1qwO2TUjeaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmTUUlAA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF50606A32F;
	Wed, 16 Dec 2026 19:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MmTUUlAA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5134D1F01565;
	Wed, 16 Dec 2026 19:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448255;
	bh=TbCejWuVG3RGofOgTnO9fmegAqAO92NCGguTM9R/MUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MmTUUlAAJwgzYCNFIYEtiffzb5tYka/f4gdBSeIfWyusraFgoQq2xackOvX5hXmaD
	 NX8OIUv/mOSh8h+jjBPE7qi5v1tgLQbr8GYZAoDscITv57CzAG/TAUyZ/OJWlsjDmq
	 VRiugr+DLnsgk8RsdLNiV6gR1kt/5/SznEGTSUqYtfL85y7vc1S+KhPWoOima/nHdq
	 gqBNvbxSTFnC6QAbBnGowwd9aykPLPSqIaX2MgW3rfRl01Btv1CV2h9SeRwzb6XqFw
	 7NyIZg51DlsrnpzoZDnK3ASt8pEtXXJm04TQsgDsIAmTB+9h7sa2hD2hzBWTnOKBbF
	 ZBWZ4z7xosIAA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 5/8] dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in d350_tx_status()
Date: Wed, 16 Dec 2026 19:09:08 +0000
Message-ID: <20261216191002.2963792-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

Calling dma_cookie_status() before acquiring dch->vc.lock in
d350_tx_status() races with d350_irq() completing the active descriptor
and starting the next queued transfer, causing d350_tx_status() to
observe a stale DMA_IN_PROGRESS status and falsely return DMA_ERROR.

Move the dma_cookie_status() call inside the dch->vc.lock critical
section.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Closes: https://sashiko.dev/#/bug/linux-524816d7-ed1c-4f2b-b4c3-65a7e8bb45a3
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Fold Reviewed-by from Frank Li
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

 drivers/dma/arm-dma350.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 9bef78c2df81..9166ad65ddff 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -381,9 +381,8 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 	unsigned long flags;
 	u32 residue = 0;
 
+	spin_lock_irqsave(&dch->vc.lock, flags);
 	status = dma_cookie_status(chan, cookie, state);
-
-	spin_lock_irqsave(&dch->vc.lock, flags);
 	if (cookie == dch->cookie) {
 		status = dch->status;
 		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

