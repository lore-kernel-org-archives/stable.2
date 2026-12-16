Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462786;
	b=zaTs7oHVkHJaOcWHhcADGxi0ureHorCepur3CpKwMCBOkusIKt4C9BFWoIy6tp/13rNR
	 MksYJsgq0GH8T+NC27jpMXYPYO9658tipi+Kq/bWGL6TfGGoALpXnn69H0leAEwDslfff
	 CaeIULcNGa4wU8yST5qL2XvH/yABD2WvG4R7b/0MoMKZtcdjcoy+243JdWQnRTxZKq01f
	 YZP6cingLaH1fNteHpV3SfATKEvThs/xsSypty5wJoZdU+2wRSyftHFJCPImSS5BBq7FJ
	 ax5qSbSo8LFjSNugMSzK8Fnk7FFFsIq0zP5/nfPn8GpcZTFZvMQbEGM70KH5m0yp8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462786;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mDDOIxa6Gs0vtu3Ur2UvQWEI6NaHR1EqSUo6++9oBYQ=;
	b=ejaD9ke89zyWkVxV23dsG1/ROPCXFvJKZmUi8eSy91gBgGOyg6BgwdlqPmG6MAPlFCdw
	 xsODp/6vT5K6Oq7Vj7CCofJGbud1R+QsHvjM8vJU+yujr2rY0WJCZxA6KvAWCR9X/RVkZ
	 oIxnS0H0vyHh8NaP4FxJFs2N6KupZpqkQJMmxl8/4hNn5q9i2f5aT3VKmBjOt0xeLFlBx
	 3vCPU5y6NDdgsjvkfq0PA8hxp8l2xRGpvWycwQ/FvKr5rnv0PXo0cvW4RW1VBY3MP2kav
	 6DjEHwUYw33LtAlbTzzF4sZg32yOd2EygWq4uWxUx4S7s9NgLnRwyZqGoxIsILvvqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nPVod4Jc;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F01606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=nPVod4Jc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797462785; x=1828998785;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=mDDOIxa6Gs0vtu3Ur2UvQWEI6NaHR1EqSUo6++9oBYQ=;
  b=nPVod4JcFFf+HNtLv7rwSGhoPV8k4lKI3dExzpTs5IBvyWjMR8t6enzQ
   gU4VgjuN5Jlk5OpD6mIUivHKbx/ZC+F1xK2FZB+Y9gdKPf47SbXKg2Ikz
   vd2hurc8XEEJGsTdjGVu8tVxbs8wp7/6Q1fT76S4IMpdUQT24D8e0Mgw3
   ZQIYTJGjoTLnru37DVEaOK2fPTMeGhOd6UgiVQHSlh2kVrpPj6ZGo/W/L
   UhG+WSwHLAphdde4wc/0LndfvT2RFbIkKfvdSKg1PWznoCTCttERLqNEs
   ALm8xTYAVKzKTSpzMA6X5Li7sTZT5I5e67tztF9V3q0yIz7w04uWeEyRH
   Q==;
X-CSE-ConnectionGUID: 2WQAiftyRKubXdZhu7vE/A==
X-CSE-MsgGUID: Ez1gRmr6TUKv8FIjs99HPw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37183580"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:13:05 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:16202]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id 13487775-49e1-4613-9e84-155a7b96cb8b; Wed, 16 Dec 2026 23:13:04 +0000 (UTC)
X-Farcaster-Flow-ID: 13487775-49e1-4613-9e84-155a7b96cb8b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 23:13:04 +0000
Received: from dev-dsk-mkbund-2b-9ea2efba.us-west-2.amazon.com (10.2.100.138)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 23:13:04 +0000
From: Mark Bundschuh <mkbund@amazon.com>
To: <stable@vger.kernel.org>
CC: Kumar Kartikeya Dwivedi <memxor@gmail.com>, Yuan Chen
	<chenyuan@kylinos.cn>, Alexei Starovoitov <ast@kernel.org>, Mark Bundschuh
	<mkbund@amazon.com>
Subject: [PATCH 6.12.y] bpf: Hold map BTF for the memory allocator destructor record
Date: Wed, 16 Dec 2026 23:12:58 +0000
Message-ID: <20261216231257.665790-1-mkbund@amazon.com>
X-Mailer: git-send-email 2.50.1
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Kumar Kartikeya Dwivedi <memxor@gmail.com>

[ Upstream commit ab39974240a0cff765f3bb9cce81d8001ffdb144 ]

bpf_ma_set_dtor() duplicates map->record so that the bpf_mem_alloc
destructor can release the special fields of hash and rhash map elements
once the allocator frees them for good. btf_record_dup() only acquires
references on kernel and module BTF. Fields whose types live in the map
BTF keep pointing into it: a kptr to a local type refers to map->btf,
and a list_head or rb_root field carries a value_rec owned by the struct
meta table of map->btf.

