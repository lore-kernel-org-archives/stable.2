Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548206;
	b=UtLvHHWlfmxlJTWEyzTnZ7uQ5prQb8x/+rUaP8rx9l9o4pVde1dMoGl2KEFgUIo2f4rw
	 0tGsh3lcO/fV6URKgyY+PKX+RWRc2JPCX93Ok8odf53pMYjlaJ5ANJs+OIWpY5JMqBiE9
	 gq3UfaykPoEl6lPJlSP12qI6/nPHukSxBW4+vSWpe4Wab1BXDey4BE8rip99D3umYKhTu
	 kdAyHNMZZbTNgwvdt/TKyEfIXh6grScbBRj6nCAFsqUdD1sm4Y5RyDj7kNcfbw25MIe0c
	 mYQ+I1/gG6apYFyNHQ+uaiIcX/obaUHw7CGPlop2fTGys1pDh1MOaD78eYs8s3lXchA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548206;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=jUWUvRk6NP/grvE6H87b0NhzpE+7KSsEeg3S+VX0Dao=;
	b=hu8ojmjePskefM3Ezcj8AM6QYJJsknT5mB+IhS3DK4fe1Wi7qKoeXo+plYmjQeWyvqsN
	 u704QU7iianAC3QupCeLRIlZqB2i84bY1uwEUZLnJ4peGc4pfticVrdKxbIggkpcBmxTV
	 ydqsKzwlf+BiL9Tm1GHBgIOv9uWzVUnqT683/ZQwbYAdoIwR8Z01M3JeP0guuDQDCBJa1
	 SG1L56s6YitVdcTcOopEVvpTm7flueoBIrSEtzTluG4rY9N/IkqQCN88VUXvx1ivLV9ac
	 HOP/ioyyIUun8e6SrLMimpJtXPtrxZ0mHEVjKuZ3PFYEqnbdG0AgGmi0ZyU58syxhzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=CTIUicJb;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C36606A31F;
	Tue, 29 Dec 2026 12:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=CTIUicJb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798548206; x=1830084206;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jUWUvRk6NP/grvE6H87b0NhzpE+7KSsEeg3S+VX0Dao=;
  b=CTIUicJbUfHN10SgdHVTpnSszcjic2pYVJxetojZMPe1x52fLGED3xBS
   8pmG83frtKWD3O7MS7ihENkHd2Akuvr9hQDu4/67Ey5xFF+4pfmOJqY2R
   YNiqDjl1r244I+vKUQcYU53/6OFyusZ/frF4FViZejHgBs6kVQf/IS29D
   6rGetqnqmiQTX+v3AX/su5h4MhA/unzbTavkX1IK2QgrAzYBMPH1er4xn
   SGsoSpD4qeBeix4qdK26n5ZlZmIT1LEZWqKJ54u37LdjBqHjaVQuoNR44
   yd+h3V/4o7YaysdoAesh8u044XKEjoYL81o4jCWKMvAPqjaoQfq9P1UYw
   w==;
X-CSE-ConnectionGUID: zmsVzrKiQFmiP6OmI583bA==
X-CSE-MsgGUID: 2hAnAaS/SdeuPVMskfHdTg==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38253183"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:43:23 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:3762]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.27.171:2525] with esmtp (Farcaster)
 id b6579bf1-54bb-42ba-b1b4-49aea9810cd2; Tue, 29 Dec 2026 12:43:23 +0000 (UTC)
X-Farcaster-Flow-ID: b6579bf1-54bb-42ba-b1b4-49aea9810cd2
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 12:43:22 +0000
Received: from dev-dsk-abuehaze-2b-13cf4e67.us-west-2.amazon.com
 (10.189.118.42) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Tue, 29 Dec 2026
 12:43:22 +0000
From: Hazem Mohamed Abuelfotoh <abuehaze@amazon.com>
To: <netdev@vger.kernel.org>
CC: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>, <willemb@google.com>,
	<almasrymina@google.com>, <kuniyu@google.com>, Hazem Mohamed Abuelfotoh
	<abuehaze@amazon.com>, <stable@vger.kernel.org>
Subject: [PATCH net] net: only defer napi_consume_skb() frees of skbs from a remote node
Date: Tue, 29 Dec 2026 12:42:45 +0000
Message-ID: <20261229124245.94843-1-abuehaze@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Commit e20dfbad8aab ("net: fix napi_consume_skb() with alien skbs")
hands every skb whose alloc_cpu is not the current CPU to
skb_attempt_defer_free(), so that the allocating CPU frees it. That
removed SLUB lock contention on TX completion, measured before SLUB had
percpu sheaves.

