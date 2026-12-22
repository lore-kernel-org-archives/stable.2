Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928769;
	b=2q9pbitpw5if0sVkE6n/rGBbfJu4JxgDnzOH10qujSTXZCXaf0uE3odfpx3nuCdIVlsE
	 zi4MYBVCzJ5t9X3PD/tZFfY3yjRst6HJWGEQhSgnsJqMTdrauTwWf2Cqtd5YW5L17FzPP
	 OhyPnVKlBB4JsKbOOuti9DGr11Yzoq0tJJ1pous1oTUGp4MtZULKKlQlG9I3cBHlsUA0p
	 v4EK3SwNU2g+3U5xY7gtXyB6DqJ+dXYTudtBGCYRpHwyf8MunzQbfwa1EH8Sq+MfSAtzw
	 wvkJdtUPDz/2A7PE9/zxlC9PWtZlEX2eU0q18eQliEV6raAylgH7SJ6JBnhoPk2xFpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
	b=tSlW5Pq6TXqpYh8RfE5Zmsq75Kb9MIGGvaBRwjof4yYp7D1ngVnyXyhpoWd6SO4rdLCo
	 5vRDK5I+G6pfKlu/7YHFbISm/KnGQgv53hlGqiiV+2zp4zdSOhAL4xHzE93np+uloB6kr
	 Dkes8ShIKAfcX3cFi1X2eQOM1t586IypB2k1ZZB75TcyB63a2Me8RLOSGkenrpE4v77z9
	 /7UrcfgRDJuY8WcV444igrmEmQgomYg04nEtcFFncRsSwSSa51/o82fNWDkWB10HcDC5T
	 yi1oBZ0tN6FFloA/Ps7YVZHkRiG8IzGiP90dEJkSS5Tgnf38gUbhY8gUS9RwPYG+ESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kowAKZ8r;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94A9606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E94A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kowAKZ8r
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa8523538so548127eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928768; x=1798533568; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
        b=kowAKZ8r12n/FppBqVCfvdIY5S/sK8Nt14w7nPsD+5LG4ljmWIf6IEy2uhOvH1hg/Z
         iuCohR41XUSyGht3vK7BYviBxFpDSWeE4oH8FxhDQe+eIASKKtIYM/5MKJlJNP1FHWDY
         1MccMXgPPqbhJffeeUlRK2hoN1PgErK91lZBezFJ+7ocfruU3QHHFVkw4RvU1ENbGzEG
         lD60z9kHhhWMgT7VPhItTQ0NgxsjG5a3TCg2lEOBnmfui14riBZrkR9nwdxpbXAzgxQB
         nUukNio+T0vZfKEH0QYaGjVP/fDoetV6TUvfExXsBvqmqYH+QuN+xe6LD15u1/1pZHSB
         ZpJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928768; x=1798533568;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mpRL1xz+9RW0YIpo/+IEIGyuvO35oT7xhqtEJutJt4Y=;
        b=MpiN0HyxcFguNmz4+GhZcOUfaHIPJrio2jBANl5fbWr98z9GNQc/Gg4U6N4ZkS2Dcv
         2OOMV9OPD4lMEpwRTsRb8yJ43H4VeRD8yGGTHZBvw3TFUku31HZvr0xUxl3bBGe66yjm
         MLARHC3ZIBHRHHHZ1ZBrcCW/k0HhhX7wgdKO2FwP0RKYgj1ycKhFZ4Olhu1/ISB7+DZp
         O4l+CrXkY9UWVC/K+cxKV4fQvEmp/Xvu9t7NrqtLqvOaq6Tf7oE1/xOu0Esz6bzDJ34f
         /am8Qhg9FMIerysqYsNIRtgE6uyt2KBU/FJQGySRrQk1Hreuv3TdxzW7L+c0KRoXc3T9
         hEQg==
X-Gm-Message-State: AB4q+uHz9TRh5KoQE91jnrqb4chAPFYXlN1g69QBTbHbgH5u7++Lymiu
	u7dVZD8FKeLwjBSFBc11bwemjL+Dpd2XHnY2gmK1iA3/FYTiVUn8nUkf022HHJyJPANHBCrVSJc
	C+mvAhbRVf+kycytG4pm2VQXzMMpGlRYiyhIHnQi+UXTHWdzmwn+AAPN2F43+A5QtOK++hUXK4v
	xNjDNgVVbVtvrj7nxHfHFqOjpa2GddczptudI6bDv34UH9GLClCqbu9lKHTEVWdIA=
X-Received: from dycpr2.prod.google.com ([2002:a05:7301:fd82:b0:389:e4b7:496e])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:cd94:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38b27905a8emr1880928eec.29.1797928767755;
 Tue, 22 Dec 2026 00:39:27 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:26 +0000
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
Message-ID: <20261222083926.1848361-1-kaleshsingh@google.com>
Subject: [PATCH 6.6.y] mm/slub: tolerate faults when reading a stale free pointer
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
index 4ada836b8e97..3c73aa322b54 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -435,15 +435,29 @@ __no_kmsan_checks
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

base-commit: 0ad7a9343d6d5b101c34035514f78da107e48a81
-- 
2.98.0.rc2.307.g244b56dba8-goog

