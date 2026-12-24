Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071564;
	b=fVO1pwh3z1sdOcZxHxufPtiyN2CHsl5zqjvDiivgDPxzv9U+GPuMgO0Ef5QvwDJYTxtI
	 6gZwNVU3CO4UkXZo+SGz2OwKEdiTnkslDuehzArHa3q9Ow4t+FPBuQaxJpvY4VRDl5vlh
	 PvSuchJgiWbOrE7Dt9vTG1FRtESYctohwTtNlhif+DMIwur0iUi16mnsw+dFZBJwpawdN
	 4S0smqOE5yvrgic3vr4pXIfY8gGIq43bnkpPcO4R3BCTL7EEwWQOdAwylKccyaoFwOlNH
	 /l0pIQ+9GtWtIVQkTkF0VW5n2CsB1QW4WznU9VfoeibWHRU6fVdRiKvfTBY/orpmmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ztUXa/xibnD5Wf6SF8UFkWJ3GTaQBvnBg9LsvA3aw0o=;
	b=3J8VUVBqbFA8wB/lS6W563AiFTH2GvGnejt+54jgIJq9XO/EOtN1IyDfiHE0S6I5Xg3H
	 /QewxtiEwMEOs1UJVZaYdfRFBM0AuZ6PVtnUA/A68pXv0yt3EB9F0UYjZyAie0jJM7CjI
	 n1aHOr81PcCytu2HKW1ePmqL0Dn0Ch5o0SeGjGis4alpFKK/AV0+ORm1mQ1l6thkT7mFx
	 LBGqGAwquLxIoSd22ngEdcRziXRjzIvFp6rnxiggY9WiqQqDc9rg97cj6lcVIT1LD9gjp
	 UtSt41npLSpvdq1/gOut6WvFRFWYlzDbjhmG/wd1Qzxow7ldm325o91Dh9v2Xp1cmGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="fog+q2z/";
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3BC606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3BC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--joshwash.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fog+q2z/
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-58653e4fc00so1612114b6e.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798071563; x=1798676363; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztUXa/xibnD5Wf6SF8UFkWJ3GTaQBvnBg9LsvA3aw0o=;
        b=fog+q2z/XghF+Bx8T0MFuCCFp8qG+qvLHgcVg51pzPvqrAaWn1HayuafF45xyiaNG1
         bbuRMx5XQSzIHAof5XyAEWK+9vkyBmsvKyWNwUB69YTUySaor5dz3sIaBbOGRqVkSGPV
         vZjwHoYN72wGrqpaNFLwwXrOukvok+8Mx22hApJyYe701Asmo8CIpAGgWRs5hXMsCpn4
         Et3t778dJvJrgeUGaHgT/Jkj0ID3JrzIf3a/wsFMkrNvkiAU+71zSNBA4A6IdNfvH6ii
         4N5jR/qv500CmzFHJzkMuHxTV5nrLyAcUwW57uBgE3W9QIybnZ46UqYzLRFcfEGwB5B6
         0hYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071563; x=1798676363;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztUXa/xibnD5Wf6SF8UFkWJ3GTaQBvnBg9LsvA3aw0o=;
        b=N7yPiFMbKwaM3BZpb7oIKrIhX10QC+Bt5fGqwKV4BQzTo0PTXLYTFuaxP1cZKb91Aw
         ew/HC03xk/fyV88iM1ZSftfog+bmNQd1xXy33+aV3HAMQ2TD5ceFIKEO7n9euitZp/ed
         at+PXgS76oWK3tqvJZiN852qsxWQQFKJHT4Hu1Qj/NqmgMZxCqSOxqvQYby5qT/ZT9tI
         cHz1PrQiWx+t3bLra4MAuC9itpmRfMkAeciV5HygoeLBxEB+4KhWwUXIysWLYTuYsgdB
         wMX56f8aBauJZkusHlA7rZrrLX3uvQZbJbRjIvk8ZTZZU7Ve9SjHq87c39PVMKQiEtAk
         5+8Q==
X-Forwarded-Encrypted: i=1; AL+hErFq47d2Lhj9L4mWxMSRyCw2KxT9DI5LVPbUOwzycoxdo5tjJeGJ1/AKhUWwv47kW1QA+avmw2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOghI1qalqiPkyj9aqlFqQusvZLFMg/ogbE2X5ygo+NH/0qJrC
	v857UFodwpfrtDWWh2x5yHow+LnR80HszsAGw71W8wy3Scu8Ti997iQbsAQxDmx+nfBKEM4A5ld
	sRFB7eJNENqNHTQ==
X-Received: from iobp14-n1.prod.google.com ([2002:a05:6602:868e:10b0:9eb:43b8:6dab])
 (user=joshwash job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:318d:b0:571:7f0f:924f with SMTP id 5614622812f47-5899e7bd511mr6274461b6e.63.1798071562884;
 Wed, 23 Dec 2026 16:19:22 -0800 (PST)
Date: Wed, 23 Dec 2026 16:19:14 -0800
In-Reply-To: <20261224001915.287248-1-joshwash@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224001915.287248-1-joshwash@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224001915.287248-2-joshwash@google.com>
Subject: [PATCH net v2 1/2] gve: Only assign IRQ affinity to online CPUs
From: Joshua Washington <joshwash@google.com>
To: netdev@vger.kernel.org
Cc: Joshua Washington <joshwash@google.com>, Harshitha Ramamurthy <hramamurthy@google.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Jordan Rhee <jordanrhee@google.com>, Willem de Bruijn <willemb@google.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Matt Olson <maolson@google.com>, 
	Amaan Cheval <amaan.cheval@gmail.com>, Ankit Garg <nktgrg@google.com>, 
	Simon Horman <horms@kernel.org>, Jeroen de Borst <jeroendb@google.com>, 
	David Awogbemila <awogbemila@google.com>, Catherine Sullivan <csully@google.com>, 
	Eugene Lee <eugenehlee@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Eugene Lee <eugenehlee@google.com>

gve_get_node_mask() returns cpu_all_mask when priv->numa_node is
NUMA_NO_NODE, and gve_setup_notify_blocks() iterates node_mask without
filtering against cpu_online_mask or holding cpus_read_lock(). As a
result, IRQ affinities can be assigned to offline CPUs or walk past
nr_cpu_ids if the device's NUMA node has no online CPUs.

Replace gve_get_node_mask() with gve_get_numa_cpu() to select online
CPUs on the device's NUMA node first (wrapping within the node, and
falling back to cpu_online_mask when NUMA_NO_NODE or the node has no
online CPUs). Hold cpus_read_lock() while setting IRQ affinities in
gve_setup_notify_blocks(), and split TX/RX block indices on
priv->num_ntfy_blks / 2 to match gve_rx_idx_to_ntfy().

