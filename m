Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981132;
	b=izWafxgYgBI8gQJIcmT124sLRA3VIU9ezugtoBI8KjglKQO0x4qzNKbeSXuVHwyT5dfu
	 P9gpxwo/zIBG0v82sDubt1YUMtO/bRcWnqt5fEmdfQFD2CHELF1bHgfggzvwRpP9ayCQo
	 EJdQx7R+jqg0TgiLx+oYGD5RJUchSZDkcV4GBiqLngF+3Uv2g4pKe75HCH5uk+UeGzkcw
	 1wH8GrLcE78LTJWWyid7Pg9bn7zyiXgGd1MwyY0OS1XNazjKi2yzDtxp2LKXC0+/BnsPb
	 fNQd9sVV/dod17SdLJLDWuPnLh43j+utwODPsi5vBzRSqaM+C1d8QVqLOdKO0pBxajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
	b=tybTQUgY4jnUrRNg+PGy8mM76t/1xCnCeBn+XbSMdEI5qm0pfYn61DNnWT+aEfyG0OwG
	 GnbaLmjxrUm2IAIFck51m/JFG1fYcTvNzK2tlVuH4qncIFTzLvhB4eUekKx/V3+NIUuW3
	 CKK0mCx2hApqiMjN3JZJ6xRWUy88MYEQpfi1ZdLlePcFpQ6dsIUZQ9NxERfjczrwgc3i0
	 v1e/XgYzfncb9G6PtfDYztJYRYYfD7gBmBSkQD5El9JVMcLY/iae9aUXK5+JPEybMPt3A
	 O9wTyllvgo40A7B367OeI721jO/gcfvB4NmaX3jCMOX1PbUhOsm0SdWGlsKSdWwaSNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnbdK7oH;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46563606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 23:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46563606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fnbdK7oH
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58688320465so1562786b6e.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797981130; x=1798585930; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=fnbdK7oHDG7KuEcIcwh8+PpmdohPwMsCWrwOKlgdsZd4ZegSTfg0k/ryTzybRlsOeo
         Aj1mK/vlV6TKf+HE/E///C0UPRwOY+8amYly2HTEoSNpyPyjkwKIAE8HfbP428xPRyUy
         3OjLCjrMSKmYKhmdpoScdtF6OI+qeRyyhoREXdLJ2oh79Q2z9nb3ndfDYznlguJjkUoV
         EHRbUC+VSodRbOum/GiKtDBY5X50q2GvKpgmtJ+WpJdqHh8vWToq5BtCXKODkKqWieaz
         BQkJUbJ6lTYOOX7ZTYsFV/OwT7s+8vNPpqowQMDHCfHvvyXQdIJuwpj7308rpXrJFVnk
         MArg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981130; x=1798585930;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mt/WScwXx4PnEaJR5pKehtjsqHOSkiKlTYu2xR84UAc=;
        b=rEKPbk+PLgaYG+IiyrflnIpenijxgWN1vxzPUiojmD1Kjj6RlB0hhzguV2JoRGfqPP
         l5GAGel3Ou11AnE0K5tUBp7Dvj8gfHU63ThQcwAHl10mFQ35Y8bRwa+Hkg8H/+gVdeCo
         buA8ev9FtF/LRF+MMCbXzhIlNdSqgmno8HNicmRnnlGrKHNVNTnWjyRJvkEov4QnANiq
         Ni/9PJw9RmhZTZ6LgmS7xvyITthvxPUUcRsh1+K+wP0VqLtZfsZMsaysSehjrG0NRgLo
         EusdTavUOAp+O9Dte/R+Wy8Asbfj51s87shbbgCMJX9XxcTeGMk57ysqnrIY5jYLqiEb
         M9Gg==
X-Forwarded-Encrypted: i=1; AL+hErHqPLSojw7JO3XLFUljTvIgLKeTxFyTZBFiN9Lva4SyCOPToxJst7zOBkyN5EAWVINPPNxLksg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1FCnGrNmEZOpqzJSVc3ieX7/VkstFNW7THdzSpnJriavYSmlc
	dpiYch8owfn/dvfGdFtadi8TNapkzAR6sO1sPx0BuX77DxL3gZ0EEMqCPmQdLcOkx28LbVAfyM0
	5Nio2RA==
X-Received: from oacpl10.prod.google.com ([2002:a05:6871:d28a:b0:506:90b3:5c07])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c234:b0:586:73a8:c8df
 with SMTP id 5614622812f47-5899ebcbc9cmr3384243b6e.57.1797981130042; Tue, 22
 Dec 2026 15:12:10 -0800 (PST)
