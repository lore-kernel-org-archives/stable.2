Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180998;
	b=SRbmLK8Joc8YHhEJDLdSGG87V+iVGumWA1lq2Fj4AlgC8Xvc0HUdm5slPGJ1fkMXXW8H
	 U+PIEsfF8KQgX2p9F3U+k88G45np/E26wVd0SeJ5c7ccz5Rc09BiH8EeChAjvNzIvSjEi
	 X5aKfJ8tzoM87/aeKFcRFV1/UFEJoaBR80HBmtkSKwwDTuDOaaKsndrkzXxedHunSjqsw
	 hies/rN6u1cUjAWCa9WmwBEU+Mi7UzPjWgbnDZop4Tg6XDWjXIYt890B/73+5G6ixg7D+
	 nHGUThY5dcwxLwoPR6M50SpHIlwawa6ahru5dN0aSA48wcZyuhTgW6sLsLSoUyGVdUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180998;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iheUE+Tn51f0wl5+FmpSEAi6f+gNDeqI3F3UMKxqEKg=;
	b=Fq7+GtFs8/LFKnnhgZOagNkipgx+rwGTxcmdbKJCSGGHfPxie2Jl7EerbZT3G5AqlvVk
	 hpAPBOehne40/0/VRvMNUHTvo1ue+Qq5aORcBUz54r5ospNujjtHaQpwY6y8U/D7F+7L0
	 JnnQMWQQBCUtMLBd2c10f3uWEl20DaoS2NdBct5N6UJeUHu70n0k+MS6EwAc1ZE8sCMzn
	 B/JWUG8QmzHv9jo5vyR1hMSV+LpR8qAkeX4JO/wRmEKzKp6PqJw3qZxBxOm2Iy9XaxVXK
	 O9LPooZ5fuR1dyEqDIwAGCuupNA5Z1JDeEGP8+OPL8v3u3QsTgq3+nNZPTDIZ8KW82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms1XratR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC1606A327;
	Sun, 13 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ms1XratR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C641F01567;
	Sun, 13 Dec 2026 16:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180998;
	bh=iheUE+Tn51f0wl5+FmpSEAi6f+gNDeqI3F3UMKxqEKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ms1XratR3LRkslOrZPxuIX2jrl+pispZZzM0rUh21xb914V3brjclmUZyCq7bl619
	 LEp1/k6kB2K+XCoVrNxlGN6tapNywwoWrizLarLvgqiaL9etzmDu5fSBq7Su2iiG7F
	 WrbK1aaf3knvONG+AUCfr3wP9/qlkJnssN0gB8mesIqmcOc+m3uds/AP/kvq91bGqX
	 ZiF+zLSlloJZGYIbf3n6UkT5YsgQkClsI1fWms4sT7TmNszogcp2sAf/fdpKxuRb2r
	 tqH5EL562pxdQkhMGlgrmvJL60KU9OS+U/t4kjgDshl091Q4LvADX5eg9/N+iv//tG
	 GiPPln+DILTDQ==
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
	stable@vger.kernel.org
Subject: [PATCH v3 5/9] dmaengine: arm-dma350: Query dma_cookie_status() under vc.lock in d350_tx_status()
Date: Sun, 13 Dec 2026 16:54:45 +0000
Message-ID: <20261213165545.3432049-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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

