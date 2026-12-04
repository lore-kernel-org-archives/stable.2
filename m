Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354176;
	b=qAgi8rQ8lWz+AlfktM/6TKoXCY+KdBg/yLQZF5D/A4Oq2dvkEntl5BbNBJILOntgVwXY
	 IuFUrQFHhwbD1/9VyqHsGda0YnFrxVZGpnOT9Z//ezGDe+ZKJlzLVfBlON8ZbAcKgyFfP
	 nIgAZF4bpAUuDi3N581nMMDYx3VQ9eo3hWS2okSjDOsVKMwbd3FszvGMUgxfVYkGH4v9e
	 tMUXpi0aD28TU4q+a23nwvgQLyz0DdxjgelKgrjPrgRvuzadDEXhh/tsqtEwRCKhq/G0J
	 5zv/y3BcSVmFG111xzVa0yzgvJ2Sjy1q87etIQy1UcpsFVzXZUQsAx/RYb03yCUOPlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jN7qtCYss8ss8etm+Zwmat8t2kEW8xlozjwbVxFcKJM=;
	b=j0GzMwOyxLxY2kS2w4mchVL8kAz0s/MAr3hzHWsVZpzHR/jrXQSWPAj3GwJcxAMj6L0S
	 uO6eYsXu5v3+K1HCKfmL0LooCZCZ/3bnIunRy9OVC/F/fV4fT4BzXVDucQKXmRr/m6yfS
	 cgrz7E+GeWOkoqDGBUbTNEPlO/FwHY7BsBPl3lu6r2EWX3YgRsQDVji3RV+8BaQ9iS1Wi
	 QA78LXdmgSBV8MGZN3jm1j/1ZQSXWBprO/exm598xGiKs3HUdbT8YMEZY9Hr93atUtOjF
	 l3np1vB5vKtLMu12ntQD2cUl+bMyKigIwdbOlyYI0IPHz72YzSicjB9w/2lgZazblRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO8LuSja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DCD606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YO8LuSja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9589F1F000CE;
	Fri,  4 Dec 2026 03:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354176;
	bh=jN7qtCYss8ss8etm+Zwmat8t2kEW8xlozjwbVxFcKJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YO8LuSjaqms13ggHuj0XhKa4dGJ2QmSqbmd5GX3Pz0j5T/1SssGemCUnElaPgWMZP
	 plhkKk8lCr7baTltog7WOM1nSA2FBjBSUVDDd7HgBPci5L4o5PbXDgGcFRKSIDmbGb
	 VzF1X0t9/ZBWx9J74jSnc87daSx41sYrQrFa6Ife4oFShCOQYRKio4Vs5JmDmuje8x
	 m6pPE8SlwY4nnd12Oow62pKI7l9Su7e1Uq5IWUw+OnBHgcUv/GU1El4Eg1ZtFbyK/W
	 cLEBbugOB9YjCVEjiHVNiJHa4C//KCds0lu4+lNIPkkLy077E1qujpAnvyv+vG2sfg
	 MKhC06k+LbS/g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam
Date: Thu,  3 Dec 2026 22:16:13 -0500
Message-ID: <20261204031559.2315177-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204031559.2315177-1-sashal@kernel.org>
References: <2026120208-tree-unworn-aafb@gregkh>
 <20261204031559.2315177-1-sashal@kernel.org>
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

From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

[ Upstream commit e3916fa03f4d300be91468a7b7a608d38b6b3277 ]

Temporary Tx rings built by i40e_set_ringparam() while resizing
descriptor counts are shallow struct copies of the live vsi->tx_rings[]
entries, so they retain the same ring->netdev and ring->queue_index as
the live ring they are staged to replace.

If an error path frees one of these clones with
i40e_free_tx_resources() before i40e_down() has run - either the
i40e_setup_tx_descriptors() failure unwind loop, or the free_tx: error
label - i40e_clean_tx_ring() will call netdev_tx_reset_queue() on
txring_txq(tx_ring), which resolves to the *same* netdev_queue as the
live ring because netdev/queue_index alias. That call resets the
queue's BQL/dql state (dql_reset(): num_queued = num_completed = 0)
while the live ring is still actively transmitting and completing
Tx on that same queue.

The next time the live ring reports completions for bytes that were
queued before the reset, dql_completed() can underflow its own
sanity check and hit:

	BUG_ON(count > num_queued - dql->num_completed);

i.e. a guaranteed kernel panic, not just a warning, given a queue with
outstanding (queued but not yet completed) Tx traffic at the moment
the clone is freed.

Reproduced on real hardware by forcing i40e_setup_tx_descriptors() to
fail partway through building tx_rings[] while flooding real Tx
traffic on the affected queues:

    kernel BUG at lib/dynamic_queue_limits.c:99!
    RIP: 0010:dql_completed+0x285/0x2a0
    Call Trace:
     <IRQ>
     i40e_napi_poll+0x74b/0x1700 [i40e]
     __napi_poll+0x10a/0x200
     net_rx_action+0x2f7/0x380
     handle_softirqs+0xcc/0x270

Confirmed the same trigger no longer panics with this fix applied,
including repeated resize/traffic cycles.

Clear the clone ring netdev before freeing it in both error paths, so
i40e_clean_tx_ring()'s existing `if (!tx_ring->netdev) return;` guard
skips the netdev_tx_reset_queue() call for the clone. This mirrors the
same idiom i40e already uses for XDP Tx rings, which also have no
netdev_queue of their own (ring->netdev = NULL in i40e_vsi_setup_tx()).
Only the temporary, about-to-be-freed clone is touched; the live ring
in vsi->tx_rings[] keeps its netdev.

Fixes: 9f65e15b4f98 ("i40e: Move rings from pointer to array to array of pointers")
Cc: stable@vger.kernel.org
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113004602.129864-4-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 6d2b076049f7e..0e5b4569e84ec 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -2143,6 +2143,8 @@ static int i40e_set_ringparam(struct net_device *netdev,
 					i--;
 					if (!i40e_active_tx_ring_index(vsi, i))
 						continue;
+					/* not live yet, skip its BQL reset on free */
+					tx_rings[i].netdev = NULL;
 					i40e_free_tx_resources(&tx_rings[i]);
 				}
 				kfree(tx_rings);
@@ -2248,8 +2250,11 @@ static int i40e_set_ringparam(struct net_device *netdev,
 	/* error cleanup if the Rx allocations failed after getting Tx */
 	if (tx_rings) {
 		for (i = 0; i < tx_alloc_queue_pairs; i++) {
-			if (i40e_active_tx_ring_index(vsi, i))
+			if (i40e_active_tx_ring_index(vsi, i)) {
+				/* not live yet, skip its BQL reset on free */
+				tx_rings[i].netdev = NULL;
 				i40e_free_tx_resources(&tx_rings[i]);
+			}
 		}
 		kfree(tx_rings);
 		tx_rings = NULL;
-- 
2.53.0

