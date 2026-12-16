Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457039;
	b=zRQKYBRLoAPvdbMf3rHF2AZiWnvwZun5IGGQjaEz1MwrXrYbiZntMsEKsYf7iluCp8oF
	 5uDTCmFLqocAXRg+tkPIfjKEbtpwS9bO3akbNXo7VEymX2SJhOFC0J0BjZsSzCpASN3T/
	 kaOWN4QfHm0zM+lpayZaBEUXOyqyapjP99SRbPGNpXHtRNAf9QnI5OFSTiCxMeheDHZ6M
	 pwXgSStn8VnNmU7aQhZC+jtXWND6Xk0Ff9kpIJkRdo9O/3XNyqQE/mtkFzUw/ckeJvDXr
	 PB05Ym3M40CmMYzHPvMr7t8fqtPkzZFgtipSTRzKu7+Nx4D+VG4mkvKIKZvVTASFKGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DNxC4FfcEsaWy9SsagyXrp6h13RX4l0+eNhwMBW8OME=;
	b=CTl+Kij96hF6ZDJ2211SpkYfJxKy4PB7ObGjqR+saS0sM9nOkMBIUu4nvk+FuC2TvwQN
	 GHY44MV2APvAGzYL0R8jGnM1RYb0sARPTsEgKfPbpqIRixT6XmzBunKQMy/TLBuR4KASt
	 s6TVYX+f3kWazRFarNprHFkDyKeSHTaDXuB8uuIZhloQRx6qHeCGTZRN05YCYZmKC+0wE
	 teDwJcHOx94eWTvlh3btb4tBp4KfmUh5nogKxmmyGb4z/xxkJU518cobfG76axKWlSiC6
	 LYiOy04K/m3T0BrRsKIFeE9ZaShp3BEzi1awTCZd/F1vaR3I8c4+ktR0X+IjOAI3Xgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUFlMj6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0680606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUFlMj6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54981F01569;
	Wed, 16 Dec 2026 21:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457038;
	bh=DNxC4FfcEsaWy9SsagyXrp6h13RX4l0+eNhwMBW8OME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BUFlMj6dV6IcxNYHy5SOr0J9p1q2dfSMN73i61IXXR5lZZKuE8by7Gxoc7XalnU2I
	 JBfqv14F0X1tuwCKDjmOeJ2EFcBHEqYhyMwO7JIn6zxGUqwt8oW9lCnqXMNMVQopmT
	 adgcpO8AxFa8JIcgaNaW2GGBISl1QSyQhWNHoR19hpN4CH+EKVCK9Euh+tggpoOFFv
	 yE3j/YIB92H9mBsvfoh5WLLF4aBBPuHcRVWU01MDnZsycXDJLrsPzNkPFQIwqSLjYK
	 1O6pNr8BtouHCIzUS45Eqm/A5M77h6MMI/bo1VDr4MkhN6ce6fW6LoVxaRvF3LIZ+q
	 qrkCDtI19+QUg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Christop Hellwig <hch@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/4] vmalloc: use for_each_vmap_node() in purge-vmap-area
Date: Wed, 16 Dec 2026 16:37:13 -0500
Message-ID: <20261216213702.2036102-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213702.2036102-1-sashal@kernel.org>
References: <2026121540-underage-pelican-9509@gregkh>
 <20261216213702.2036102-1-sashal@kernel.org>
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

From: "Uladzislau Rezki (Sony)" <urezki@gmail.com>

[ Upstream commit 24c76f37ab3fb2f3a202eaa678334b216f8bd161 ]

Update a __purge_vmap_area_lazy() to use introduced helper.  This is last
place in vmalloc code.  Also this patch introduces an extra function which
is node_to_id() that converts a vmap_node pointer to an index in array.

__purge_vmap_area_lazy() requires that extra function.

Link: https://lkml.kernel.org/r/20250408151549.77937-3-urezki@gmail.com
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Cc: Christop Hellwig <hch@infradead.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: dbbff8e499fc ("mm/vmalloc: use dedicated unbound workqueues for vmap drain")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmalloc.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 2881a0e7ecd61..ca701808ee254 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -979,6 +979,19 @@ id_to_node(unsigned int id)
 	return &vmap_nodes[id % nr_vmap_nodes];
 }
 
+static inline unsigned int
+node_to_id(struct vmap_node *node)
+{
+	/* Pointer arithmetic. */
+	unsigned int id = node - vmap_nodes;
+
+	if (likely(id < nr_vmap_nodes))
+		return id;
+
+	WARN_ONCE(1, "An address 0x%p is out-of-bounds.\n", node);
+	return 0;
+}
+
 /*
  * We use the value 0 to represent "no node", that is why
  * an encoded value will be the node-id incremented by 1.
@@ -2324,9 +2337,7 @@ static bool __purge_vmap_area_lazy(unsigned long start, unsigned long end,
 	 */
 	purge_nodes = CPU_MASK_NONE;
 
-	for (i = 0; i < nr_vmap_nodes; i++) {
-		vn = &vmap_nodes[i];
-
+	for_each_vmap_node(vn) {
 		INIT_LIST_HEAD(&vn->purge_list);
 		vn->skip_populate = full_pool_decay;
 		decay_va_pool_node(vn, full_pool_decay);
@@ -2345,7 +2356,7 @@ static bool __purge_vmap_area_lazy(unsigned long start, unsigned long end,
 		end = max(end, list_last_entry(&vn->purge_list,
 			struct vmap_area, list)->va_end);
 
-		cpumask_set_cpu(i, &purge_nodes);
+		cpumask_set_cpu(node_to_id(vn), &purge_nodes);
 	}
 
 	nr_purge_nodes = cpumask_weight(&purge_nodes);
-- 
2.53.0

