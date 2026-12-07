Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655282;
	b=pnSwf7SceGYG+rYn6zjjrxZsU+2BZp5Ad09pxrHjk8xMxKZ3XCmz4Wjkrz6Py/ax7mE/
	 hlRvCh9EkM0zQ4Ha9xrbi4AltSfZXcPEocXXtRTyrlVONP/ahkJWA70jyA3s4cwOmf8VM
	 itJol9wvs9PkuLjzOzOjKY1HfTqwPSZz55E6v/Kt2E6RkA/eTb+vNxsyR4MeaeKmNTVn3
	 pNtX+Llk0+aFGjiJMXlULdpw3za5XWKr2e9/Mx/Ha3kuwMEfhDzUysgHRu/fr3zeicPFo
	 L3qwohEBUkWVVA/xSri5F+I3TNwfl0xAfO902X1ck+7gBWHv/1oKVD+DhBSXUGvubeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2CYX3V7orDSHwgDhVG58g61GTEnZSmwcJUPPGIuU0K4=;
	b=jA05L9ffhbDaoHqHor73SBmeLGZm4LKeWkI1EK4adv+i1hlZEUUQOrz/ZFlPScPa/FDT
	 dpRg3QwicNXZwJqAsSgM+nEr2ZjHtuCWPyJ7pgW8QE51StUQmu2FxYcPb2z1vSIQYhAWa
	 Ka8DFuASCisTs3a+o2/Ttv+Fy2eO1frAhiez0Oa9QjHPz4D7oTU3VvulK0lQec8MYErOd
	 9ywViTd524Otb6dIFPpktAYeIr7L9NXLsTdW982wFywOwFDOdfURmnOPHh7bCQdlK4Gje
	 UHoBv42GY0AsYpLq2L/XAx+abnxC41oArIch4/XgQq6fSp2QmuCEUIlzDZnhHHlbXIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ovj/Py3Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97F9606A33F;
	Mon,  7 Dec 2026 14:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovj/Py3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8531F00936;
	Mon,  7 Dec 2026 14:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655282;
	bh=2CYX3V7orDSHwgDhVG58g61GTEnZSmwcJUPPGIuU0K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ovj/Py3ZnO/kbx7HXy1P1Ool1H4Uta0TwAKPtPdULv5PBFrJ4ht3X0ci6zND7AO+K
	 wCvXZIpIvjRWzaGNr/HcqkgJaOt0Fbxebm6afJOS4qwN98gLNWEQZN7MWLm1w8+xIE
	 5gX++7cGR1xI4q94LSnhHNZB3KUrEsJ0nBDP7uAuueUotWQw8lQmV91sMtGTRHUg7O
	 tLKmpnWJn1zyMGHcqgPrRL5NTFcF07gJbG5Kn2WD5C2yCk9fqjr/NDS3NLqHY8obwb
	 JVydz3dnIGa0PY9LwcE8edwaS/TOzA7qAug/V87TqRmLKk/x/4qtLHTRuyErWCI2tZ
	 6L352xOyIA1bg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Jay Freyensee <james_p_freyensee@linux.intel.com>,
	Johannes Thumshirn <jthumshirn@suse.de>,
	James Smart <jsmart2021@gmail.com>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] nvmet-fc: Preserve SG count and handle DMA map failure in alloc_tgt_pgs
Date: Mon,  7 Dec 2026 14:53:23 +0000
Message-ID: <20261207145416.3697979-4-lee@kernel.org>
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

nvmet_fc_alloc_tgt_pgs() overwrites fod->data_sg_cnt with the return
value of fc_dma_map_sg().  Both fc_dma_unmap_sg() and target backends
expect the original CPU scatterlist entry count nent rather than the
IOMMU-coalesced count.  In addition, when fc_dma_map_sg() fails and
returns 0, the error is ignored and the allocated scatterlist is leaked.

Check the return value of fc_dma_map_sg(), free the scatterlist on
failure, and keep fod->data_sg_cnt set to nent.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Closes: https://sashiko.dev/#/bug/linux-889bf776-c221-4785-b491-3f60434425f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/fc.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 2b7dc3f03912..8530c18054f4 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -2104,12 +2104,16 @@ nvmet_fc_alloc_tgt_pgs(struct nvmet_fc_fcp_iod *fod)
 	if (!sg)
 		goto out;
 
+	/* note: write from initiator perspective */
+	if (!fc_dma_map_sg(fod->tgtport->dev, sg, nent,
+			   fod->io_dir == NVMET_FCP_WRITE ?
+				DMA_FROM_DEVICE : DMA_TO_DEVICE)) {
+		sgl_free(sg);
+		goto out;
+	}
+
 	fod->data_sg = sg;
 	fod->data_sg_cnt = nent;
-	fod->data_sg_cnt = fc_dma_map_sg(fod->tgtport->dev, sg, nent,
-				((fod->io_dir == NVMET_FCP_WRITE) ?
-					DMA_FROM_DEVICE : DMA_TO_DEVICE));
-				/* note: write from initiator perspective */
 	fod->next_sg = fod->data_sg;
 
 	return 0;
-- 
2.56.1.915.g69d5ec7298-goog

