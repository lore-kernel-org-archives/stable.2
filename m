Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958054;
	b=47jRJyUNSz+rkndNBpthreWOTGPcSNUb+my3TCyUIYGPpTgwlZXYF4PpvviVa0EojNMT
	 sMJxPugSBR9vwhwvA+ZWXLONp+IOW6n9YTz6bBnlf2OK1lT/G4hYhZRxWrSrSqYFbOq7Z
	 jnhTuPKvwkIt4tERLZUr71nwF/RrafK6bl8TZYzIsdAIDJBhctvPfEIyGjP2gWVy1Hrre
	 NAaqKofW4px72Zv7gHQ0AzWYID6sqsoJ1kp6BlF/T7e+UEZzt7+1/ngdJX8JDb1wFDOJt
	 2vMgEWbBFQVQKD79pJ/QiJzweg1BOz6vxkga2A3RQmBOZ3RRd9v0DCrTQP7ti6/7eVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
	b=jd4n62BKZRqtTRanZrmnlKAMX7oUh0F1Hbk0IuI0VtsMs49dPPkd8jXvs0EWs1DccqiL
	 STShflYy9F1S0AaJ9G7K/JpiIgA1p4KQlEBz0tDHmremKsxn2wtaGg/PVbqxX2a/LpSBb
	 8gYXfQz8uM54Xa8o51vh1z7XWceMOIlsVzVz9spxi9q7PPet8yXABg3RBUtQvGJLsACeC
	 GokqeeccNSFyjFSlQf2x1W3CRKKV2+TOt4HYz945mS9lE6fXuTETi03VT42jseNqPZ+jY
	 X5nzm33TvLKhuQ5vrrszyd1AOrDFznKvDAmACVBvqhd4QKgtv6RAL2vo/y+4C2i1vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJOIrNAZ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7074C606A33A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7074C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PJOIrNAZ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so453256eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958052; x=1797562852; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=PJOIrNAZOT/qDHdgAo5HOWuGEKuBhWHMmdtWT/HWsHrbIAsp2RgvRe6nZikqcw67p2
         qnMGFHOdGhU4om+BmXdF85v4mZuVNEx9bKsyE14Lw2PcTfOaZe72IGmPY4jhMS2jNkSF
         0vcLYXNImOXOUEPHMh8Udwe5fNjNVvsLDcuOugDzibU19csujxwR7nqBxf7il35GWlN3
         IJitbum9KLq8BObVFSirJjKJErZxLbbsGC9qsyipFQksYPbtNYGrfiFue7EJ+xj7g7pM
         OslkZWmW1ljjMhNUIO/uHfza43gZrBuKFfJHy5Y5YwA2wCCkiGxDjxLzaqUWos0/2dN1
         M9jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958052; x=1797562852;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PKtgwJRUUQ88VJ9fLrM/1ZmF3GmGHBSNFRNxkGkwzk=;
        b=evpfNsRA+lLUkFxj2iIYd21qO4Wy8tFUuSZaDfG2rlj+vAbyY0Fa82XFZdzg3ASe2N
         WGuIquH5hVtS4IGp0Vjbbkfh4fZsBUHJs6PfaGfWMDGWDmh53iejgb2wrN44qfcL5Cj4
         ONLrSXIiTklhhO1tunBf8XG8StngYXEOSkok86pg2coe/Tc/vyaZfVn8G3iLjpF7PXpt
         +8kp6fGIXstMGnOKttxN58miq89KIMGw9rwoDPSpDN36j2onpBG9AodwxYVVnzuPvhIR
         PKduZ/fG2amwIVdfZd7gbsrwy0nHmFQyaDBnkBQfvPQ6O+Ij8ZrYitplgtVSATNfA79q
         YFfQ==