That borrowed state can outlive the map. When RCU callbacks are still in
flight, bpf_mem_alloc_destroy() copies the allocator and defers the final
drain, together with the destructor context, to a workqueue.
bpf_map_free() then frees map->record and drops the map's BTF reference
as soon as map_free() returns. Once the program that loaded the BTF is
gone as well, the BTF is freed while the worker still uses the
duplicate. The worker dereferences it through btf_is_kernel() and
btf_find_struct_meta() in bpf_obj_free_fields() when destroying elements
that were freed under RCU, and through btf_is_kernel() in
btf_record_free() when releasing the context itself:

  BUG: KASAN: slab-use-after-free in btf_is_kernel+0x19/0x30
  Read of size 1 at addr ffff88811505dce8 by task kworker/u16:2/50
  Workqueue: events_unbound free_mem_alloc_deferred
  Call Trace:
   btf_is_kernel+0x19/0x30
   btf_record_free+0xc7/0xf0
   htab_dtor_ctx_free+0x1a/0x30
   free_mem_alloc_no_barrier+0x39/0x230
   free_mem_alloc_deferred+0x2a/0x40
   process_scheduled_works+0x5ce/0x9d0
   worker_thread+0x42a/0x5e0
   kthread+0x1f5/0x230
   ret_from_fork+0x1dd/0x390
   ret_from_fork_asm+0x1a/0x30

  Allocated by task 358:
   __kmalloc_cache_noprof+0x287/0x510
   btf_new_fd+0xf7/0x3d0
   __sys_bpf+0x487/0x840

  Freed by task 0:
   kfree+0x186/0x560
   rcu_core+0x6f6/0xd40

Freeing a map that still holds more elements than the allocator's high
watermark is enough to get there, because the bulk free during teardown
queues the RCU callback that makes bpf_mem_alloc_destroy() defer.
Non-preallocated hash maps and resizable hash maps both register the
destructor and are affected alike.

Keep one reference on the map BTF in the destructor context. Every
non-kernel pointer in the duplicated record is either map->btf or memory
owned by it, so a single reference covers kptrs, list heads, and rb
roots, and mirrors what bpf_map_meta_alloc() does for the duplicated
record of an inner map. Release it only after the duplicated record has
been freed: the worker is preemptible and not in an RCU read-side
critical section, so dropping the last reference first would let the
BTF be freed while btf_record_free() still reads its fields.

Fixes: 1df97a7453ee ("bpf: Register dtor for freeing special fields")
Reported-by: Yuan Chen <chenyuan@kylinos.cn>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260901062845.1379760-3-chenyuan_fl@163.com
Link: https://patch.msgid.link/20260925064652.2261885-1-memxor@gmail.com
[ - 6905f8601298 ("bpf: Allow special fields in resizable hashtab") is
    not backported because it adds special field support to the
    resizable hashtab, absent here, so the fix goes into htab_set_dtor()
    and takes htab->map.btf.
  - Context differs due to commit: ae51772b1e94 ]
Signed-off-by: Mark Bundschuh <mkbund@amazon.com>
---
 kernel/bpf/hashtab.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
index 43c794906f41..00e45f554dc5 100644
--- a/kernel/bpf/hashtab.c
+++ b/kernel/bpf/hashtab.c
@@ -131,6 +131,7 @@ struct htab_elem {
 
 struct htab_btf_record {
 	struct btf_record *record;
+	struct btf *btf;
 	u32 key_size;
 };
 
@@ -510,8 +511,13 @@ static void htab_dtor_ctx_free(void *ctx)
 {
 	struct htab_btf_record *hrec = ctx;
 
+	/*
+	 * The duplicated record still points into the map BTF, so free it
+	 * before dropping the reference that keeps that BTF alive.
+	 */
 	btf_record_free(hrec->record);
-	kfree(ctx);
+	btf_put(hrec->btf);
+	kfree(hrec);
 }
 
 static int htab_set_dtor(const struct bpf_htab *htab, void (*dtor)(void *, void *))
@@ -535,6 +541,15 @@ static int htab_set_dtor(const struct bpf_htab *htab, void (*dtor)(void *, void
 		kfree(hrec);
 		return err;
 	}
+	/*
+	 * btf_record_dup() only acquires kernel and module BTF. Fields whose
+	 * types live in the map BTF keep pointing into it: kptrs to local
+	 * types refer to map->btf, and graph roots carry a value record owned
+	 * by its struct meta table. The context can outlive the map when the
+	 * allocator defers its teardown, so hold a reference of our own.
+	 */
+	hrec->btf = htab->map.btf;
+	btf_get(hrec->btf);
 	ma = htab_is_percpu(htab) ? &htab->pcpu_ma : &htab->ma;
 	/* Kinda sad, but cast away const-ness since we change ma->dtor. */
 	bpf_mem_alloc_set_dtor((struct bpf_mem_alloc *)ma, dtor, htab_dtor_ctx_free, hrec);

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.39.5

