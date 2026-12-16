Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448235;
	b=UUZobQKzuZw+4Pmx2u+N836Q5XcRYxPia5p9nIYiAgaeViNWgY8JQuUaDrqVbPAkDyop
	 ywNSArSok2jycP4b/c6f+uSuGSg/9uWRKBiw51OM2H03u+bbE8v2+pG9En+3MtYHCgpvi
	 c3hxB3ubvZr3KR2bjtzlb13CE/F8aC0BQDlBXAGZJGI1aQ60yvE/oRHDfWZ/pJnm7d3V9
	 /zlIrQoQbjouHf9dh0Fg+ZmxCNFtonlmLOWyUrFPxlDGuiLdyrQAEBAAAqt9PUf9n9o+X
	 SFgnGpxgZnShxrSVgURGedK5rgI8kbDi53GiznxqXEdRB5wG8mq4x5vnFbnrt2YWPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8s3PMGYJ9wS4JMQKyR45mHxZJOXM1U6J6CKIesmx9UY=;
	b=X9T34wfV73OlGDb3lPOc3mmKlQ07ltAGKiUSDZxVnbaMCW2a6MMdh1bTIDwyqPCZIOVt
	 o0d2ktVe9k/FBW0KbtZZzDf9GrT2IE0p9QE9DGTZBzbQ1zR1g0Jm1aWNli0eRJt4rDGCm
	 4XOwFWVz+PoEHJH4w1cUVicOFSNUiXxViYCTun+AeX6qbFkqmcEXMS8fWa4G5CJ1iyZjJ
	 fF04DSHPmsoZmYG47goRgUxxzj7AAu5QiL0/3gqA1IGX67jy2hv/5ZeSlCdqbo+jPfTyR
	 /7kIHsNGyya3viqXtwFUpb9eBRtGWYqPF17hawzCRUKmioM8kf7wbvL0tu7XtPNR+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n375NTZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D857F606A334;
	Wed, 16 Dec 2026 19:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n375NTZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D820A1F01571;
	Wed, 16 Dec 2026 19:10:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448235;
	bh=8s3PMGYJ9wS4JMQKyR45mHxZJOXM1U6J6CKIesmx9UY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n375NTZyMnvBsIodiGpIlMrB6EgX/CwOW+wF11lWEWNz85tUE/2qXrDjElv9lMQm8
	 ZbaSwNPr/kgZQH0ea6Jsq37s+5eBWQqQaPv8QilY7JZpZ2JknjJHh6+HX8TxMSAS10
	 cVSCEScE4b2tzmlp7qO/Az+lXzyXgehfgbE3x9FexraQNNaTLtyMHOufU84xUQkm+A
	 UuhluSKDXXDL3Gjvcfs2Hcoj4xyKotDFH9JI1si7cDGLzvALvRRFIT0ariizB0BxQx
	 HmtD6KLCI4MdawvOIqwjtFL9T73sWEVMD2aTlJCNn7+ePsBY8B4tffqPViKlHoxjBl
	 eJVpw4Pr3aZFw==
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
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v4 3/8] dmaengine: ptdma: Remove completed descriptor under vc.lock in pt_cmd_callback_work()
Date: Wed, 16 Dec 2026 19:09:06 +0000
Message-ID: <20261216191002.2963792-4-lee@kernel.org>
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

pt_cmd_callback_work() drops chan->vc.lock before calling
list_del(&desc->vd.node), racing with concurrent virt-dma list
operations such as pt_terminate_all().

Move list_del(&desc->vd.node) inside the chan->vc.lock critical section,
matching pt_handle_active_desc().

Fixes: 656543989457 ("dmaengine: ptdma: Utilize the AE4DMA engine's multi-queue functionality")
Closes: https://sashiko.dev/#/bug/linux-55f1563b-5563-492a-a291-1a5b772ffd42
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Acked-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Fold Reviewed-by from Frank Li and Acked-by from Basavaraj Natikar
 - Rebase onto latest linux-next

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - No changes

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
2.98.0.rc1.278.g4ba0cf19fe-goog