X-Forwarded-Encrypted: i=1; AL+hErHl19OlLMQwoOSLPSZdmv43s13xAwLMr4n6OCd/DeZxurTOmDk1C5mmMwVhAR4/BQdqSA1hwCY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHSPmOP/7HvybJ/46bHvBfQ42ZIJxa/OjNW/BHISbiGK4GqUNO
	9E5+4XZoxBiPRnlkzyaxVy1vJbJbb2efDGszfwcqVkzrVJAdx/UgI69R/pL4NWDWYYruE+AWJ3X
	o3KG8GA==
X-Received: from dybmh45.prod.google.com ([2002:a05:7301:f2d:b0:386:2134:b328])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:4312:b0:389:cb97:4b9b
 with SMTP id 5a478bee46e88-389e34ca821mr1226641eec.5.1796958052063; Thu, 10
 Dec 2026 19:00:52 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:41 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-4-surenb@google.com>
Subject: [PATCH v3 3/3] mm/show_mem: avoid unsafe locking when reporting
 allocation profiling
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With CONFIG_MEM_ALLOC_PROFILING=y, __show_mem() reports the top memory
allocation tags. __show_mem() can be reached from any context, including
hardirq, NMI and panic, and the locking used for the report is not safe
in all of them:

1. __show_mem() takes mem_alloc_profiling_spinlock with spin_trylock().
   On PREEMPT_RT spinlock_t is based on rtmutex and must not be acquired,
   even with a trylock, from hardirq or NMI context.

2. alloc_tag_top_users() takes alloc_tag_cttype->mod_lock with
   down_read_trylock() and drops it with up_read(). The trylock never
   blocks, but if a writer (module load/unload) queues up in the
   meantime, up_read() has to take the rwsem's wait_lock and wake the
   writer, which takes scheduler locks. From NMI this can deadlock if
   the NMI interrupted a holder of one of those locks, and during panic
   such a holder might have been stopped on another CPU. On PREEMPT_RT,
   __rwbase_read_unlock() additionally uses raw_spin_lock_irq() and
   raw_spin_unlock_irq(), enabling interrupts for a caller which had
   them disabled.

3. alloc_tag_top_users() drops alloc_tag_cttype->mod_lock before
   returning raw struct codetag pointers to __show_mem(). Once the lock
   is dropped, a concurrent module unload can free and NULL tag->counters
   (and reuse the vm_module_tags slot) before __show_mem() calls
   alloc_tag_read().

Replace alloc_tag_top_users() and the printing loop in __show_mem() with
alloc_tag_show_top_users(), keeping alloc_tag_cttype->mod_lock held
across both tag collection and printing. This prevents concurrent
module unloads until reporting completes.

Replace mem_alloc_profiling_spinlock with an atomic flag, which is safe
in every context.

Skip the report instead of trylocking the alloc_tag_cttype->mod_lock
when dropping the lock would not be safe: in NMI, during panic, and on
PREEMPT_RT in hardirq context or with interrupts disabled.

As a result the "Memory allocations" section is no longer printed by
__show_mem() calls made from those contexts. Reports printed on OOM are
not affected, including with panic_on_oom, since dump_header() runs
before panic().

Fixes: 8147bc15b409 ("mm/show_mem: add trylock while printing alloc info")
Fixes: 1438d349d16b ("lib: add memory allocations report in show_mem()")
Closes: https://sashiko.dev/#/bug/linux-852c758c-0935-4ef7-b76a-6a9c8cd55b2a
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
---
 include/linux/alloc_tag.h |  8 +---
 mm/alloc_tag.c            | 98 ++++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             | 35 +-------------
 3 files changed, 91 insertions(+), 50 deletions(-)

diff --git a/include/linux/alloc_tag.h b/include/linux/alloc_tag.h
index a13104ece95e..16a9c15b9196 100644
--- a/include/linux/alloc_tag.h
+++ b/include/linux/alloc_tag.h
@@ -77,12 +77,7 @@ static inline void set_codetag_empty(union codetag_ref *ref)
 
 #ifdef CONFIG_MEM_ALLOC_PROFILING
 
