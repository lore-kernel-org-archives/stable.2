Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005589;
	b=cWPI7iEprA1ZN25oavaRdSD9fy+KYl0Rxw3YBKmuVkPmazTYC00YMv3qgYSBw+mPdlw/
	 76fjPpnURfQDLGpd3UWcNQFGtLKSI4PeZFivf+Elv4YeGYR3Iqt3qDrE0iIfohZGseQL3
	 HU3t+oF7AlCPu8ofkeg15I6Ri4p+xN0GZqzZZip46vjio5y24Ocz2vxrlDkOlwhIpGfJc
	 MJiGGB/q/gSi5VoNFpMsInWQVvFgprSe51j8h5dsjqQHI68yLuxEXzNUY1f2kDCK/eJNV
	 p3OaLHtACQJvGCVSqXiLZB0LAITG0TygVv8JWffjimxyFW3kApnYg55qqA/0/+h9BTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005589;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PvxaZzNMS4TK3eb8BeVXDtlzHjPzvm0lAj7rek0t64U=;
	b=DVL2rir4T2qYGCMLCkOe9fCsRTFFhyQKh1V0xb/Qf7LZrOXog1F7EwRPrwoixuf8FvTC
	 vtp9HOxNHJtgvICF2Yk+VA55bSp8qPy8BxKIDcL8MV4dZs2zz6YfxWzbZdwRDXCUHYQCL
	 aFRvDmBQ7bnogtzZfJQIzhc57vQKs5Bb9EZZ3jayEc9AyK8WBxETdMmnIeMoM3Vf9zJcQ
	 jf7m6gtoYIxn0+WI3+D8Cv/H4JI4AWFTAJJ8eik7dbu9f+lDmnR3NUgrgjmmETRS75e5C
	 /JvnYC54ta801L0E3olGDWiuvznNRIDB29pPftOhGiDvuGkie9qaHHRZJFiX4f3cJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J/e/+q4C";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404B2606A329;
	Fri, 11 Dec 2026 16:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 404B2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J/e/+q4C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797005589; x=1828541589;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=291+fbwb2IzTqFgpQFkx2Pe0qKzjW1eh/IRcWATj1Qg=;
  b=J/e/+q4CUtuhYRLudiG3ugWs6ijx0Un9BjDaVjPjxjTdtrN0C4XZcYHS
   F/wReD7XpkYClHw0P8KuzFTGx1nkwFZIiapdlb/8S+ide2CT7LzFu7Gjy
   vQYSI/aeqZUb23oyskIrJTdTyfMmScRBdXHlFSePZUjxLXfwefNJ3oUnc
   H9NX3SN+mDJF7nmOdRQ7TeDqXlNA/DVKjRIl64fFYivsOWD0JQEZSSOxB
   wQf0QCQ+IBI5mmugMuV6tud32VmqaD5GT6mNbU+fhv+W+xEfXhDf8EaEG
   DOoXJVf5xqYDHrakAqxulwSB9bJsJYHncO7bjmuAfEOhpKXSGrB+duWxP
   w==;
X-CSE-ConnectionGUID: Ii/arUQwRmKBv8TelnS5yA==
X-CSE-MsgGUID: VXB/xaqmQpKzrz5zx2EOyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="787197"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="787197"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:09 -0800
X-CSE-ConnectionGUID: PLzseLjzRCejUXqXJgL9gA==
X-CSE-MsgGUID: ySP21tY+QJSI8rgAQwXPKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15699572"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO mnyman-desk.home) ([10.245.244.213])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 08:13:07 -0800
From: Mathias Nyman <mathias.nyman@linux.intel.com>
To: <gregkh@linuxfoundation.org>
Cc: <linux-usb@vger.kernel.org>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Matthew Boyle <mcboyle1865@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 05/12] xhci: dbc: advance transfer ring dequeue pointer
Date: Fri, 11 Dec 2026 18:08:47 +0200
Message-ID: <20261211160854.1094953-6-mathias.nyman@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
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
index 7ccd89a4b995..dfc89a480ec0 100644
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
index 89a5daff9401..8e35742f3754 100644
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1966,6 +1966,8 @@ void xhci_cleanup_command_queue(struct xhci_hcd *xhci);
 void inc_deq(struct xhci_hcd *xhci, struct xhci_ring *ring);
 unsigned int count_trbs(u64 addr, u64 len);
 unsigned int xhci_num_trbs_free(struct xhci_ring *ring);
+union xhci_trb *xhci_dma_to_trb(struct xhci_segment *start_seg, dma_addr_t dma,
+				struct xhci_segment **match_seg);
 void xhci_process_cancelled_tds(struct xhci_hcd *xhci, struct xhci_virt_ep *ep);
 void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 			      struct xhci_interrupter *ir,
-- 
2.43.0

