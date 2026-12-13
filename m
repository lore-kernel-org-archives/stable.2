Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180979;
	b=DJRrCIlJwGLv0EbXf+cDNoceih6IoavsEHiANMGfuovo9NwdlU0INm/jlt1iUqpmy+x2
	 OJfj5HYXLcXJBjP9ScUK9enKQVXVaeOmOY1JXC2mNiAqZbLr278eiwxcNoZ5GPXpbt+h3
	 Z+Gv/wo3wwAXC7jGvH/iABo6YyAXKpm2V6weYcAT6qYaZVo9WYg2QnmSGXijNN8sa5mL2
	 tCVhLoYVUWhrHR7mkJiS671GXbUud1yXtz4+BUM1v2yK0IQcQP2hjXSMj9Z73f8owjuGJ
	 ozew37U+OXlBrDVmexwcHEry4anv/1CabsVi8bGE7Hgq5cT5JAaxJfWxrEGpofUa+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AKP3XZqRGynBLsYQAFd5QusCYiEY+7IhEHs1aCNP1qI=;
	b=xj1/iwZFBAsk6jqRsVtbpRdjbvUlbmxdb4nrtwWsauTLmYsZr4VHeqJNWQSGcvjx9BPk
	 +UTowaVqDM7YAYWiGPIJiLb8Hnay+y+jYi9qk0vbapCW2w2W9D8nNDN6pYVivkWCNrN01
	 LofhR6NIWHueThM0nVeXPhQLLZeSz/Cofe7vgBMkONHw1k634qBtl3t06VWrUXB10t+bx
	 tvCiyeu0X9LGu8zd1Ij1gt5p9fejgFbrknnathiDr11x59FgtztYhLOKgHJ8UJOwb58iG
	 6+RYFTHKsWM+k94LUo9KvyS2ttweUuXOGPKuisNzHd9Zn386saBKxF9NvRcULsq1/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOmx5LGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F70606A330;
	Sun, 13 Dec 2026 16:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HOmx5LGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705091F01562;
	Sun, 13 Dec 2026 16:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180979;
	bh=AKP3XZqRGynBLsYQAFd5QusCYiEY+7IhEHs1aCNP1qI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HOmx5LGjexNTsPOC6zzmidlKR3mGU1LYgRs1j/ock1LarLEcQPrP0FdAF+1urcfSd
	 k/dcW+nuBA0fhg0lgs/UTCFJsTortHy5z+lgz1hMnx29scM82r0RUzZxVbFNlzznsZ
	 5yK4zbO0LPhA6NpihZ7wzqbu8utdhg/JWWXeQmnFImRwLx9iLkfWtCgsO9eWNVcYVT
	 y4rgjEFAIO7wPM8zACPfAlsxCSBh5z9DPdA5iZanuF/If1t4mqiSFgU2u8hYP1cvT1
	 vu8BreC2xdzQFPztkrtRJsUscgONi/cWpEP4/l6UqaIEhJjuYSyiC+EKvdi9kuM66X
	 C4KERKVLCOWfw==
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
Subject: [PATCH v3 3/9] dmaengine: ptdma: Remove completed descriptor under vc.lock in pt_cmd_callback_work()
Date: Sun, 13 Dec 2026 16:54:43 +0000
Message-ID: <20261213165545.3432049-4-lee@kernel.org>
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

pt_cmd_callback_work() drops chan->vc.lock before calling
list_del(&desc->vd.node), racing with concurrent virt-dma list
operations such as pt_terminate_all().

Move list_del(&desc->vd.node) inside the chan->vc.lock critical section,
matching pt_handle_active_desc().

Fixes: 656543989457 ("dmaengine: ptdma: Utilize the AE4DMA engine's multi-queue functionality")
Closes: https://sashiko.dev/#/bug/linux-55f1563b-5563-492a-a291-1a5b772ffd42
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/dma/amd/ptdma/ptdma-dmaengine.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/amd/ptdma/ptdma-dmaengine.c b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
index dc6ce4a3afa9..5a272682bcd5 100644
--- a/drivers/dma/amd/ptdma/ptdma-dmaengine.c
+++ b/drivers/dma/amd/ptdma/ptdma-dmaengine.c
@@ -364,6 +364,7 @@ static void pt_cmd_callback_work(void *data, int err)
 
 		dma_cookie_complete(tx_desc);
 		dma_descriptor_unmap(tx_desc);
+		list_del(&desc->vd.node);
 	} else {
 		tx_desc = NULL;
 	}
@@ -372,7 +373,6 @@ static void pt_cmd_callback_work(void *data, int err)
 	if (tx_desc) {
 		dmaengine_desc_get_callback_invoke(tx_desc, NULL);
 		dma_run_dependencies(tx_desc);
-		list_del(&desc->vd.node);
 		vchan_vdesc_fini(vd);
 	}
 }
-- 
2.56.1.987.g2ec0ab4260-goog