-struct codetag_bytes {
-	struct codetag *ct;
-	s64 bytes;
-};
-
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep);
+void alloc_tag_show_top_users(void);
 
 static inline struct alloc_tag *ct_to_alloc_tag(struct codetag *ct)
 {
@@ -289,6 +284,7 @@ static inline void alloc_tag_sub(union codetag_ref *ref, size_t bytes, const voi
 #else /* CONFIG_MEM_ALLOC_PROFILING */
 
 #define DEFINE_ALLOC_TAG(_alloc_tag)
+static inline void alloc_tag_show_top_users(void) {}
 static inline bool mem_alloc_profiling_enabled(void) { return false; }
 static inline bool mem_alloc_profiling_permanently_disabled(void) { return true; }
 static inline void alloc_tag_add(union codetag_ref *ref, struct alloc_tag *tag,
diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 7c12053445fe..5483b7439cf9 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -6,6 +6,8 @@
 #include <linux/kallsyms.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/panic.h>
+#include <linux/preempt.h>
 #include <linux/compat.h>
 #include <linux/page_ext.h>
 #include <linux/pgalloc_tag.h>
@@ -14,6 +16,7 @@
 #include <linux/seq_buf.h>
 #include <linux/seq_file.h>
 #include <linux/string_choices.h>
+#include <linux/string_helpers.h>
 #include <linux/vmalloc.h>
 #include <linux/kmemleak.h>
 #include <uapi/linux/alloc_tag.h>
@@ -610,27 +613,51 @@ void alloc_tag_trace_mem_free(const void *ptr, struct alloc_tag *tag,
 }
 EXPORT_SYMBOL(alloc_tag_trace_mem_free);
 
-size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sleep)
+/*
+ * Trylocking the module list never blocks, but unlocking it can: if a writer
+ * queued up after a successful trylock, up_read() has to take the rwsem's
+ * wait_lock to wake the writer.
+ */
+static bool alloc_tag_can_trylock_module_list(void)
+{
+	/*
+	 * Not safe from NMI (might have interrupted the lock holder).
+	 * Not safe during panic (the lock holder might have been stopped
+	 * on another CPU).
+	 */
+	if (in_nmi() || panic_in_progress())
+		return false;
+
+	/*
+	 * On PREEMPT_RT the unlock slow path uses raw_spin_lock_irq() and
+	 * raw_spin_unlock_irq() which would enable interrupts unconditionally.
+	 */
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && (in_hardirq() || irqs_disabled()))
+		return false;
+
+	return true;
+}
+
+struct codetag_bytes {
+	struct codetag *ct;
+	s64 bytes;
+	u64 calls;
+};
+
+static size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count)
 {
 	struct codetag_iterator iter;
 	struct codetag *ct;
 	struct codetag_bytes n;
 	unsigned int i, nr = 0;
 
-	if (IS_ERR_OR_NULL(alloc_tag_cttype))
-		return 0;
-
-	if (can_sleep)
-		codetag_lock_module_list(alloc_tag_cttype);
-	else if (!codetag_trylock_module_list(alloc_tag_cttype))
-		return 0;
-
 	iter = codetag_get_ct_iter(alloc_tag_cttype);
 	while ((ct = codetag_next_ct(&iter))) {
 		struct alloc_tag_counters counter = alloc_tag_read(ct_to_alloc_tag(ct));
 
 		n.ct	= ct;
 		n.bytes = counter.bytes;
+		n.calls = counter.calls;
 
 		for (i = 0; i < nr; i++)
 			if (n.bytes > tags[i].bytes)
@@ -646,11 +673,60 @@ size_t alloc_tag_top_users(struct codetag_bytes *tags, size_t count, bool can_sl
 		}
 	}
 
-	codetag_unlock_module_list(alloc_tag_cttype);
-
 	return nr;
 }
 