Since commit e47c897a2949 ("slab: add sheaves to most caches"),
skbuff_head_cache has percpu sheaves. slab_free() and
kmem_cache_free_bulk() put a same-node object into the freeing CPU's
own sheaf, whatever CPU allocated it (can_free_to_pcs() checks only the
node). A same-node alien skb is therefore as cheap to free locally as
on its allocating CPU, and deferring it only adds the cost of the
deferral: the shared defer_count/llist cache lines and a kick IPI to
the allocating CPU. Remote-node objects still bypass the sheaves, so
returning those to their own node remains worthwhile.

Only defer when the allocating CPU's memory node differs from the
current one. cpu_to_mem()/numa_mem_id() follow the same nearest-memory
node that can_free_to_pcs() uses. Bogus alloc_cpu values still go to
skb_attempt_defer_free(), which warns about them.

Drivers that free completed TX skbs with napi_consume_skb() pay this
cost whenever TX completion runs on a different CPU than the one that
allocated the skb. That is common for TCP when GSO segments in software:
skb_segment() allocates every segment on the CPU that transmits it, and
the completion runs on the CPU that services the TX queue.

Measured with the ENA driver, which calls napi_consume_skb() on TX
completion, TSO off, iperf2 TCP, skb_defer_max=128. Each value is the
P50 of the per-second total PPS over a 60 s run, averaged over the runs
listed.

c8gn.24xlarge (Graviton4, single NUMA node), P50 PPS averaged over the
6 combinations of 64/128 streams and MSS 96/192/340, 3 rounds:

                 Mpps (CV)        vs v7.4   call-function IPIs/round
  v7.4           22.74 (1.8%)       -       30.3M
  v7.4 + patch   24.45 (0.6%)     +7.5%     1.2M

c8gn.48xlarge (Graviton4, two NUMA nodes), NIC IRQs on node 0, iperf2
on node 1, same 6 combinations, 3 rounds:

                 Mpps (CV)        vs v7.4   call-function IPIs/round,
                                            node 0 / node 1
  v7.4           22.31 (1.4%)       -       23.5M / 4.1M
  v7.4 + patch   23.82 (0.8%)     +6.8%     0.07M / 4.5M

Fixes: e20dfbad8aab ("net: fix napi_consume_skb() with alien skbs")
Cc: stable@vger.kernel.org # 7.0+
Signed-off-by: Hazem Mohamed Abuelfotoh <abuehaze@amazon.com>
---
 net/core/skbuff.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1..63af031cee4e 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -1503,6 +1503,27 @@ void napi_skb_free_stolen_head(struct sk_buff *skb)
 	napi_skb_cache_put(skb);
 }
 
+/*
+ * Only hand an alien skb back to its allocating CPU when that CPU is on
+ * another memory node. A same-node free goes to this CPU's percpu slab
+ * sheaf as cheaply as it would on the allocating CPU, so deferring it only
+ * adds the remote kick. A remote-node object cannot use the local sheaf
+ * and is still worth returning to its own node.
+ */
+static bool skb_alloc_cpu_on_remote_node(const struct sk_buff *skb)
+{
+	unsigned int cpu = skb->alloc_cpu;
+
+	if (cpu == smp_processor_id())
+		return false;
+
+	/* Let skb_attempt_defer_free() handle, and warn about, bogus values. */
+	if (unlikely(cpu >= nr_cpu_ids))
+		return true;
+
+	return cpu_to_mem(cpu) != numa_mem_id();
+}
+
 /**
  * napi_consume_skb() - consume skb in NAPI context, try to feed skb cache
  * @skb: buffer to free
@@ -1525,7 +1546,7 @@ void napi_consume_skb(struct sk_buff *skb, int budget)
 	DEBUG_NET_WARN_ON_ONCE(!in_softirq());
 
 	if (!static_branch_unlikely(&skb_defer_disable_key) &&
-	    skb->alloc_cpu != smp_processor_id() && !skb_shared(skb)) {
+	    skb_alloc_cpu_on_remote_node(skb) && !skb_shared(skb)) {
 		skb_release_head_state(skb);
 		return skb_attempt_defer_free(skb);
 	}
-- 
2.47.3

