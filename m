Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928771;
	b=2JRRZOCLOzTr2DSh0Ikdfnj2uglV3musQs7mqe5lkiKluzTRfGeDJzX1HK0VfvKgeEEk
	 OYVk1EtnwlXb/42yOtoqlMF++T+OOpVB56HXQQiJQ004dxrp+7LiLE8NzG79jg90eacBS
	 9fZ5B+QtC3OrOZRKz3zHsJHuEAj3Ldj9FSm+6RZtyfWyT0pmRjC8QgfKsL3YWuby5SciJ
	 VMwjO+NaCJ/n6gfyozITZjDSD/iKy7cmeKJjsA2NR51XTkjGs7D4hwszvLvB4PcdDUsO9
	 nKY5frmxjpq9/6mzPPpxNg27ptDHjtZXbL7OYuICHJCuXMjW/Rj89xkLRdje4uWFOjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
	b=KV2zJrHBp8Gcet/j1iN3qzLERnvziwBsBEM0GMi1f6M3fiic5kF9g7AF/R1AMXNgJrLn
	 AiOMVSg+kqw4CUDcg3bYAXVWGCOKXQT42gZ9oMj+aRFVymgMm+vyn0uOUrzHYl/TdyCFG
	 9vEJxRJboowSoGkMH6Yr32ApuryXFceuWHpfv+E5JyQ1pe75GKBht1hPPqxff63GsPjJe
	 NA1ECTday1NH5W/BVpGpPZVE7GZyJmS55pG4Sw9Q/h/XO5K8WlZQqnBJGILdZV7iRElxx
	 kgJuaB/Gz/y3SyHFQA/JxgtN7rFPLMc3NZQlRUnFglcWOPalvVLmFbRAIyiEgfKge3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoeirJtm;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4473606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4473606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kaleshsingh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NoeirJtm
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aac41160eso1313527eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797928770; x=1798533570; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
        b=NoeirJtmqxi450p4qutzZiuGa4CQ/pQN53z+HYlh/sow3ySGPtTxSGvRLpvH5cRqDK
         izvdjPac05yzCscxGoQx/omK91Sj4U2yYfakQLTpGY4nO6jkOiRlwJdTzhKxEiKgwLDN
         Y4UqF6k1MPVZNKtAddHzCIUb5ODSwHRhG5YU0bRjd6znq/Ln9ZZCDPN8UmWQ9RULKLFg
         cTJl8fxh+pDvHUrxNhrc8e1vbQwyQEj+ITrL5Keyi/VA7Fwod8+hZ33Tud4cVIrWSZ6F
         xj4QIt4KtJKfgSiD8fosyKmiByVugnK4If48c9Ir/9LmHGZpBm0GfB63iV9d+JIe6DZV
         0O9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928770; x=1798533570;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oXtbLugPChWgWLzyvzfxcdxOgkkUKeoS67yNvo0bJk=;
        b=e7BYyz+263SCHuvceldfiTlvJHS+p111AAf22Br8Rmu7R+ZdkvFF2kDq23W9Yd7EDO
         PaNdK5Bp154s0gLIwizYM5u6WpmONdDjDuOXOUIIrsPC/fNVTXIpkjt7pnVroRJS6uKf
         dQHORT+uU2sE/491oDx85cOonrqFUJxhwmOs0GHlPs03/FtADQGEuaR++oujKWoo9OgJ
         Dd7dp+7LD8mRukRlUkeBHkFaxy67RCY+BzEZqv0yvzIDR4kGgXLL9oQwHV8SB3Cxtkq3
         3PcC/AXPGS7uq6DXGM7CNWQ/8uqFpS62z1jRVYFcnFb46TmFCgbsn+KUZEJaUsskKfbD
         L9+w==
X-Gm-Message-State: AB4q+uERnSxNPEw/Gh6gVccRqJdz54qnanpSWgcYeqEmZb6J+1VynekG
	EObqqGhGay5KUyUvQQqY06i27sMt0VN3sj3v+brsldzOZcjh4SgYTZv4+zY8CueRaZBbXjvk1+5
	V52vG+RB1C0jl9v8/1yFaTZhn00bgabjAAkwBFXIRtmEswcZHZMUvM2P07gfm/cQwKEuNSeO1j4
	0W4htTHZdq+rvH4Ff+P6zIbtRZL/QhLyKMvyMRlVPLfS4E/Endd3sWHM/5v/ONgIU=
X-Received: from dycrm8.prod.google.com ([2002:a05:693c:2a08:b0:383:9b3f:7909])
 (user=kaleshsingh job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:72c8:b0:386:688:7f25 with SMTP id 5a478bee46e88-38b182df476mr1776694eec.18.1797928769427;
 Tue, 22 Dec 2026 00:39:29 -0800 (PST)
Date: Tue, 22 Dec 2026 08:39:28 +0000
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
Message-ID: <20261222083928.1848659-1-kaleshsingh@google.com>
Subject: [PATCH 6.1.y] mm/slub: tolerate faults when reading a stale free pointer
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
In 6.1, memfd_secret() needs secretmem.enable=1.

Always read the free pointer with __get_kernel_nofault() under
pagefault_disable() and return NULL on a fault. A fault means the
object has left the freelist and the tid has changed, so the cmpxchg
fails and the NULL is never used.

A test module triggers the oops within 4000 iterations on arm64 and
x86_64, and patched kernels survive 200000 iterations. In an arm64
alloc/free microbenchmark the fix costs up to 4.5%. Always calling
copy_from_kernel_nofault() costs about 7.5%.

[ 6.1 has no freeptr_t, so this version reads the free pointer as an
  unsigned long and decodes it with freelist_ptr(). ]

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
index bafb09a3c00a..99c88734932e 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -400,15 +400,29 @@ __no_kmsan_checks
 static inline void *get_freepointer_safe(struct kmem_cache *s, void *object)
 {
 	unsigned long freepointer_addr;
-	void *p;
-
-	if (!debug_pagealloc_enabled_static())
-		return get_freepointer(s, object);
+	unsigned long fp;
 
 	object = kasan_reset_tag(object);
 	freepointer_addr = (unsigned long)object + s->offset;
-	copy_from_kernel_nofault(&p, (void **)freepointer_addr, sizeof(p));
-	return freelist_ptr(s, p, freepointer_addr);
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
+	__get_kernel_nofault(&fp, (unsigned long *)freepointer_addr,
+			     unsigned long, fault);
+	pagefault_enable();
+	return freelist_ptr(s, (void *)fp, freepointer_addr);
+fault:
+	pagefault_enable();
+	return NULL;
 }
 
 static inline void set_freepointer(struct kmem_cache *s, void *object, void *fp)

base-commit: 69b5e7ce35d05db6f1ce2d86e6aa3251eef12e96
-- 
2.98.0.rc2.307.g244b56dba8-goog

