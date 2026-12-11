Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003979;
	b=H0YK/6jeAp0OlKeJtU6DD63FwGJ6lzkyrQV3EnUlmkPwhYC8Mhh6LKxQLOCUaxF8G1UO
	 fGP7YmQzt80PVTnukf2vOMjW0rL3B9qpoW1YOKmpJB8J2VjVbdP3wNGRkSsM8jxfkVZzr
	 WGeQ5iKEyQwhag8iE/8Ht6P71MPpLlKiy7vT6zlHNSi5sfoS/OyL1D8SJQnmusaEjGAL7
	 UwTZoy1MqMDekq8QcOj1YQ5qZTygkP/R64LuXkcV5Ph9SFVRkKEkRNlni4N98RQkSbY+A
	 VXRamLhJv0NltrMRL0XMGY/8or+jWaSP0lp72C8fz6vvMUcJZOc7TXmvt7v6AadrnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003979;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rJ1K1TCWJWH5Y8fO+g73c26QJsrihvDITLs/iiKyYdw=;
	b=aZXUy248R6Qe5zs0S+MogWJleKqJvaNX3moFdw79pfcBYLd/CoW8QhPSNSULQ0+ec5Mg
	 2czPwtf7+RKwabBLgtxBv2jt0JTXfzusHDoq0K+6lswa9UTBaDLd+RKr5fSIBMHnJ1Oxg
	 VNUD4AmXra0qUPUaxynZaEM02HxAGHuwzdZMr2zJreAavAa7uUbpl5SlcRro9eJE9Khit
	 2YUBEl0VMbfHlOwtraXqndFX6o/EvMM49DevY+zQTvVAmi9A6HX0JoJclMNoi7ZMhvAPF
	 CJCuieXRM758ciHGF7tiikjGTB8mQuLIETI0o33ZuytH+8FM1b4KLR3abCSOwOr35jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZgOrjjE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F66606A69F;
	Fri, 11 Dec 2026 15:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F66606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZgOrjjE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003980; x=1828539980;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rJ1K1TCWJWH5Y8fO+g73c26QJsrihvDITLs/iiKyYdw=;
  b=PZgOrjjE+l0FdeNkZQaAqw+XhjWj1Cgf4ybO0dXVAdWvCz7BYvOIgVDQ
   UmGSZJ39wlkisZX6FCdr69eylziO1A8r3Jq2TZRZxXhFVwN4ECyekk0bC
   8Gbs+Hp8jNY9LlnXvL4PQO94/4VBf2peFQLh2aisGG7Nn/ohcLbMeiIC8
   POezYt3koOf5w3FjqBIpSlQ8LGLazc0zNu8X37PMKhyE1kOuhIgcI3YZe
   1+zG3me3BONb/frXM75PAdpURF+W2zFduKQFwoyWCxcU2c49OjFv3txzW
   0kPeDKTbbhZvuBBVatIHqCBpdDZWjZXMh2gc8Th3Cs4JYdlRz7O21mcra
   Q==;
X-CSE-ConnectionGUID: XqEtOk+oRZ+cw8j038599Q==
X-CSE-MsgGUID: bT9mba2WSjmHjHtUBSg+hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6005772"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6005772"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:46:17 -0800
X-CSE-ConnectionGUID: RICTyKxjTe2s5JHAxwuD3A==
X-CSE-MsgGUID: 0r5oMM+6QcOwSx2sK/Doeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16009961"
Received: from jf5300-15a101203tc.jf.intel.com (HELO meta-crater2c.jf.intel.com) ([10.54.113.49])
  by fmviesa008.fm.intel.com with ESMTP; 11 Dec 2026 07:27:03 -0800
From: Daniel Byrne <daniel1.byrne@intel.com>
To: Vinod Koul <vkoul@kernel.org>,
	dmaengine@vger.kernel.org
Cc: Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Daniel Byrne <daniel1.byrne@intel.com>,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3 07/10] dmaengine: idxd: don't sleep for a descriptor in the prep callbacks
Date: Fri, 11 Dec 2026 07:21:10 -0800
Message-ID: <20261211152113.597556-8-daniel1.byrne@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152113.597556-1-daniel1.byrne@intel.com>
References: <20261211152113.597556-1-daniel1.byrne@intel.com>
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

The dmaengine prep callbacks may be called from atomic context, and
ntb_transport calls idxd's memcpy prep from its receive tasklet and from
ndo_start_xmit. Both idxd prep callbacks allocate their descriptor with
IDXD_OP_BLOCK, which sleeps on the sbitmap wait queue while every slot
of the work queue is in flight, so a queue pair that outruns the work
queue schedules in atomic context.

Allocate with IDXD_OP_NONBLOCK and return NULL on an exhausted pool, as
ioat, plx_dma and mv_xor do when their rings are full. ntb_transport
falls back to a CPU copy. A polled client needs this as well. Only its
own query frees a polled descriptor's slot, so a prep that slept for a
slot while that client held the whole pool would wait on itself.

Clients that can sleep and do not fall back see the change. dmatest
reports a prep error, sleeps 100 ms and counts a failure when
threads_per_chan exceeds the queue's descriptor count, which is the size
of a dedicated queue and the threshold of a shared one. It can also do
so with exactly as many threads as descriptors, when a thread that its
callback woke prepares again before the interrupt thread has freed that
callback's slot. ntb_perf sleeps 10 ms each time it overruns the pool,
which caps its reported bandwidth at about the pool size times the chunk
size per 10 ms. iaa_crypto allocates outside the prep callbacks and
keeps the blocking allocation.

Fixes: 8f47d1a5e545 ("dmaengine: idxd: connect idxd to dmaengine subsystem")
Fixes: 2112b8f4fb5c ("dmaengine: idxd: add missing callback function to support DMA_INTERRUPT")
Cc: stable@vger.kernel.org # 5.6+
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
---
v3: Reviewed-by from Frank Li added. No other change.

New in v2 (was carried by v1 of the polled-status series).

 drivers/dma/idxd/dma.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
index c116416e10e5..2f68fdad3f16 100644
--- a/drivers/dma/idxd/dma.c
+++ b/drivers/dma/idxd/dma.c
@@ -93,7 +93,8 @@ idxd_dma_prep_interrupt(struct dma_chan *c, unsigned long flags)
 		return NULL;
 
 	op_flag_setup(flags, &desc_flags);
-	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
+	/* Prep may run in atomic context: fail rather than wait for a slot. */
+	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
 	if (IS_ERR(desc))
 		return NULL;
 
@@ -120,7 +121,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
 		return NULL;
 
 	op_flag_setup(flags, &desc_flags);
-	desc = idxd_alloc_desc(wq, IDXD_OP_BLOCK);
+	/* Prep may run in atomic context: fail rather than wait for a slot. */
+	desc = idxd_alloc_desc(wq, IDXD_OP_NONBLOCK);
 	if (IS_ERR(desc))
 		return NULL;
 
-- 
2.43.0

