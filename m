Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797898464;
	b=tuymQtsWCv+DePXWJYKP54MpXdDUQhDtEM/A/ZmlwT28DJO9WPGC9TaXGbVGOJJLfs/d
	 cIIviay/KMCFeDS3MN0Huqitz9XrPrUOO7VuOh4W2m6o2TeBEaspUfbZDkYrQvQ0xCKBS
	 eBkb39PQxItYj1YezvoQOT+oCKPvjEVqYc0olCunANtWIv1Wbi15wJ2WqRS/8I3CiyrF6
	 7uzZiy8+Mx4xYxKzLa1hMLh5QVdrI7lax0PNj2y196MDjO4Ekjx0HdZz7GdtWPPlorMFF
	 5qQwE+ahh9cndrnFB/eEueA8Q2gUjgRaieBXKvYIhxqTnw5+zPtV9Tj8XFJW9Z2XUaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797898464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
	b=HF5X6AZzIaeoIpePJEQdvs9GKsmsAlupx+m6H+G+VSZrtPknyEaCxbLfjDMSdNs6c4Yf
	 ntfm5E0EJtEaRwrLaPKONcuHuYnkw1HJkqri9mkwwgn/Gzni9aEty3ejrCx+8MWsLPN82
	 NmbJgaOXLWssUKiROfTzkfWTt/ixWh5bLLHgwBmvikaylLU5DaNuarIqJPo71+8/X9vX0
	 AZCWzVsDu1vxcMJVfyQ78kS8uDLebXOCipg+0nZj/Xrl5tnjnwq1tC9kmJgjxSnnUrIzA
	 xlErxexegYeGubYhM5LuB6X6VUA8+HQirwr39wpGhSxK9Pc4rD88Hr1kDRllu2yekOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mMz9neRM;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533CF606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533CF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mMz9neRM
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so324288eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797898462; x=1798503262; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=mMz9neRMQO3LvzKe3NIAj4k1fHubucK8u9i8sCMKR6i4XziTCBO+xvHKY/UExI0RP9
         2GfQrnxDfdmJW7N+0BrAeD2SYlVYYS70W9Y+qvnjCY1Kp9+EbURu35TiJ/sKgAKj5qT3
         e3gF7o77BynZi6ZZmWfCV/7J0uPcn7iblfMnizsl0Rhvv/XLUIbnkT8kb6K0OYQrQZAl
         ZZpYk2/X+cjmq40Xyke1MVJOPzUdBY91A/CfRDA5aG5BgivC+aViBmJa3WnviDCCWxe+
         fTbYTBuK1NBy6X20KdKznWNEYgqLwpSA8rzWqzHn+RK4zoerzD/vsmw4EJzIm5Pg/4lX
         qoGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898462; x=1798503262;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eh5duoE3jXveRhwNn/3WG2yAkrKsiU4a0dsV36c3qKU=;
        b=0Y32OREp/RTHIU0qmJAy7sf3LLyu5YtiMkC0+ZEIJCSaAR+EUSoCwd8rTjGCUDymaV
         a7t5HLr24yTv6s5Zl6VfVev6kADNJnKDAoRUXJlSKc18oHdM8+dKd2TxgFON/N43jORn
         xbKds/prwNXH95Vr4Z/C95pUfJldIieYe/w6ecarTiyOV+4eCXGAAzlZK4NP3mOuzhW7
         8Z7i9qb/kTh+WpBbyd+fIvgTN0Y6o74ba8MKHsY6MO5p2sPBsMvRw62oslHfbiqxPP5u
         aSPiWQAYvRthHINVWBJ/ZcjX3IwlobJrlOmJ9S8vq+UBDanNJNsnJbTd4OT7+bEFBJ4g
         ssvA==
X-Forwarded-Encrypted: i=1; AL+hErFLTff65yNuQbCjY/gCiqb8j78w0y+UFdtN7rS+RnElGp9Wfn8PzIg/oVCoNsgSV63dDCwkR5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFk/0rifyxCHJGG1yI1PQmaVUyHFJveIIiyeAklOIm4+XFcSQA
	Qu1CHCsHYnrQx96+tJyvSn1tfCI3RDMuIkycDla1U6YebCPJyDIivI76kpB/uLnJK2oPiOLJYIm
	phuft/Q==
X-Received: from dybry4.prod.google.com ([2002:a05:7301:4d04:b0:386:9a0b:1f64])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:72cd:b0:378:1191:43ca
 with SMTP id 5a478bee46e88-38b182dd204mr313412eec.18.1797898461456; Mon, 21
 Dec 2026 16:14:21 -0800 (PST)
Date: Tue, 22 Dec 2026 00:14:19 +0000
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
Message-ID: <20261222001419.2966196-1-weihsu@google.com>
Subject: [PATCH] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local
storage") switched all BPF local storage allocations (socket, inode,
task, and cgroup storage) to kmalloc_nolock(), joining bpf_timer and
bpf_wq allocations in kernel/bpf/helpers.c.

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF_MAP_TYPE_SK_STORAGE, bpf_timer,
and bpf_wq) on 32-bit ARM.

ARMv6K and ARMv7-A (CONFIG_CPU_32v6K && !CONFIG_CPU_V6 && CONFIG_AEABI)
already provide lock-free hardware 64-bit ldrexd/strexd compare-exchange
via arch_cmpxchg64_relaxed() in arch/arm/include/asm/cmpxchg.h and
already select ARCH_HAVE_NMI_SAFE_CMPXCHG. Guarding with
CPU_32v6K && !CPU_V6 && AEABI matches the exact inverse of
CONFIG_GENERIC_ATOMIC64 in arch/arm/Kconfig.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
CPU_32v6K && !CPU_V6 && AEABI so SLUB enables __CMPXCHG_DOUBLE and
native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Compile-tested mm/slub.o across ARMv7 (ARM, Thumb-2, UP, with/without
CONFIG_MEMCG), ARMv5 (multi_v5_defconfig), and OABI (assabet_defconfig).

Fixes: 5063e7758899 ("bpf: Use kmalloc_nolock() universally in local storage")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..fb65649eb 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if CPU_32v6K && !CPU_V6 && AEABI
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..35e86ea2d 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#if defined(CONFIG_CPU_32v6K) && !defined(CONFIG_CPU_V6) && defined(CONFIG_AEABI)
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog

