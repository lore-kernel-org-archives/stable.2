Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526998;
	b=isrhmL2erYj3a+8vvxs6qbgb+Qf7dolSg6TY2ZN6/cPbPMtpc6r8+lvpOIN4mQUf7yvR
	 qu/BuzjMG+YUhIGFr09LQvXSDpqRBUMbYouY65tkGPmFfv/U8l/xP/RjilsYzZ0yBrTx2
	 aOd8iUce0vmyyYuloH3k6lm3Pp5ykU7la6noIhmulmtsf6+u+L7krhWR0QmLpEy+jHSnt
	 o1a1j7MwbcyN0QMUBGYo2FSkHAQIh6eoUpE6T7e3jFlOBRbuMjp7RYHlJoc6zbXIPamaV
	 LWTFnIndhs+I+BTSXG43bADFGYNfmwbc56BQCrEzPyWmXxXEeU39sxpXecZj5hqg/SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526998;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mQ7sh0bjr6vjFdjuUwqQhrF1wHs2MwmKrqhHJNhoKsQ=;
	b=NDvRL8bPXX2HOQCa77QvXoXCPODB6zFV7iftGCfCAhrgdhW4obcR8Qg02+8lsy8eWytH
	 GsZwHrgo3Rm/MjCR69QTuIX23QesWHyC34gavniJcyrzFUk041EhpzPywQ6jDV0t2+MXD
	 AKQ1/NSS8dLRntPdVbQ6/f5ZgbaiBG6jSp5/5T4kfySkFqOq6MDDtlFp2JGY6XMS5ideU
	 MPC00YfnM86AJMkh4hFvuogYg++2e0cp9uIpQEBwSLjruTQSrbfzjJ/nv48bFRcE3J88T
	 8ltp4uuF9+pUxU+OePBQFUL/S9ilp8ywP1AJ8sm1Mq0HsPp1JsG5j0PZ+B7DSQlVmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pj++LjSC;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0300606A31F;
	Tue, 29 Dec 2026 06:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Pj++LjSC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mQ
	7sh0bjr6vjFdjuUwqQhrF1wHs2MwmKrqhHJNhoKsQ=; b=Pj++LjSCM8uOkelXmJ
	jwosqATfXa2SKOZvDhENnHC1lAC8/EkpyJAADA8NTn/qo0ggKB7PsoHLKW40/9Cp
	pWLuddN/k9wzBAutkHSZePpNYbrNdTEwXE390d9vC21SmqT8n5rUYs5t6PXzcmme
	ypl1s0bMfliLdoc9wfg4MDYN8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDnr_wBWDNrqUIFRg--.22225S2;
	Tue, 29 Dec 2026 14:49:38 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>
Cc: dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: ioatdma: unwind PQ16 prep on SED allocation failure
Date: Tue, 29 Dec 2026 14:49:37 +0800
Message-ID: <20261229064937.2210959-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnr_wBWDNrqUIFRg--.22225S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF1DKF1xXr1kKw45Cr1kAFb_yoW5ur1DpF
	WUZrW5CryUtr1UXFyDX3ZayFyrJ3WrGFW7KFWfW34a9w4Yqrsa9F4xta1FvF15tFy5AF1I
	gFn0qF90kF48CF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Um-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QK9DmszWAKx2gAA31

__ioat_prep_pq16_lock() takes ioat_chan->prep_lock through
ioat_check_space_lock(). If ioat3_alloc_sed() then fails in the
descriptor loop, the function returns NULL without freeing SEDs
already attached to earlier ring entries and without releasing
prep_lock.

The channel stays locked, so retrying prep and
dma_async_issue_pending() deadlock (async_tx retries PQ prep
after a NULL return and calls issue_pending). ioat_chan->head
is still unchanged because submit never ran.

On SED allocation failure, free and clear the SEDs for
descriptors 0..i-1, then drop prep_lock before returning NULL.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64. QEMU A/B tested with KASAN
and lockdep using an extracted-helper module with mocked
ioat3_alloc_sed() and ioat_free_sed() forcing failure on the
second PQ16 descriptor (no real dma_pool or IOAT hardware): the
unpatched path left prep_lock held and leaked the first SED;
the patched path unlocked, freed and NULLed desc->sed, and
produced no KASAN, WARN, or lockdep report. Not tested on real
hardware.

Fixes: 7727eaa4490b ("ioatdma: Adding support for 16 src PQ ops and super extended descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/dma/ioat/dma.c  |  2 +-
 drivers/dma/ioat/dma.h  |  1 +
 drivers/dma/ioat/prep.c | 11 +++++++++++
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/ioat/dma.c b/drivers/dma/ioat/dma.c
index ee93b02..f0789fa 100644
--- a/drivers/dma/ioat/dma.c
+++ b/drivers/dma/ioat/dma.c
@@ -516,7 +516,7 @@ static bool desc_has_ext(struct ioat_ring_ent *desc)
 	return false;
 }
 
-static void
+void
 ioat_free_sed(struct ioatdma_device *ioat_dma, struct ioat_sed_ent *sed)
 {
 	if (!sed)
diff --git a/drivers/dma/ioat/dma.h b/drivers/dma/ioat/dma.h
index e8a880f..b4305a3 100644
--- a/drivers/dma/ioat/dma.h
+++ b/drivers/dma/ioat/dma.h
@@ -381,6 +381,7 @@ struct ioat_ring_ent **
 ioat_alloc_ring(struct dma_chan *c, int order, gfp_t flags);
 void ioat_start_null_desc(struct ioatdma_chan *ioat_chan);
 void ioat_free_ring_ent(struct ioat_ring_ent *desc, struct dma_chan *chan);
+void ioat_free_sed(struct ioatdma_device *ioat_dma, struct ioat_sed_ent *sed);
 int ioat_reset_hw(struct ioatdma_chan *ioat_chan);
 enum dma_status
 ioat_tx_status(struct dma_chan *c, dma_cookie_t cookie,
diff --git a/drivers/dma/ioat/prep.c b/drivers/dma/ioat/prep.c
index 033d9f2..09b7dd4 100644
--- a/drivers/dma/ioat/prep.c
+++ b/drivers/dma/ioat/prep.c
@@ -504,8 +504,19 @@ __ioat_prep_pq16_lock(struct dma_chan *c, enum sum_check_flags *result,
 
 		desc->sed = ioat3_alloc_sed(ioat_dma, (src_cnt-2) >> 3);
 		if (!desc->sed) {
+			int j;
+
 			dev_err(to_dev(ioat_chan),
 				"%s: no free sed entries\n", __func__);
+			/* Descriptors 0..i-1 already hold SEDs; head is unchanged. */
+			for (j = 0; j < i; j++) {
+				struct ioat_ring_ent *ent;
+
+				ent = ioat_get_ring_ent(ioat_chan, idx + j);
+				ioat_free_sed(ioat_dma, ent->sed);
+				ent->sed = NULL;
+			}
+			spin_unlock_bh(&ioat_chan->prep_lock);
 			return NULL;
 		}
 
base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

