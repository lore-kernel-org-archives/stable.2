Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797071880;
	b=13Z4v9tK0ZwM2DorxyrDg8CZnBUAL0utYJ8c2fqUovx3pLC2k6cmR3fdblStXuNZoKyT
	 VPqWKicf5htnzR4uDQDM9SqW8X5jwO9yYWqDlOe0yg6x0qcPsJoSnN5uj1bi4yUvitnZn
	 qxEAuYAuteTGQm7KsuChg6Vv0ZaXboIdOsKGYgeFslN896YIsOydXI3k0hA8tb/U0PGmG
	 vTcKPwGNsCV/BGDN7RBAtHOY2wpGvTkYk62HxOcp8CmOWFyTbmhE7PLvLz8CHTB7zc8oR
	 S54Ngc2pDPesnyLTAXbfq79vF4Jvja3jWDLnwNhslf1yDejUcGvGtp/kWcXdR/Zdajg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071880;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	b=bLfE71JdR2F2UZfdBioTifHOHp+duXkf96k7nuzZ9Iwf29HF50k/oqlgXIhrqFRi2mgX
	 n2zDw9sTws+NINjQeLXEStoUqGcGssFOZlo18sniV2e7TD0BgCrhmXGOnSGb0EAV0bxAr
	 Jb6hD87jNEEVfKm9BckwDXgBBT4/GZ8gZLW8rL/ODdfVfKS3zj55allGA8eg5CW+nUbNF
	 4PAGlZJ6/LBWSCYbPY5KoApTnImLSOxQs2QaAKAdQkocZfGRIsZgO66eG4NdXoO3DafUs
	 Ap0oHP6qFUhatk8ws3Wnrad6gUYCqw61kdBrOYg/VJFNy235PkVip4GCWpGDYNLclhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iic7ofPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D862606A31A;
	Sat, 12 Dec 2026 10:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iic7ofPU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797071880;
	b=uUBByVXHB01wfdDcK//bYi6JnYcJSrrUAXe00USH1Ji4TYyGPXjTfpOBIsyXBGjjTrgo
	 ufxeAZD1/PKVxxuvmKpJSKz6AG+WyKY3d+5plj5dZte4gvpncWrul6TU289akNTd3LXzd
	 qO33rcOb0+hwQ9NYV1JvMGSBcDymlNWjBxxWx0rkcwCr8UncUAP1fX06PcZexQrUitoTw
	 XPJf9pBLoM0eWodEEwk1tJ4oMmPjyPVR/gwKYSdmdV6DPPmYaBq2JIDtFNuyYoskK7tgL
	 QaolQYLACqtfT5uDIzhwbNLs68hLD3j7Hf7w9OSRP6WdU6ouBi2etjRe+eQ4oy/7fCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797071880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	b=c8SVcCv89yu3uv+Mhzg6RlprAVwI1ZBkxfXTQOmNg2ffO7eHNDrJJNf3SygcY5STFx/L
	 ipkkAc350gUdRt3Otv5q54cnHJZgDxPMnj080fO0RYDeQvllWCTSWakrfotSsB1IAC28Z
	 FuAPwpg7WYdw0PI7P7myK/1/wjVXHzB+Vgkn2SLv4NaIN+KmnhCQ6JpDahHkuSLKcbN8u
	 jywTaM42ycK8571GVceQVb8XcyKqjchp9cRy6hx95zBPwM83KB+/3pvEDAh8wKh/o+DXL
	 iKLM8eU0SnMvpTRiIHUQQsaqPp+hNcDJVutSb14gxPd1KQ7F7kwtSDQ0g9FD+VpHtbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A2D91F00936;
	Sat, 12 Dec 2026 10:37:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071880;
	bh=BeXe1Xp9Di09mU7ohVtydaTi+hMSnm3FhJZYoE3Q5A0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Iic7ofPUiFP2Bu2dCgQ3kC+1u029dDZ45nhyIyQbXZdU34HeK+BwBnQej9ucAWHuf
	 wS2ieMK/JdWK3eH+TKDl01a1l/VvPngBlLyeIpWhwHzbLxGnyFFEk+AR2j2Nz5tIJS
	 rylbYdopz67FujkfyJ8c5LxTQRy9iwscoNa/EMw/orqmuP1RaBpVtDJRLbBcjeRPo1
	 f8U94ZQLwLwv2pSpSYtcOnhr576WeNrKV4H9+4oc5HbYz59pUNbnHwLb8/6O9JCeQW
	 H3hMpvXeSqSwiQZnjRQGG9Nf2y3bmI4FAmk0qw/BEPpS2NqkZK7JOyD8uGNDqg04vI
	 yDn69zKQnzzLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1861052DF8;
	Sat, 12 Dec 2026 10:37:59 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 18:37:54 +0800
Subject: [PATCH] mm/slab: always queue irq_work in defer_free() and
 defer_kfree_rcu()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-patch-fix-mm3-slub-defer-free-irqwork-v1-1-2ee9185b0454@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNSw7CMAwFr1J5jSWSokZwFcQiTRwaoD+7BaSqd
 68py5HmzVtAiDMJXIoFmN5Zct8pmEMBofHdnTBHZbBHWxlrLA5+Cg2m/MW2LVFec42REjEmJpV
 5/PT8xMq709mVNroYQFsDk072n+vtzzLXDwrTLw7rugHCoR9kiQAAAA==
