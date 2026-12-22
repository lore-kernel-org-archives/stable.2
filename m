Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928765;
	b=gEhGqPAC3IvRKzzG4WSvk9Gz1lhOefNCZZ10qFWal2+c54ttRd21QxlKk/7PNX3KVs0P
	 N85T5G1SQEEqSxZr8q4CExKRONKRr/iyVD8EJjjUJ9vOPPWb+Umupm8h1BguCanZBxjBO
	 Ign+w4nKhJcEAeem6CLL4146SkJNyaPiBOld73UUwSuDGVj4KNgcwzd++xha6pHhi+p20
	 SPJOVUXjtc9x5cCX8hNIxvlNI5g5+UhFzlpxdVa5vz+FL7+mFIVcHTU6C/+Admzwz8CoS
	 cp3UnAhxB1jODq39r4vB6JnoU356j+llCXLPE27CpCnDOfNH8DNWzL6tiRQxtM1EC9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
	b=bhRmenlNWoVmnWblnCv4rtmlLAL+uDUso1oKtyReWHrR5Edf6X/QbfJb00hV+AxpXOex
	 /WIAbAWc/g4AgEfczCOD3kgQnrqs7Qg2mPpLT0y9ZltwpA/d0QAolT0oObmdz2jyNhvsa
	 3IH0RJdi6Cb53bVuFLYbFl6hbFs/nXG/n0hnQda31X/RU6xW9D8PTTEkEGMJ+G1NE9bE+
	 30/qgEteLk0W/4l5wcKGSsvL/SpxfYc6Yrk7Rv5VtGB3eziE7JGj1coafbW1qD63SmTqa
	 KLtMpqBpT+KAL4brKOw8OCY4Xwc4y6VpLaBuxCchI1irRqa72D4KDQu6bmhBebg4X2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+wFiKy;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B68606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+wFiKy
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so1176514eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928764; x=1798533564; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
        b=CQ+wFiKyNJUDXP/K94V71lB13X+5TdR+Aec/5b17Odh0xfeFgQuJLKg6JHzZCAaIMx
         /jOaSwy24maVkr7OyIk+7CeiaBGmGtfvEKQYAS58vWuEM8IbxHmIHp+QEdsVyxansT+l
         u3XGvRoge/NK0pPggy3DJgrL09dpCBvcNbg2hqhDE4F2RvL4etz0Eql60E9jCGLGzPDy
         g8xtQFQwB2lsIumn4sNMPgBejRoGX71vdGh2danJZRcsm8sse+QN+23sHOwDDyY755pr
         KxIJQFIT3ojq5mUbanxCheYwZ9zcI0tZAESUnx6TyPXbJI/mDqXstU+9V713kx6f4Sca
         3vaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928764; x=1798533564;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d19DG2LlukLp4vzO+yClRvG60kThsRyrGc84BgzNPro=;
        b=YORVpfAilef3dQzGzXnG05c2IRLw45nc7C8xQ/atzYMdY4TB+pt3CFCIqpsYkPhECg
         4TGMOoIEB4YKC6jNWtjBi+vdjOB2u/3Pj9DZ4+GRfwCqa+nTjIX9W7BAh7wcx8qWnzLL
         CJQhpY6InwzeImIL+SwklxxYzI/SUmIlWVxgf8nZEMTXYFQXQ0n6wSW/NxdjleJXINM+
         Z42Ct+f9PuO33430UmXz8vqScGKs/61RIWoCxPC7j9iu/0c7ySpSBE7vwWZvq2Ac3PIR
         gl+P3Y3lUfXqDujo/oX+c5KRUKHREDSOd4yiXedoV0UumAv7LDNdjwrskhUpNgNsRq3R
         t8pQ==
X-Gm-Message-State: AB4q+uFkISBU//4E4tW6vDz76hTktVxmVDHz7Y3jKfb7i0VNISWWC3lk
	LRfgTqrnm57mf6DrxanqhcKUeimKuJgM+9VcWl5S3P8AUv3sO9u2f+CVlQRE4Nv+i2RCPS95jm6
	vfGj/bwGuEpmOAsqDZB0+DYXRIgtH5sp+0GINnJpuKtMfoo0qX16oJGUXZ4PpV89SroCNH9D560
	PzpOFWrM9nQCGbh3j/fs6PZgd2wDbRnOyZZxKFeq9m+GgQygEs3rXi9LLeHHj5v8c=