This issue was found by Sashiko during review of a related XPS change
and confirmed by code inspection but not triggered directly. The fix was
tested on single-NUMA and multi-NUMA GCE gVNIC VMs using both GQI and
DQO queue formats.

Fixes: d991666b7b69 ("gve: make IRQ handlers and page allocation NUMA aware")
Cc: stable@vger.kernel.org
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Signed-off-by: Eugene Lee <eugenehlee@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
---
Changes in v2:
- New patch split out from v1 to assign IRQ affinities only to online
  CPUs under cpus_read_lock(), avoiding offline CPUs and stale cached
  masks across CPU hotplug (Sashiko).

 drivers/net/ethernet/google/gve/gve_main.c | 49 ++++++++++++++--------
 1 file changed, 31 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5156259232b2..2902988fd270 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -6,6 +6,7 @@
 
 #include <linux/bitmap.h>
 #include <linux/bpf.h>
+#include <linux/cpu.h>
 #include <linux/cpumask.h>
 #include <linux/etherdevice.h>
 #include <linux/filter.h>
@@ -502,12 +503,25 @@ static void gve_free_notify_blocks(struct gve_priv *priv)
 	priv->msix_vectors = NULL;
 }
 
-static const struct cpumask *gve_get_node_mask(struct gve_priv *priv)
+/* Caller must hold cpus_read_lock(). */
+static unsigned int gve_get_numa_cpu(struct gve_priv *priv, unsigned int idx)
 {
-	if (priv->numa_node == NUMA_NO_NODE)
-		return cpu_all_mask;
+	const struct cpumask *node_mask;
+	unsigned int num_node_cpus = 0;
+	unsigned int cpu;
+
+	if (priv->numa_node != NUMA_NO_NODE) {
+		node_mask = cpumask_of_node(priv->numa_node);
+		num_node_cpus = cpumask_weight_and(node_mask, cpu_online_mask);
+	}
+
+	if (num_node_cpus)
+		cpu = cpumask_nth_and(idx % num_node_cpus, node_mask,
+				      cpu_online_mask);
 	else
-		return cpumask_of_node(priv->numa_node);
+		cpu = cpumask_nth(idx % num_online_cpus(), cpu_online_mask);
+
+	return cpu;
 }
 
 static int gve_alloc_notify_blocks(struct gve_priv *priv)
@@ -592,10 +606,8 @@ static void gve_teardown_notify_blocks(struct gve_priv *priv)
 static int gve_setup_notify_blocks(struct gve_priv *priv)
 {
 	const struct gve_ctrl_ops *ops = priv->ctrl_ops;
-	const struct cpumask *node_mask;
-	unsigned int cur_cpu;
-	int i;
 	int err;
+	int i;
 
 	/* Setup Management Vector */
 	err = ops->setup_mgmt_irq(priv);
@@ -605,8 +617,6 @@ static int gve_setup_notify_blocks(struct gve_priv *priv)
 		return err;
 	}
 
-	node_mask = gve_get_node_mask(priv);
-	cur_cpu = cpumask_first(node_mask);
 	for (i = 0; i < priv->num_ntfy_blks; i++) {
 		struct gve_notify_block *block = &priv->ntfy_blocks[i];
 		int msix_idx = gve_ntfy_to_msix_idx(priv, i);
@@ -624,17 +634,20 @@ static int gve_setup_notify_blocks(struct gve_priv *priv)
 		}
 		block->irq = priv->msix_vectors[msix_idx].vector;
 		block->irq_requested = true;
-		irq_set_affinity_and_hint(block->irq,
-					  cpumask_of(cur_cpu));
+	}
 
-		cur_cpu = cpumask_next(cur_cpu, node_mask);
-		/* Wrap once CPUs in the node have been exhausted, or when
-		 * starting RX queue affinities. TX and RX queues of the same
-		 * index share affinity.
-		 */
-		if (cur_cpu >= nr_cpu_ids || (i + 1) == priv->tx_cfg.max_queues)
-			cur_cpu = cpumask_first(node_mask);
+	cpus_read_lock();
+	for (i = 0; i < priv->num_ntfy_blks; i++) {
+		unsigned int idx;
+		unsigned int cpu;
+
+		/* TX and RX queues of the same index share affinity. */
+		idx = i % (priv->num_ntfy_blks / 2);
+		cpu = gve_get_numa_cpu(priv, idx);
+		irq_set_affinity_and_hint(priv->ntfy_blocks[i].irq,
+					  cpumask_of(cpu));
 	}
+	cpus_read_unlock();
 	return 0;
 
 abort:
-- 
2.98.0.rc2.307.g244b56dba8-goog