X-Change-ID: 20261212-patch-fix-mm3-slub-defer-free-irqwork-6a749732d7dc
To: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Alexei Starovoitov <ast@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797071877; l=5135;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=niiPw+ukvZBgXqdZqI3J6q9eixPPEY4eNtWO+dE5wUI=;
 b=BtH2E7rmpb4fHGGxNC0eRNjUM6tp++OOsLOjqxowR1HDcL7zTgyQchLGbKTlJ6fwBdxJn8kdV
 fRl8k+Mfs8nBp5zv8Adas3t+M1r6DHlRgJshBWkhlCmdAlgkcUYojN+
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

defer_free() and defer_kfree_rcu() disable preemption via guard(preempt)()
but can still be interrupted by an IRQ, NMI, or instrumentation handler
between llist_add() making the list non-empty and
irq_work_queue(&dpw->work) claiming the per-CPU work item.

If the interrupting context calls the same function (adding to the same
list), llist_add() sees the list already non-empty and returns false,
skipping irq_work_queue(). Once that nested call returns, another CPU
entering deferred_work_barrier() (such as from kmem_cache_destroy() or
kvfree_rcu_barrier()) can see IRQ_WORK_BUSY clear on the interrupted CPU
and return immediately while the nested caller's object is still pending on
dpw->objects or dpw->objects_by_rcu. During kmem_cache_destroy(),
__kmem_cache_shutdown() then detects remaining objects, causing
kmem_cache_destroy() to emit a WARN and leak the cache.

Call irq_work_queue(&dpw->work) unconditionally after llist_add() in both
defer_free() and defer_kfree_rcu(). irq_work_claim() uses a full-barrier
atomic_fetch_or() to set IRQ_WORK_PENDING | IRQ_WORK_BUSY, ensuring
IRQ_WORK_BUSY cannot be observed clear after defer_free() or
defer_kfree_rcu() returns until an irq_work_single() that cleared
IRQ_WORK_PENDING and executed its pairing smp_mb() after the llist_add()
has finished running deferred_percpu_work_fn(). With producers stopped
prior to the barrier, deferred_work_barrier() cannot return before all
previously deferred objects have been passed to __slab_free() or
kvfree_call_rcu() (with subsequent RCU reclamation still synchronized by
kvfree_rcu_barrier*()).

When IRQ_WORK_PENDING is already set, irq_work_claim() returns false
without re-queuing the work item or raising an extra IPI, and the normal
per-CPU sheaf fastpath is untouched.

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Fixes: 3bc999d944b3 ("mm/slab: introduce kfree_rcu_nolock()")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
This issue was investigated and the patch drafted with the assistance of
an AI coding assistant, and the change has been reviewed and verified by
the submitter.

Testing:
- Built arm64 kernel with CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_SLUB_DEBUG=y,
  CONFIG_SLUB_RCU_DEBUG=y, and CONFIG_SLUB_KUNIT_TEST=m (also
  compile-tested CONFIG_KVFREE_RCU_BATCHED=n) and booted under QEMU
  (4 vCPUs).
- Unpatched (slab/for-next 634df9537f52): an out-of-tree kprobe-assisted
  SMP test module hooking irq_work_queue() entry to deterministically hit
  the nested re-entry window reproduced deferred_work_barrier() returning
  prematurely and triggering "Slab cache still has objects" WARNs in
  kmem_cache_destroy() on both default and slab_tiny=1 boots.
- Patched: the exact same kprobe-assisted tests passed (0 failures across
  default and slab_tiny=1), and module-built slub_kunit.ko passed 9/9
  tests on both default and slab_tiny=1 boots with zero KASAN or lockdep
  warnings.
- Scope note: reproduction used an out-of-tree kprobe to inject the
  nested re-entry; bare-metal cycle benchmarks, PREEMPT_RT runtime
  testing, and KCSAN were not run. If the extra irq_work_claim()
  atomic_fetch_or() on batched slowpath frees (e.g. slab_tiny or
  cross-NUMA kfree_rcu_nolock bursts) is a concern, an alternative is
  gating irq_work_queue(&dpw->work) with !irq_work_is_pending(&dpw->work)
  (relying on llist_add()'s full barrier paired with irq_work_single()'s
  smp_mb()).
---
 mm/slub.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index f0ba388d573a..cd80b5d7f754 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -6659,8 +6659,15 @@ static void defer_free(struct kmem_cache *s, void *head)
 	head = kasan_reset_tag(head);
 
 	dpw = this_cpu_ptr(&deferred_percpu_work);
-	if (llist_add(head + s->offset, &dpw->objects))
-		irq_work_queue(&dpw->work);
+	/*
+	 * Queue irq_work unconditionally: an interrupting IRQ/NMI may add an
+	 * object after llist_add() here makes the list non-empty and before
+	 * irq_work_queue() claims the work. If that nested call skipped
+	 * queuing, deferred_work_barrier() could observe the work as idle and
+	 * return before the object is processed.
+	 */
+	llist_add(head + s->offset, &dpw->objects);
+	irq_work_queue(&dpw->work);
 }
 
 void defer_kfree_rcu(struct kvfree_rcu_head *head)
@@ -6670,8 +6677,9 @@ void defer_kfree_rcu(struct kvfree_rcu_head *head)
 	guard(preempt)();
 
 	dpw = this_cpu_ptr(&deferred_percpu_work);
-	if (llist_add((struct llist_node *)head, &dpw->objects_by_rcu))
-		irq_work_queue(&dpw->work);
+	/* See comment in defer_free(). */
+	llist_add((struct llist_node *)head, &dpw->objects_by_rcu);
+	irq_work_queue(&dpw->work);
 }
 
 /* Must be called before flush_rcu_sheaves_on_cache() */

---
base-commit: 634df9537f520b325d7da52eb50acb2360f7ee4c
change-id: 20261212-patch-fix-mm3-slub-defer-free-irqwork-6a749732d7dc

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


