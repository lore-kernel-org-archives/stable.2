Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009101;
	b=GfI74F48/9Bo27f/rIez5r75hICZufXCq6YkVkgLReauzLT2UyEhtmXz3bPqV9nQXeTH
	 XbjIsaf2qOkMOG+J7S1Omeo56k8fdnpzePAIs21nn2AENTDnbe8heNaQ0hnsocn1etXz7
	 PXloJhVqRqXF6phSgE5q2mikdf+tMLqb5dLv1Bt2xatZYrYPYxysF2rCBo8Z5XWHT8j7q
	 EhyVo/ul1+LNYvlcVKAsnJ0NWZ0JO8Iixsr70NIxYXWwDHoX7StA5vwOU+spPVR5OL6KM
	 DZ5LAdx3q2/lByhoySoPJM4kUa/zGdcXefvYIkmoq36KQcvxY9/ij83x2zJdGvhsJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009101;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JB/2Or5BUAhGE8JGm5XS+mz/6lCrOyAozDT9SFqxXhA=;
	b=lOdcDATdAPSINVV5msKmyL9fV8dmBFw8bhLxkyVu/FGNCkb+4YS/Dzk3lCO5BHJXzbnC
	 9mmqczHUYkvtksCAX9hjnZYl6HJxAjdtFr5zwxJvixdu+7QNpusbFwS4KfSZI+xu8xfgH
	 ovVE1XTBMLAarLAJSTJwqAnkbY6WIMbZsRxZki7C3FSyoSxUYSuquaQmBPLZWNHjqyobh
	 JzWe5/ATSvCNyc6BZf2kpBxfZT+/Ko87mByrHtB2Ypi/LAIhfQu2qmM+E8CT26iHkXoR8
	 HfOd/9BHxqTcUmPzwGc0jXh5hKZsnlDYbVOii/IPnvRPnmmGCCAYvdUAHNQwGL/e3mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g14Hdl1P;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83221606A32F;
	Fri, 11 Dec 2026 17:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83221606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g14Hdl1P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009101; x=1828545101;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JB/2Or5BUAhGE8JGm5XS+mz/6lCrOyAozDT9SFqxXhA=;
  b=g14Hdl1P7LzqyFwciCafvJCF6g5r3gtA8bA5CblzxiNP7AygtvdrPiU0
   wOz53pSOpbdZ74Yu1ZSAVur0emSrI3TPVwMVodEcjnmaPolMw3bMmP+GO
   PrT5LdyF0/CriFaqsWuVHaRK/zCwycf3cvi0Wn4IbbyueeKQPdHFJGbg2
   nPZhcb+6LuXXxCKDEv9Xii+QI0TsKQmjfcS2v+o/I+BZuzTkdHkF0Mfvr
   vjkInaIwB9F4TwbwlNZCbvdiLvcO+iadiXmpypmd3cd24EBst6B7R5An8
   bQBd3k2qsZE0CE1dcekVsbwi3e2CUbCpRt5XMwQJdHvZgw4mVWdli7H5e
   w==;
X-CSE-ConnectionGUID: /LBehm4qTGOwIA9XL6XLMw==
X-CSE-MsgGUID: GiJNjycQRva+/WPssQoDcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5943365"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5943365"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:11:39 -0800
X-CSE-ConnectionGUID: lAbt2GcGSOyo3gLz+dpQ8Q==
X-CSE-MsgGUID: RaXVa7N+SLi5yTG8Vz5m+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16327272"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:11:37 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Matthew Boyle <mcboyle1865@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/12] xhci: dbc: advance transfer ring dequeue pointer
Date: Fri, 11 Dec 2026 19:11:22 +0200
Message-ID: <20261211171122.1099419-1-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121110-clubbed-vintage-78a4@gregkh>
References: <2026121110-clubbed-vintage-78a4@gregkh>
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

Commit 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free'
tracking") removed ring->num_trbs_free and switched
xhci_dbc_queue_bulk_tx() to xhci_num_trbs_free(ring), which computes
free space from ring->enqueue and ring->dequeue.

However, DbC transfer rings never updated ring->dequeue on transfer
completion; previously only ring->num_trbs_free was incremented in
dbc_handle_xfer_event(). As a result, ring->dequeue remains stuck at
the start of the single-segment ring while ring->enqueue advances.
After exactly 254 TRBs (254 * 1024 B = 260,096 B on a 256-TRB segment
with one link TRB and the xhci_num_trbs_free(ring) <= num_trbs guard),
xhci_num_trbs_free() drops to 1 and every subsequent bulk transfer
fails permanently with -EBUSY ("failed to queue trbs").

Set the ring dequeue pointer on every transfer event where the event
trb pointer matches a transfer request.

Issue was originally reported and solved by Matthew Boyle by incrementing
the dequeue pointer on transfer events, just like xhci core does.
This patch is based on his work, but chose to set the dequeue directly
based on the trb pointer in the transfer event.

Reported-by: Matthew Boyle <mcboyle1865@gmail.com>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222348
Fixes: 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free' tracking")
Cc: stable@vger.kernel.org
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
---

v2: rebase on usb-testing branch

drivers/usb/host/xhci-dbgcap.c | 1 +
 drivers/usb/host/xhci-ring.c   | 6 +++---
 drivers/usb/host/xhci.h        | 2 ++
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 48ee6a4f9e1c..60ab1cb9a182 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -835,6 +835,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc *dbc, union xhci_trb *event)
 	/* Match the pending request: */
 	list_for_each_entry(r, &dep->list_pending, list_pending) {
 		if (r->trb_dma == event->trans_event.buffer) {
+			ring->dequeue = xhci_dma_to_trb(ring->deq_seg, r->trb_dma, &ring->deq_seg);
 			req = r;
 			break;
 		}
diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 53e1e9a59f14..ca06fcd5cfcc 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -85,9 +85,9 @@ dma_addr_t xhci_trb_virt_to_dma(struct xhci_segment *seg,
 	return seg->dma + (segment_offset * sizeof(*trb));
 }
 
-static union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg,
-				       dma_addr_t dma,
-				       struct xhci_segment **match_seg)
+union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg,
+				dma_addr_t dma,
+				struct xhci_segment **match_seg)
 {
 	struct xhci_segment *seg;
 
diff --git a/drivers/usb/host/xhci.h b/drivers/usb/host/xhci.h
index a1bb86bed147..1b7942f86157 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1968,6 +1968,8 @@ unsigned int count_trbs(u64 addr, u64 len);
 unsigned int xhci_num_trbs_free(struct xhci_ring *ring);
 int xhci_stop_endpoint_sync(struct xhci_hcd *xhci, struct xhci_virt_ep *ep,
 			    int suspend, gfp_t gfp_flags);
+union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg, dma_addr_t dma,
+				struct xhci_segment **match_seg);
 void xhci_process_cancelled_tds(struct xhci_hcd *xhci, struct xhci_virt_ep *ep);
 void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 			      struct xhci_interrupter *ir,
-- 
2.43.0