X-Received: from dybnl22.prod.google.com ([2002:a05:7300:cf96:b0:38a:572d:8790])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:2398:20b0:36c:a44c:1763 with SMTP id 5a478bee46e88-38b2787dd7amr1225130eec.32.1797928764131;
 Tue, 22 Dec 2026 00:39:24 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:19 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222083919.1847464-1-kaleshsingh@google.com>
Subject: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale free pointer
From: Kalesh Singh <kaleshsingh@google.com>
To: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	android-mm@google.com, android-kernel-team@google.com, 
	Willy Huang <willyhuang@google.com>, Martin Liu <liumartin@google.com>, 
	Suren Baghdasaryan <surenb@google.com>, Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, 
	Quentin Perret <qperret@google.com>, 
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

[ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
  usage from allocation paths") removed this code in v7.0 and cannot be
  backported on its own. ]

The lockless allocation fastpath reads the free pointer of the first
freelist object before the tid cmpxchg confirms that the freelist is
unchanged. If the task is preempted right after loading that object,
the object can be allocated, its slab freed and the page removed from
the linear map, for example by an unprivileged memfd_secret() user. The
read then faults and the kernel oopses. Only debug_pagealloc kernels
use copy_from_kernel_nofault() for this read.

Always read the free pointer with __get_kernel_nofault() under
pagefault_disable() and return NULL on a fault. A fault means the
object has left the freelist and the tid has changed, so the cmpxchg
fails and the NULL is never used.

A test module triggers the oops within 4000 iterations on arm64 and
x86_64, and patched kernels survive 200000 iterations. In an arm64
alloc/free microbenchmark the fix costs up to 4.5%. Always calling
copy_from_kernel_nofault() costs about 7.5%.

Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
Reported-by: Willy Huang <willyhuang@google.com>
Suggested-by: Martin Liu <liumartin@google.com>
Cc: stable@vger.kernel.org
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Will Deacon <will@kernel.org>
Cc: Quentin Perret <qperret@google.com>
Cc: Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
---
Android hits the same race when pKVM donates a just-freed slab page to
a guest. Android's pKVM injects the stage-2 abort into the host and
this read recovers. In upstream stable kernels pKVM BUG()s instead.

I used AI tools for parts of the analysis, the reproducer and the first
draft of this patch, and reviewed and tested the result myself.

 mm/slub.c | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 6cf4be5f9a69..1d90f7e4c743 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -616,15 +616,29 @@ __no_kmsan_checks
 static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
 {
 	unsigned long freepointer_addr;
-	freeptr_t p;
-
-	if (!debug_pagealloc_enabled_static())
-		return get_freepointer(s, object);
+	freeptr_t fp;
 
 	object = kasan_reset_tag(object);
 	freepointer_addr = (unsigned long)object + s->offset;
-	copy_from_kernel_nofault(&p, (freeptr_t *)freepointer_addr, sizeof(p));
-	return freelist_ptr_decode(s, p, freepointer_addr);
+
+	/*
+	 * The lockless fastpath calls this before its tid cmpxchg confirms
+	 * that the object is still at the head of the per-cpu freelist. If
+	 * the task was preempted after loading the object, the object may
+	 * have been allocated since, its slab freed and the page removed from
+	 * the linear map, e.g. by debug_pagealloc or memfd_secret(). The read
+	 * below then faults. That can only happen once the object has left
+	 * the freelist, so the cmpxchg will fail and the value returned here
+	 * is not used.
+	 */
+	pagefault_disable();
+	__get_kernel_nofault(&fp.v, (unsigned long *)freepointer_addr,
+			     unsigned long, fault);
+	pagefault_enable();
+	return freelist_ptr_decode(s, fp, freepointer_addr);
+fault:
+	pagefault_enable();
+	return NULL;
 }
 
 static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)

base-commit: a3c82e3f4eda6662daba4bc5b67b4078cc76aa60
-- 
2.98.0.rc2.307.g244b56dba8-goog