Date: Tue, 22 Dec 2026 23:12:06 +0000
In-Reply-To: <20261222001419.2966196-1-weihsu@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222001419.2966196-1-weihsu@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222231206.482365-1-weihsu@google.com>
Subject: [PATCH v2] ARM: Enable 64-bit freelist cmpxchg for lockless SLUB
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>, Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Hao Li <hao.li@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Commit af92793e52c3 ("slab: Introduce kmalloc_nolock() and
kfree_nolock().") introduced lockless slab allocation backed by 64-bit
freelist cmpxchg. BPF subsequently adopted kmalloc_nolock() for
bpf_timer and bpf_wq allocations in commit 5fb750e8a9ae ("bpf: Replace
bpf_map_kmalloc_node() with kmalloc_nolock() to allocate bpf_async_cb
structures."), for task and cgroup local storage in commit f484f4a3e058
("bpf: Replace bpf memory allocator with kmalloc_nolock() in local
storage"), and for socket and inode local storage in commit 5063e7758899
("bpf: Use kmalloc_nolock() universally in local storage").

On 32-bit ARM, mm/slab.h leaves system_has_freelist_aba undefined unless
both system_has_cmpxchg64 and CONFIG_HAVE_ALIGNED_STRUCT_PAGE are
enabled, so SLUB clears __CMPXCHG_DOUBLE and __kmalloc_nolock_noprof()
unconditionally returns NULL on non-debug caches. That breaks
kmalloc_nolock() callers (including BPF local storage, bpf_timer,
bpf_wq, and BPF program streams) on 32-bit ARM.

ARMv6K and ARMv7-A (!CONFIG_GENERIC_ATOMIC64, i.e., CPU_32v6K && !CPU_V6
&& !CPU_V7M && AEABI) already provide lock-free hardware 64-bit
ldrexd/strexd compare-exchange via arch_cmpxchg64_relaxed() in
arch/arm/include/asm/cmpxchg.h and already select
ARCH_HAVE_NMI_SAFE_CMPXCHG.

Define system_has_cmpxchg64() and select HAVE_ALIGNED_STRUCT_PAGE under
!CONFIG_GENERIC_ATOMIC64 (matching arch/arm/include/asm/atomic.h) so
SLUB enables __CMPXCHG_DOUBLE and native NMI-safe kmalloc_nolock().

struct page size impact (measured on ARMv7 multi_v7_defconfig):
- CONFIG_MEMCG=n, CONFIG_SLAB_OBJ_EXT=n: sizeof(struct page) stays
  32 bytes (already 8-byte aligned; 0 bytes overhead).
- CONFIG_MEMCG=y or CONFIG_SLAB_OBJ_EXT=y: sizeof(struct page) grows
  from 36 to 40 bytes (+4 bytes per 4 KiB page, or +1 MiB per GiB RAM).

Tested on ARMv7 (QEMU virt cortex-a15, 4 CPUs) with
CONFIG_SLUB_KUNIT_TEST=y: slub_test passes (9 passed, 0 failed, 3
skipped; test_kmalloc_nolock_and_friends_kprobe: 16029/16029
kmalloc_nolock() allocations succeeded, 0 failures, 0 slab errors).
Verified Kconfig and compile-tested mm/slub.o across ARMv7 (ARM,
Thumb-2, UP, with/without CONFIG_MEMCG), ARMv6K (bcm2835_defconfig),
ARMv5 (multi_v5_defconfig), ARMv7-M (stm32_defconfig), and OABI
(assabet_defconfig).

Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Changes in v2:
- Use !GENERIC_ATOMIC64 in arch/arm/Kconfig and #ifndef CONFIG_GENERIC_ATOMIC64
  in arch/arm/include/asm/cmpxchg.h instead of duplicating the CPU_32v6K &&
  !CPU_V6 && AEABI condition (per bpf-ci AI review), matching asm/atomic.h.
- Point Fixes: tag to commit af92793e52c3 ("slab: Introduce kmalloc_nolock()
  and kfree_nolock().") so stable kernels back to 6.18.y pick up the fix,
  and clarify the progression of BPF kmalloc_nolock() commits in the
  commit message (per Sashiko AI review).
- Link to v1: https://lore.kernel.org/all/20261222001419.2966196-1-weihsu@google.com/

 arch/arm/Kconfig               | 1 +
 arch/arm/include/asm/cmpxchg.h | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 0cc289a71..aaa00cb42 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -82,6 +82,7 @@ config ARM
 	select GENERIC_SMP_IDLE_THREAD
 	select HARDIRQS_SW_RESEND
 	select HAS_IOPORT
+	select HAVE_ALIGNED_STRUCT_PAGE if !GENERIC_ATOMIC64
 	select HAVE_ARCH_AUDITSYSCALL if AEABI && !OABI_COMPAT
 	select HAVE_ARCH_BITREVERSE if (CPU_32v7M || CPU_32v7) && !CPU_32v6 && BITREVERSE
 	select HAVE_ARCH_JUMP_LABEL if !XIP_KERNEL && !CPU_ENDIAN_BE32 && MMU && (!PREEMPT_RT || !SMP)
diff --git a/arch/arm/include/asm/cmpxchg.h b/arch/arm/include/asm/cmpxchg.h
index 9beb64d30..d4b39d826 100644
--- a/arch/arm/include/asm/cmpxchg.h
+++ b/arch/arm/include/asm/cmpxchg.h
@@ -280,6 +280,10 @@ static inline unsigned long long __cmpxchg64(unsigned long long *ptr,
 
 #define arch_cmpxchg64_local(ptr, o, n) arch_cmpxchg64_relaxed((ptr), (o), (n))
 
+#ifndef CONFIG_GENERIC_ATOMIC64
+#define system_has_cmpxchg64()		1
+#endif
+
 #endif	/* __LINUX_ARM_ARCH__ >= 6 */
 
 #endif /* __ASM_ARM_CMPXCHG_H */
-- 
2.98.0.rc2.307.g244b56dba8-goog

