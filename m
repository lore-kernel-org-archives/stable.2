Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655275;
	b=To8gYGKNjtooYIPvyfkhbqJJyL/RCvKwOadvbCLj16wmAAXA6J11wgNsLbvxKc8TCFlr
	 q79OS/ktARhqmYHKs0WdJwpoetKkwX5D9/+fvpZAajrO3IkZcvzYQAx1rHWvw1AEkXvQ3
	 nd6BDJiyLuka+YcKMGW9cSPABOZWD9AZlBPp6TqDVEkJ2jhzBXFF5f9PE081YRYTSU0pl
	 4gIw8tyElA5ro77RHURxT+f72LVL/+9vHoPeMzDZMWa4nCam+VpsqI2grLMmtVueW46WP
	 QElnkTq9jDx6N5zgnvOm6smp6pnA2gFSkgaAIaUU6RJ3a1Vri33UKOuu4O9/Eaab/VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Lhn0YLPdY/7gMrS4y8fF3wus+DIyPBXvUJOFHp7jqbM=;
	b=VFWGG7opmgQ1RSfbcC5u/emQSGZlC1vhRFqnK9IOZI6vbqASsKU2cXrgSZc5JfCx0bbi
	 8ppqMWG3DU4+EkO+XM7eiMSMZ08FKMeCMfjvo8vnhP8tpXDMRTuUfqzvMivPh/sosUnXv
	 rUMLxYoV7S0mZd8xK+wBZhyLnERuA0JYAGIaTFQhxamYEaBCmyURg/bbpv+DguB4UtICq
	 Fwrdgw+5yPYqPGEzENYBEs9FKudTPvvgIuaWv1w2yXy75qU55IeRPAjg63Ncri2ZuDkX6
	 z3tKzCu6eHBvJ3JOJ9hxbdM3sblj7OajbKr0+luNiEXPKvT/KoB79zxZ9BN0AylrDWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmTC8YXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78D4606A69C;
	Mon,  7 Dec 2026 14:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gmTC8YXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B342F1F00936;
	Mon,  7 Dec 2026 14:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655275;
	bh=Lhn0YLPdY/7gMrS4y8fF3wus+DIyPBXvUJOFHp7jqbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gmTC8YXY+8Ujdat7p1W6gs4pnnd7WCBe4isTY8MVRTIms4rx9tkvTrh/L9fuuPPZm
	 BYLU6GpR6Nrn/FA1h6Xj8RD0sqYidx/jamB9qhTIQaGLnZSnkeNBFp2yUK3dCZ44PC
	 HcDcqcZiiX05VCdtIzwYgkmxyyH3LbYkglb2aV8gJj9T+nSY7OeiYLDGe5uk7wlK0n
	 9SebxId6sDCxA5Zs3uWiXsV4w+KXajWF4MSB3v7rJW9ykV9tM00daUydg809hMKv+q
	 b1JCOWnQm0W4Zb5qGb84FAIQGkP0Mdqm/eu8hpqZQv0iWci769PEaR0VRFU8Ndh5uO
	 TUbwjPimKriHQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Rick Wertenbroek <rick.wertenbroek@gmail.com>,
	Le Moal <dlemoal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] nvmet-pci-epf: Handle ring wrap-around in CQ full check
Date: Mon,  7 Dec 2026 14:53:22 +0000
Message-ID: <20261207145416.3697979-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_pci_epf_cq_work() tests cq->head == cq->tail + 1 to detect a full
completion queue.  When cq->tail is at cq->depth - 1 and cq->head is 0,
the check fails to detect wrap-around, allowing memcpy_toio() to
overwrite an unconsumed completion queue entry.

Use (cq->tail + 1) % cq->depth when checking whether the completion
queue is full.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Closes: https://sashiko.dev/#/bug/linux-73e81766-2ff4-47c0-b6ab-aac7fdf1f66b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/pci-epf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index cd97f77d7d16..1732a3f8e516 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1772,7 +1772,7 @@ static void nvmet_pci_epf_cq_work(struct work_struct *work)
 
 		/* Check that the CQ is not full. */
 		cq->head = nvmet_pci_epf_bar_read32(ctrl, cq->db);
-		if (cq->head == cq->tail + 1) {
+		if (cq->head == (cq->tail + 1) % cq->depth) {
 			ret = -EAGAIN;
 			break;
 		}
-- 
2.56.1.915.g69d5ec7298-goog

