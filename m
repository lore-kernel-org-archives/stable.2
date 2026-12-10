Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933280;
	b=FosZ6mHwpJ3RyMgVKxaJ6BDTr66CPu8pRmM6zt53cOGLjQ1Z4Xolt8yVaSlybCuAHawD
	 T24XP7zUxS8CZXTP7nu3Ehdxn/IEeaef4dsgCvR3xXd2uy6Yatq/A6fE3JZPPrrgI5iRe
	 bxnSLZoHDbbmuAm0CtLXSdhCNVMGoKIGqTFvFg6Q9FGXEhwfTBra8J1xEvSmITm22XqRK
	 ozBfanR8NWH1Xxqtz6gn9363usN9VpON9xa48SAE3GbljjpKe2r5NtxoPWyOhHSOTq67h
	 LrrjSsw04A3rl0JXQJCV3yb+7YKxalbZ7PY/1MZhiAvUl3wftzrCBc0E06UzDXS3oBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B1Famu2Tqd7YWGk29AT9pv2L/CQPFKsoMmAWxIvsb0w=;
	b=5gT9GgdLFIFfkaCW2YWPfKeqDmeR4ZBXI+idA6dALEFXMH3W0q23Myv+AWEXJfktxhK+
	 PZNvzAlgtKSuPCsiuWF1CTOkISJlOc/5gQyUx2CAvczbQ31+pB9q8oEk9I96nWNhjKgs4
	 oNlMAir1Hu5DiR4u0H1mh5AbzflWfGluFDbnLT1b82j2UbTw+xgjNCnziTDOAku8HlGq6
	 4TzsHsr+0oYkwifmxGBIIn6wxE++rHR5NOEsA83nJsJ0K7IbC6/JHARpzdolDjZgGXZ53
	 8PkYiGas2wxKjahfLqkt50O2/ePsrTO0eRriwo0jj/FzKfN+ZyfrAepKbnr3e510T3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbgHpDcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04D7606A339;
	Thu, 10 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbgHpDcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AC01F00936;
	Thu, 10 Dec 2026 20:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933280;
	bh=B1Famu2Tqd7YWGk29AT9pv2L/CQPFKsoMmAWxIvsb0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbgHpDcLZh2UmyYvV1FA0mKdCpemU5eeGNe77LBFErtoa+QXebmpVE7tou2p0Mkpp
	 3CENbGMPJg4PB9OsexFx7jZaN6SmXl34A+hyhl9iEHkb0o/8JKUanXGkBUFb1ADEiW
	 wzPm65ho/h4SY4FL36jcLgK0Y7tPqHjrXv6n98IBsXY+TpaHN6OINpmj3QE69bcO+h
	 h1l0EgK4N/nTrL1MOugOyKxWFVMGwRGDArll+/hhJ8KNYRq7zAG8D77s3bX/+en+yu
	 1hlrmfPl5C+dsxMijsy2KBYVUuctYUinMTRcGdfKHEnrv77yl/MGculfuJnjN3B4eV
	 emj2DwcwXbEIw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Sanjay R Mehta <sanju.mehta@amd.com>,
	Gary R Hook <gary.hook@amd.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 04/11] dmaengine: ptdma: Unmap descriptor in pt_do_cleanup()
Date: Thu, 10 Dec 2026 20:06:06 +0000
Message-ID: <20261210200719.3541000-5-lee@kernel.org>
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

When descriptors are freed on abort via vchan_dma_desc_free_list(),
pt_do_cleanup() frees the descriptor without calling
dma_descriptor_unmap(), leaking any attached dmaengine_unmap_data and
DMA mappings.

Call dma_descriptor_unmap(&vd->tx) in pt_do_cleanup() before freeing the
descriptor.

Fixes: b0b4a6b10577 ("dmaengine: ptdma: register PTDMA controller as a DMA resource")
Closes: https://sashiko.dev/#/bug/linux-58b8113b-167a-4398-9be2-c2f3cbf73358
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/dma/amd/ptdma/ptdma-dmaengine.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
index dc6ce4a3afa9..8e2bb6868158 100644
--- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
+++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
@@ -91,6 +91,7 @@ static void pt_do_cleanup(struct virt_dma_desc *vd)
 	struct pt_dma_desc *desc = to_pt_desc(vd);
 	struct pt_device *pt = desc->pt;
 
+	dma_descriptor_unmap(&vd->tx);
 	kmem_cache_free(pt->dma_desc_cache, desc);
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

