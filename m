Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591345;
	b=nlu/sBF7Ty7dRGh4UUjoVfyit/bCDfta7KfxSw7s8BThN8gEQYLUikW3aoXaCQ6MKa3h
	 5Wv4MPOc2zq7pf4eZO9Q24/E6L0hSrWYByRT4imTLF/e/B+UDruA5DwMLJI7gzjfYfYJW
	 BmYy+UZLzycFHlRFrAdfK+WFuJbslogQdcb8OBA1hk7r2KY17T6EqRW0cpg1vQvsVYL5G
	 qqTJfuc9lvZTQoHII+eqUXvQvh8I6tid8y5odpV5ZYLejN0b4NBoFEDnuCEms0+QLMj9O
	 Fsuj6sA4JF3027MjKQ8Lw3Upqof9I8t89hLVV3XPe74lWLoebFQ84bDslwBmVTGf14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UIRzmonmQiKbcDjWZFGtWVnCX4n6IP7UHuoz9tsPHsc=;
	b=UvYLOi5DloNK7aoWukcrQsnDd/yRmXGwBeXKeYsO6NDped8yCtrZRZ6TvBy+zBxhGHDK
	 TOzkcfxIJ8GVYjBs4L94XZeIThi4vBl2JL6To45moJMaYl8nPiH0c9LfHsjV5NbtFagWf
	 fZa4kz90Jfxd14W0wbLcdaqK32sZHDsAxQrPrCKuowblD/TJVeKHsOydo1fXVAZU6pvUz
	 /orvp77q7ql7iUKiLfCr+wOXlmfTAIY1sa5Ovk4u2V02kXsjqMIyxql8ZfoQpCYempXWl
	 LzoDGaP9vFwSLFzS8Mi+WekcYRlELuHC6DCMLQm4pB+Rzq5rPxBl0gfLRvsgJTtobKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvE5eZ2d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677D2606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvE5eZ2d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C1A1F000DB;
	Wed, 30 Dec 2026 00:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798591345;
	bh=UIRzmonmQiKbcDjWZFGtWVnCX4n6IP7UHuoz9tsPHsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvE5eZ2d3vjXhHs518uv20zp4qV3RXgpS4LK/qoOVHAdhJhPQhz6vrPasOrw9Ge/z
	 Z1P/WyyVXFrjyEUIx6RY2ID5d0wv1xkeR6weqQSSlnECR08PNgOrwzWpKgwWNTVhAn
	 Ab7Oi8pwVmJtxsJoie4PAwuVle2pz0bHp0SSgPSrrd4XzY/+kcGpw+NxO+OrKMHdfd
	 kQxgR4M2PZZdfSc3AOb87XbZHqpux7XV9PGWMpgvAcyXsq5lwjUxKLwP1FsOE4jRFm
	 CkxMJcrYFYJ5OmMiAg4rFxfO/DH3P9MFxyoj+mgFhimFbUfGxaipubOo5kkgJ+ABVl
	 qrcztMCy+GSzg==
From: Sasha Levin <sashal@kernel.org>
To: Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	James Smart <jsmart833426@gmail.com>,
	Hannes Reinecke <hare@suse.de>,
	Justin Tee <justintee8345@gmail.com>,
	Daniel Wagner <wagi@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] nvme-fc: format the Disconnect LS accept before it can be sent
Date: Tue, 29 Dec 2026 19:42:16 -0500
Message-ID: <20261230004217.1613133-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230004217.1613133-1-sashal@kernel.org>
References: <20261230004217.1613133-1-sashal@kernel.org>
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

A Disconnect Association LS can be answered and freed while the work
item is still in nvme_fc_ls_disconnect_assoc() with it. The response
can then go out with length 0, and the work item uses a request that has
been freed:

  BUG: KASAN: slab-use-after-free in nvme_fc_handle_ls_rqst_work+0xaa6/0x1860
  Read of size 8 at addr ff11000004aea988 by task kworker/7:1/91
  Workqueue: events nvme_fc_handle_ls_rqst_work
  Call Trace:
   nvme_fc_handle_ls_rqst_work+0xaa6/0x1860
  [...]
  Freed by task 546:
   kfree+0x195/0x500
   nvme_fc_xmt_ls_rsp_free+0x2b5/0x2d0
   fcloop_t2h_xmt_ls_rsp+0x123/0x310 [nvme_fcloop]
   nvme_fc_xmt_ls_rsp+0x180/0x210
   nvme_fc_delete_association+0x26c/0x9e0
   nvme_fc_reset_ctrl_work+0x3d/0x1f0

Once nvme_fc_match_disconn_ls() has stored the request in
ctrl->rcv_disconn, nvme_fc_delete_association() or the error path of
nvme_fc_create_association() can take it from there and send the
response. The request is freed when the LLDD calls done. This can happen
at once if the controller is already being reset when the LS arrives, for
example because its commands failed first. The work item formats the
accept only after the match.

The window is a few instructions long. The report is from a test with 64
controllers on the port and a real-time task that kept taking the CPU
away from the work item.

Format the accept before the request is matched to a controller. If no
controller matches, the reject overwrites it. nvmet-fc already formats
its accept before it stores the request in the association.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 14fd1e98afaf ("nvme-fc: Add Disconnect Association Rcv support")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/fc.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0f828626fc739..cb08b309184c5 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -1535,6 +1535,16 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 
 	ret = nvmefc_vldt_lsreq_discon_assoc(lsop->rqstdatalen, rqst);
 	if (!ret) {
+		/*
+		 * Format the accept before the request is matched to a
+		 * controller, which can send the response and release the
+		 * request as soon as it has it.
+		 */
+		lsop->lsrsp->rsplen = sizeof(*acc);
+		nvme_fc_format_rsp_hdr(acc, FCNVME_LS_ACC,
+				       fcnvme_lsdesc_len(sizeof(*acc)),
+				       FCNVME_LS_DISCONNECT_ASSOC);
+
 		/* match an active association */
 		ctrl = nvme_fc_match_disconn_ls(rport, lsop);
 		if (!ctrl)
@@ -1554,15 +1564,6 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 		return true;
 	}
 
-	/* format an ACCept response */
-
-	lsop->lsrsp->rsplen = sizeof(*acc);
-
-	nvme_fc_format_rsp_hdr(acc, FCNVME_LS_ACC,
-			fcnvme_lsdesc_len(
-				sizeof(struct fcnvme_ls_disconnect_assoc_acc)),
-			FCNVME_LS_DISCONNECT_ASSOC);
-
 	/*
 	 * the transmit of the response will occur after the exchanges
 	 * for the association have been ABTS'd by
-- 
2.53.0

