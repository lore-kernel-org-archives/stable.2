Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347203;
	b=KpHHS+COZ9bYc4UR69tnJsCq1FmFexXAvrIPn7QCm4Pt6eOFdq/b8H+Scnj05EvcL6Ad
	 54YQzicOBb0i1cuZIzpJGQjyVo8MI1Wq4igXDceG/renkLj6J9y6Z1bm1lbF24EFCHo20
	 A0Q3wAjyOAJPsHZAY8Zhv9ZGwnAZucMYLs/GQULdnVPtDsPRwTHg/kf9HXu7BFom8b32N
	 +KOtUZ4UZ1KxS8w2QJDe3Piz8I3NsOBON+ehezy/9awEirwyyCMtv43N6AywATqPhsycJ
	 fu7SRmujsTwUHi/FPg9Jr5O6h1fglATnhQxjlx9BE78xKv98HUyFBBUoTKCcq1iiMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347203;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nofz481UpHuBTXmPm3Gjnhw3Xl8Zs+Vl64g6+DzC2vc=;
	b=SGWu3uDIfVtTo7mQtR16xw7EjrE+Qdo+le/in6TArySds1Gv+AObS6VOvNAiAJ2KqnJa
	 s+xLQX+ruOyUtTd6iw6/dZvKT8t/oKBQ7R6FwlB3nWzFfOYhcX5CClnOJD1D3RX+ItToL
	 d0gogy6cTEr51Q3K12CbgDwodX/CalxkRmnjoA6L4T8qR89tFgL8aWCT+OsJU1t35SDNY
	 g3Va5odwHrQf5jPdMXRqLjKmJJD5M2GbgJxnlZdAtr6/ENjcpwazeKeeqaoDCo/BAYkm1
	 ZcllV9xNBOdHKSU2i1tiy4kuJmTW16tIGNDMR/MIOUnrokcVFI4n7KCKJTNDKTXKlUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a73+OLLl;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7887606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7887606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a73+OLLl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797347201; x=1828883201;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=nofz481UpHuBTXmPm3Gjnhw3Xl8Zs+Vl64g6+DzC2vc=;
  b=a73+OLLlDcwAIZV2RBGoe3h51CS6ZvDu/E8VUhyJAeUdIfsNsQhx92Kl
   Ejdgc0+kVCzSnA/DWSF/4RRx48/UjJ8awNHkup+P58tsQ/FQnWfjMtCQ3
   OAmUXRa95d8MlNUHZxcJZKapOrWpLtACCKFOsiUnr9B0T4S61tLpuFtvK
   b49aW/ZPoS7ACKKCcE6Nhkzo6rJHCYgMAp+lANuD64KKQTf2os/Z76qZ4
   ybu+kWGPnWOrxp6uqKR70S+wy7lO4TWjdhCM7jFUVMrAII8BI88FEvO2U
   s1Rg+vyMR7ixyL8C6YYg1TyzpX5rfEIjz1iflEhmuRooxoSERDMfsvxgq
   g==;
X-CSE-ConnectionGUID: GeSeD4mnRl2rv9dLwWo4YA==
X-CSE-MsgGUID: Viwfg7ARTFek/1Se8boPxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6395906"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6395906"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 07:06:26 -0800
X-CSE-ConnectionGUID: u9WlFTh7SnGfQhRgqR2jZg==
X-CSE-MsgGUID: RApBDMPAS7Sse8eHc5OQsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17698885"
Received: from newjersey.igk.intel.com ([10.102.20.203])
  by fmviesa010.fm.intel.com with ESMTP; 15 Dec 2026 07:06:25 -0800
From: Alexander Lobakin <aleksander.lobakin@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH iwl-next v5 3/4] idpf: robustify optimal NUMA node ID picking when configuring XDPSQs
Date: Tue, 15 Dec 2026 16:05:22 +0100
Message-ID: <20261215150523.1754126-4-aleksander.lobakin@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
References: <20261215150523.1754126-1-aleksander.lobakin@intel.com>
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

The current code wants to allocate per-queue structures according
to 1:1 mapping of XDPSQs and CPUs, picking the closest node with
memory. There are two issues with passing the queue ID directly
to cpu_to_mem(), however:

1. The number of XDPSQs can be bigger than nr_cpu_ids if the number
   of RQs is bigger than the latter -- to map RQs to XDPSQs 1:1 for
   XSk. This is a straight out-of-bounds.
2. cpu_to_mem() is reliable only for online CPUs, not for anything
   below nr_cpu_ids.

Fix both right away by wrapping the queue index around nr_cpu_ids
and check if resulting CPU is online before calling cpu_to_mem().
If it's not, but the queues are shared (less queues than CPUs),
try other CPUs that will be using this queue. Pick the closest
online CPU if none found -- we don't have a better option.

Fixes: ac8a861f632e ("idpf: prepare structures to support XDP")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Alexander Lobakin <aleksander.lobakin@intel.com>
---
 drivers/net/ethernet/intel/idpf/xdp.c | 29 +++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/xdp.c b/drivers/net/ethernet/intel/idpf/xdp.c
index 48320ea004df..93d337cd2e24 100644
--- a/drivers/net/ethernet/intel/idpf/xdp.c
+++ b/drivers/net/ethernet/intel/idpf/xdp.c
@@ -149,22 +149,43 @@ void idpf_xdp_copy_prog_to_rqs(const struct idpf_q_vec_rsrc *rsrc,
 
 static void idpf_xdp_tx_timer(struct work_struct *work);
 
+static int idpf_xdpsq_nid(u32 cpu, u32 num)
+{
+	int nid = NUMA_NO_NODE;
+
+	cpus_read_lock();
+
+	for (u32 i = cpu % nr_cpu_ids; i < nr_cpu_ids; i += num) {
+		if (cpu_online(i)) {
+			nid = cpu_to_mem(i);
+			break;
+		}
+	}
+
+	cpus_read_unlock();
+
+	if (nid != NUMA_NO_NODE)
+		return nid;
+
+	return cpu_to_mem(cpumask_local_spread(cpu, NUMA_NO_NODE));
+}
+
 int idpf_xdpsqs_get(const struct idpf_vport *vport)
 {
 	struct libeth_xdpsq_timer **timers __free(kvfree) = NULL;
+	u32 sqs, num_xdp_txq = vport->num_xdp_txq;
 	struct net_device *dev;
-	u32 sqs;
 
 	if (!idpf_xdp_enabled(vport))
 		return 0;
 
-	timers = kvzalloc_objs(*timers, vport->num_xdp_txq);
+	timers = kvzalloc_objs(*timers, num_xdp_txq);
 	if (!timers)
 		return -ENOMEM;
 
-	for (u32 i = 0; i < vport->num_xdp_txq; i++) {
+	for (u32 i = 0; i < num_xdp_txq; i++) {
 		timers[i] = kzalloc_node(sizeof(*timers[i]), GFP_KERNEL,
-					 cpu_to_mem(i));
+					 idpf_xdpsq_nid(i, num_xdp_txq));
 		if (!timers[i]) {
 			for (int j = i - 1; j >= 0; j--)
 				kfree(timers[j]);
-- 
2.56.1

