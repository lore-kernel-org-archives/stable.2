Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904304;
	b=y7+orEjiOGgMT2n9gsxGC9reSIGGo60TX8iVupTPsoZE58sQhVcImax5KpLqOoKSFk/B
	 fCdh/rVesyca17Ri67qAwXbKPx7qkOusVC35cp8TziC44sHQc4ECYpmJpUK10832vKdAw
	 9cTOmU3yITGMpJvmC0pFBXBF0v23T5qqEwXi/dh/iWc80cFxu8C9CZHAqeLWZb2qOLhig
	 zK4OoyRtrwdqV1UcCuYDY6C2hg5gskT/FrF0niVh//i4ZSg1+9HvqSbiiCCmwjJWRr29Z
	 N981VYdVtSS+oN5lNo3vU9QcgibCPCvGNmfslhSOl7iZ1lxXWIb1VDvWMJE+CUz3DgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=glp22Ir1bdRlPJ8yrdkpmtu3qDF1v7AQGcsB7GbekM8=;
	b=sKi6YDn6xFwKUTvNggbDDe5e+Bl+wRWGv9FblTzq0dm4oLxlvYxcDu1/Q+Bo5z7CWutt
	 o8czrBpVymX6sDI49iOmdggacI2Pm6jdRBM0rGjHMfxhC2Cet+6v3HtRn0MjkZ299R20Z
	 7ea+p11Uiy90e2fZ3fxROrxEUvm5NJlcr5JXBhL3AtGHXS0aQLjlDwQCd8PDPMH36I8RG
	 /8DqZnMUex9GBDmUvZXdvnniNcgsq9tE977RJp6/TcF1EnAw4gWMoVaPNFbIyBO4ctcdG
	 l1gGoOgbIn/za8/C92LL5wHTnA9FNfQEsX0E1T7y23YMIf4URr15MR8CcldzEnN705g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko8uSupQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E141E606A33C;
	Thu, 10 Dec 2026 12:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ko8uSupQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081DA1F00A04;
	Thu, 10 Dec 2026 12:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904303;
	bh=glp22Ir1bdRlPJ8yrdkpmtu3qDF1v7AQGcsB7GbekM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ko8uSupQMEJ3VnCCxuyJdi1IFnOigp+SMGqkFLktV0FSJ95QhNwYPjHYzJ/PQjFF4
	 mUL4PgCydpDpnVcjsUofaxP5/g5XRjPQpsPKVUbrIjWCg5RzH+mictbXuqA6eo+X+C
	 MpndGZpzXUKuS8j4SEg0yNLq/i83fXmDeZQ/IfYxlT7MyFD4wznOfzB49Bm8mYLQ+t
	 bdKgJKN6Plj3XJz9yP74J655YwS5/AirBWl1KAJVQd280NY+CfdQeGFyLacKVfUofc
	 G4DiAVTWZ9OxwifZYlxWqmsYAlntRK1WWptOHV715XAGmUTK9TZYcLlx4vn36NgHBz
	 dcXG+w1RyRV/w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Abhishek Sahu <absahu@codeaurora.org>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 06/10] mtd: nand: qpic_common: Clear and validate last_cmd_desc before submission
Date: Thu, 10 Dec 2026 12:03:30 +0000
Message-ID: <20261210120417.2190495-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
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

qcom_clear_bam_transaction() resets bam_txn counters without clearing
bam_txn->last_cmd_desc, and qcom_submit_descs() unconditionally
dereferences bam_txn->last_cmd_desc to assign its callback and
callback_param fields.  If a previous command preparation failed or no
command descriptors were prepared, bam_txn->last_cmd_desc is either NULL
or a dangling pointer to a freed DMA descriptor.

Clear bam_txn->last_cmd_desc in qcom_clear_bam_transaction(), validate
it in qcom_submit_descs() before submitting descriptors, and retire any
prepared or issued BAM descriptors via dmaengine_terminate_sync() on
error before unmapping and freeing desc_list.

Fixes: 6f20070d51a2 ("mtd: rawnand: qcom: wait for desc completion in all BAM channels")
Closes: https://sashiko.dev/#/bug/linux-c07dc07f-2d62-4aa9-bb68-15be9b7e158e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Call dmaengine_terminate_sync() across BAM channels on submission
   error before resetting descriptors
 - Update the commit message to match nand/next callback assignment
 drivers/mtd/nand/qpic_common.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/qpic_common.c b/drivers/mtd/nand/qpic_common.c
index 72796d612d51..5718ecf67d83 100644
--- a/drivers/mtd/nand/qpic_common.c
+++ b/drivers/mtd/nand/qpic_common.c
@@ -88,6 +88,7 @@ void qcom_clear_bam_transaction(struct qcom_nand_controller *nandc)
 
 	memset(&bam_txn->bam_positions, 0, sizeof(bam_txn->bam_positions));
 	bam_txn->last_data_desc = NULL;
+	bam_txn->last_cmd_desc = NULL;
 
 	sg_init_table(bam_txn->cmd_sgl, bam_txn->cmd_sgl_nitems);
 	sg_init_table(bam_txn->data_sgl, bam_txn->data_sgl_nitems);
@@ -578,6 +579,11 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 			if (ret)
 				goto err_unmap_free_desc;
 		}
+
+		if (!bam_txn->last_cmd_desc) {
+			ret = -EINVAL;
+			goto err_unmap_free_desc;
+		}
 	}
 
 	list_for_each_entry(desc, &nandc->desc_list, node)
@@ -592,13 +598,8 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 		dma_async_issue_pending(nandc->cmd_chan);
 
 		if (!wait_for_completion_timeout(&bam_txn->txn_done,
-						 QPIC_NAND_COMPLETION_TIMEOUT)) {
-			/* Retire every issued pipe before unmapping its buffers. */
-			dmaengine_terminate_sync(nandc->tx_chan);
-			dmaengine_terminate_sync(nandc->rx_chan);
-			dmaengine_terminate_sync(nandc->cmd_chan);
+						 QPIC_NAND_COMPLETION_TIMEOUT))
 			ret = -ETIMEDOUT;
-		}
 	} else {
 		if (dma_sync_wait(nandc->chan, cookie) != DMA_COMPLETE) {
 			dmaengine_terminate_sync(nandc->chan);
@@ -607,6 +608,12 @@ int qcom_submit_descs(struct qcom_nand_controller *nandc)
 	}
 
 err_unmap_free_desc:
+	if (ret && nandc->props->supports_bam) {
+		dmaengine_terminate_sync(nandc->tx_chan);
+		dmaengine_terminate_sync(nandc->rx_chan);
+		dmaengine_terminate_sync(nandc->cmd_chan);
+	}
+
 	/*
 	 * Unmap the dma sg_list and free the desc allocated by both
 	 * qcom_prepare_bam_async_desc() and qcom_prep_adm_dma_desc() functions.
-- 
2.56.1.987.g2ec0ab4260-goog