+void alloc_tag_show_top_users(void)
+{
+	/*
+	 * Prevents concurrent reports from interleaving. Use an atomic instead
+	 * of a lock to keep it valid in any context, including hardirq, NMI,
+	 * and on PREEMPT_RT.
+	 */
+	static atomic_t mem_alloc_profiling_busy;
+	struct codetag_bytes tags[10];
+	size_t i, nr;
+
+	if (IS_ERR_OR_NULL(alloc_tag_cttype))
+		return;
+
+	if (!alloc_tag_can_trylock_module_list())
+		return;
+
+	if (atomic_cmpxchg(&mem_alloc_profiling_busy, 0, 1))
+		return;
+
+	if (!codetag_trylock_module_list(alloc_tag_cttype))
+		goto out;
+
+	nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags));
+	if (nr) {
+		pr_notice("Memory allocations (profiling is currently turned %s):\n",
+			  mem_alloc_profiling_enabled() ? "on" : "off");
+		for (i = 0; i < nr; i++) {
+			struct codetag *ct = tags[i].ct;
+			char bytes[10];
+
+			string_get_size(tags[i].bytes, 1, STRING_UNITS_2,
+					bytes, sizeof(bytes));
+
+			/* Same as alloc_tag_to_text() but w/o intermediate buffer */
+			if (ct->modname)
+				pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->modname, ct->function);
+			else
+				pr_notice("%12s %8llu %s:%u func:%s\n",
+					  bytes, tags[i].calls, ct->filename,
+					  ct->lineno, ct->function);
+		}
+	}
+
+	codetag_unlock_module_list(alloc_tag_cttype);
+out:
+	atomic_set_release(&mem_alloc_profiling_busy, 0);
+}
+
 void pgalloc_tag_split(struct folio *folio, int old_order, int new_order)
 {
 	int i;
diff --git a/mm/show_mem.c b/mm/show_mem.c
index b938cbcd774a..ae85ff955b41 100644
--- a/mm/show_mem.c
+++ b/mm/show_mem.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2008 Johannes Weiner <hannes@saeurebad.de>
  */
 
+#include <linux/alloc_tag.h>
 #include <linux/blkdev.h>
 #include <linux/cma.h>
 #include <linux/cpuset.h>
@@ -432,37 +433,5 @@ void __show_mem(unsigned int filter, const nodemask_t *nodemask,
 #ifdef CONFIG_MEMORY_FAILURE
 	printk("%ld pages hwpoisoned\n", atomic_long_read(&num_poisoned_pages));
 #endif
-#ifdef CONFIG_MEM_ALLOC_PROFILING
-	static DEFINE_SPINLOCK(mem_alloc_profiling_spinlock);
-
-	if (spin_trylock(&mem_alloc_profiling_spinlock)) {
-		struct codetag_bytes tags[10];
-		size_t i, nr;
-
-		nr = alloc_tag_top_users(tags, ARRAY_SIZE(tags), false);
-		if (nr) {
-			pr_notice("Memory allocations (profiling is currently turned %s):\n",
-				mem_alloc_profiling_enabled() ? "on" : "off");
-			for (i = 0; i < nr; i++) {
-				struct codetag *ct = tags[i].ct;
-				struct alloc_tag *tag = ct_to_alloc_tag(ct);
-				struct alloc_tag_counters counter = alloc_tag_read(tag);
-				char bytes[10];
-
-				string_get_size(counter.bytes, 1, STRING_UNITS_2, bytes, sizeof(bytes));
-
-				/* Same as alloc_tag_to_text() but w/o intermediate buffer */
-				if (ct->modname)
-					pr_notice("%12s %8llu %s:%u [%s] func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->modname, ct->function);
-				else
-					pr_notice("%12s %8llu %s:%u func:%s\n",
-						  bytes, counter.calls, ct->filename,
-						  ct->lineno, ct->function);
-			}
-		}
-		spin_unlock(&mem_alloc_profiling_spinlock);
-	}
-#endif
+	alloc_tag_show_top_users();
 }
-- 
2.56.1.987.g2ec0ab4260-goog

