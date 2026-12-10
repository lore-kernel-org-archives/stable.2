Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933306;
	b=rWV4e1vVbkS3KDUDibj/ZybRc8H9/YNYHTJAUAdOwTWPUMWqifibv6OtWu/nZOgIkqrE
	 E/f30igvMFdiPc0F38njvgnOpnKF6CuRsjcfd0uDy0zARc8meiG7jJG5CDQextc23/1We
	 afw8DTK5SeiOP9IovVN1KL3HcWWyGOp0NT4DH8G2naS47InZ7GUdVB38TrlFO49wSop7x
	 JzVQLJsr1B8yZjyeIC8bIrl2Cjcd4ZkkDniFRuWlfN6eGS290VMcy0TKHF+dHMY9LANgi
	 miQkpSkgr5jT9vK7nIggqedoGYw/3Csq4MGyWue0mdTqbIBr3Tk1OICNNN8mGKeOS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933306;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sNthx4YSSsX5NANVfux441s96wM05LVlISKB2/Vj53s=;
	b=fZgSyCrNVOuKHIcarvRH4XxxmdhcGWG6YBob2LZvOh8cQJFdJYqvVcKMc368eSd6QS5a
	 R6pMGRbkYapM2mZMqeUd74e8gXIGhXMnGZFWM3ukBXslHIEowKiqeoNihBwdBJD7pXCmh
	 UW4Mim0001GSy09FOCXVw3uEfInpIZuYZk8mEoc28u9iPUw3GeMwB84Lw8T7Yqjx47Rjx
	 FYE7XYWcW2PWk5KJ3LoKLVFuICxF4Gkpubf5o7IGxJIH7dYmZq1ti3GioGaAMUGM+ynkc
	 V7Wgyxd/lR/pkFl0ttA6lbBDx4x1YCLMQQ6auAGvVBzH56zsXbpv0INRQLmIOGmJT9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQTPSt2E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C09606A682;
	Thu, 10 Dec 2026 20:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQTPSt2E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B783F1F0092B;
	Thu, 10 Dec 2026 20:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933306;
	bh=sNthx4YSSsX5NANVfux441s96wM05LVlISKB2/Vj53s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQTPSt2EtSgVg4o4oA6c1vnM0wgzJTlKSiiNrQxEJv8pxZq9Pxg8mBaJTUs0XCkAM
	 /Mr9yvQotS8omgE251uUiQ1w+Sacnd9cWz8ud8zlvEBlJGqbuvqZG0v45uVM/wzgdt
	 TrkFNd7NER6iRobuBayRpCxF1K7I4nPtIqywzcBr8Ul7NCL4k8CDld7h8srckAJ+uR
	 HyYLYxhaECcATNiacLyFLZam7MK2tOc98DzPXGTV9EKyvpT32pcVvvtLWHyKzLJfgD
	 s23P0O8hSZ40spesBsIuK6qM4PsbCPGUBY31ZDpzvB9Pv8RxLNNCZliBj/uw4LKj+R
	 lrfxEqX8PLaiA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 07/11] dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in d350_tx_status()
Date: Thu, 10 Dec 2026 20:06:09 +0000
Message-ID: <20261210200719.3541000-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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
2.56.1.987.g2ec0ab4260-goog

