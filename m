Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928767;
	b=cvyFLpn8KY5VszGF3ZZmQGVcPpRdbVExId3VU8lL4qnAXBXADSm9Q7Si2EeQe9Z36JxJ
	 Xg1KsY2iQGq/Hxs6XbVUw9oqjm1wX72j4j6PaRiWigZqLNlu5VP4Wz4fN6J37hOCyRsAH
	 sGNseTaSJH9wKvX7B8bYBSiNjORiCxMt3j2k/upWO5cqFj8GbeMcECrs3lzzYwVb58Hk6
	 Menj2WRGFTI/AJ68qSEq+SFzihfs98vOKZVWgtNnjqsu8lAzK105TjeOpqMjYGn4+1uKt
	 iqUsWcr8aT22TQ+erckgefqpC11vqnjUz2L/pQc0IhBSThSPnn1+Czajd8pPI+HhShg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
	b=IE5o+aVHOAcJeVuPF3WECnc5K41JSJWzpu8rGgZor0lEY7Zn3eX1oFcjse0Ub4A016nz
	 s2A2PetS8Dr6as7pBkqTrZbKVVl9ByIjRufsfg9KqJYPrkE5DynIS0OkZ+imAhg+a0WAr
	 XFSbDbVe+mfXs5Sxq1J6kp8RuFhEpSYCMLjm4gCQ6gfdVRzWK/Njw+63Yjk12NKJgHQRM
	 YFL27ET52FOSh+hZX4X6yxyBZVsU1DKXUTCfvaCfQQF8rGuYoGowKOzNEI/2lbfS8Ttds
	 tfnHpyAk7GS3zJOCX2mskOm2Rjx0/1IPmvps3rU+vW6qjtbt1bqY+CjIE2Rh66IHVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjCL6iw1;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64518606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64518606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjCL6iw1
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38aa8523538so548099eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928766; x=1798533566; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
        b=mjCL6iw1AhJyE47G6+k2NeF/N56OFc0pqwxQbZJT2+TbuRDfRGvtzt9Ch4T9mAakfe
         DQ7oeN8GomW45U4RKxr2a6k6pe60uGv5fUxE56hZUD0bpmIcESkFLy8TAH5Z+QA9hIvr
         AWn+ej9YgIQJB61iGeTiqtkeoETK/fYkFD13Nv+MZNlPkbVC5thWjMHMLBxIB2iURueb
         mXUp/lOu31CDKqIj8nEGtPMFHimSaM/BjWaxw5lDlQzkqboYVCz9TVmeRG57v9ko8ZOB
         4DYYqMbP5fLZGjDxFNUTxd31WjR1oG/+PHZcg83HyIzV8Y770kGkwkzoFA5p9DP/AxVy
         gvVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928766; x=1798533566;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPfbw0as+lqSVbM1B2BFruYLxlabRySHuiYQUgaFhmk=;
        b=eXuYueKvt1qxdKl83cFI374LqBUdlw+DLX5CFYMcTnmslDPVjBLBV/sUaCDieYHRIq
         +0p80vPI1Q36b4122lKs2B5Mx1ct0DpDX+jO68kWe/ntzlw+LmEfwzhO1RnFFMrXX/Bb
         v/JuabJv/oCdKxDRKRM8es2GUsJxUBgDpmcxX8vH8U/iFR2tXRpHUR0TpwT9wo1Y4M55
         FrA7he/6K/j1fs+380TNopuphh3Pn6YYTW/S6zexXRboBa4xdvdG9SNkWCoz13AHYs8y
         BTroCpVNxaCKZmInKbHdaEwN2/i7pa25WzKFqHFXDKTr4w8X6+HM5eg1oCdkL+M3Y9bj
         8PEA==
X-Gm-Message-State: AB4q+uEVNvUY4Eg6CX5K0z/1e/F/3nqfbTMGoqx9CdENBs2iyqsgioTw
	BTV31dS5/MSKw9/tLkZb+rYw2a+Xb/YLu2KAe9FF7IDrBfgp3TAeuzkfVszz4xgSaLjaYz4uHBe
	viY5KtM6FV2Lc86aADylQ/ijT+Wm8WNhr0W1pyWrzMg/f1cwxl1s2WnKtMNDh54H9hf4Ol+dWEs
	o6TwmbiuJoswsvkTCAIKL1Quu7Mvc4MI5ItiLLzI0m7vTe0rcYwEI4CmCTgqx0Tjo=
X-Received: from dlgu28-n1.prod.google.com ([2002:a05:701a:cc1c:10b0:1be:f39:d508])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr1168404c88.25.1797928765986;
 Tue, 22 Dec 2026 00:39:25 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:24 +0000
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
Message-ID: <20261222083924.1848018-1-kaleshsingh@google.com>
Subject: [PATCH 6.12.y] mm/slub: tolerate faults when reading a stale free pointer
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
index aeb9fdd76ef9..d7a564707796 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -531,15 +531,29 @@ __no_kmsan_checks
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

base-commit: d55bde4653692400e0cbb40c5400b295da34bf82
-- 
2.98.0.rc2.307.g244b56dba8-goog

