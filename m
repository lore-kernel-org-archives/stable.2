Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649645;
	b=ol7w5zSrT1e771gdTzL8bwWgjZlQzhgtmq4K/nvXCth/s4dcsU1sEndfoKQd8bmYTUjo
	 BLbD+Dr/B8zCSeeXU0tkaQdjm4CPlYlV6H6Me9IFjC65lB2QAzfo4CYBmCz6M3fvU2o6W
	 R2WgCQa/jItM45yn60xS0knjZXwBzzIWF97GdNprZAbJy+fMGEsYTucSarI0FR6L+BZce
	 QbZ6Z8AV3ETsrH8CurpKsH4jWLmDKC2GSp4wQd7WrD9nUDMySedS4oTl/rUbVOVwn5b2i
	 hrg33vXXNjYtPYfM0KmJ3iDwb0xrDecvK2E/f+LHgi6kWmFrEInIVDtUZZMHSfFeCAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649645;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jFGg1lJ5ZwZjW/3dC3ZH83HB3CT49DGWadtpdLKRljY=;
	b=hePqLOyG2TB9cYoDb9fAij/yF9H3Lc+/7cSAqEAN3j86xf0sbmJdBzrRnW5e5Q5IQFRk
	 QAKMe0hpg4elTIwOrvgNKTv2GzX4VfoKX8zllyD0lZ3e68//qEX1bXH7JJTBO3fP2p6PR
	 m6lUEOIkQYP9YWdf3/Qd4dI8Qj8ZUZbBb0yyAPA0+1BVCEBFucGrst61JuXpizHiGtnvl
	 m5MFgKxN8eUQJjCuwPVKjGL+s32hySuyLPv2BgKqA8v++SRdTTeyXPJABYESqENbbSLO8
	 X6ayKIhc6K7e/QqoEu9fZEbc5sUZd0j+Cry8Vq6Pt6/kZV9enPLzzjCO4eIxhc67t+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dYcos29f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B964606A692
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dYcos29f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11F21F00A12;
	Mon,  7 Dec 2026 13:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649645;
	bh=jFGg1lJ5ZwZjW/3dC3ZH83HB3CT49DGWadtpdLKRljY=;
	h=Subject:To:Cc:From:Date;
	b=dYcos29fmBGtSflnheqre+K/YVkzyKYxNjCrQMIUiK5Ks3HW+3yZXP2CRNG/y1SRY
	 X0RKI8FquIB0KATDiKdkimt1+cnfGbHUblXHlEVNHWu0Qvla81KCbhieOCvVPOZYmu
	 JpXB2k9h2QR3rxzWsw34XDPxFv+77qESQZb8zws0=
Subject: FAILED: patch "[PATCH] mm/vma: drop mm asynchronously in vma_start_read()" failed to apply to 6.12-stable tree
To: ljs@kernel.org,akpm@linux-foundation.org,ast@kernel.org,bsegall@google.com,david@kernel.org,dietmar.eggemann@arm.com,jannh@google.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,liam@infradead.org,mason@kernel.org,mgorman@suse.de,mhocko@suse.com,mingo@redhat.com,peterz@infradead.org,pfalcato@suse.de,puranjay@kernel.org,rostedt@goodmis.org,rppt@kernel.org,shakeel.butt@linux.dev,stable@vger.kernel.org,surenb@google.com,vbabka@kernel.org,vincent.guittot@linaro.org,vschneid@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:20:43 +0900
Message-ID: <2026120743-relight-kept-1fec@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 44926897b6c21a5fc2ab034bf0b72d358309655c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120743-relight-kept-1fec@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 44926897b6c21a5fc2ab034bf0b72d358309655c Mon Sep 17 00:00:00 2001
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 24 Nov 2026 12:26:19 +0000
Subject: [PATCH] mm/vma: drop mm asynchronously in vma_start_read()

Commit bee9ef4a40a2 ("bpf: switch task_vma iterator from mmap_lock to
per-VMA locks") open-codes a lock_next_vma() implementation that does
roughly the same thing in bpf_iter_task_vma_find_next(), only without
fallback to an mmap_lock.

This is because bpf_iter_task_vma_find_next() can be called from
non-sleepable contexts.

However, lock_vma_under_rcu() gave no guarantee as to which contexts it is
safe to be called from, and indeed it turns out this assumption is unsafe.

Since commit 9bbffee67ffd ("mm: fix a UAF when vma->mm is freed after
vma->vm_refcnt got dropped"), this call chain is possible on x86:

lock_vma_under_rcu()
  -> vma_start_read()
    -> mmdrop()
      -> __mmdrop()
        -> mm_free_pgd()
          -> pgd_free()
            -> pgd_dtor()
              -> spin_lock(&pgd_lock)

Thus, a plain spin_lock() can occur when lock_vma_under_rcu() is
called. Since bpf_iter_task_vma_find_next() can be called in softirq
context, this can deadlock, for example:

pgd_alloc()
  -> spin_lock(&pgd_lock)
    <softirq>
    bpf_iter_task_vma_next()
      -> lock_vma_under_rcu()
        ...
	  -> spin_lock(&pgd_lock) [ DEADLOCK ]

Alexei Starovoitov also pointed out that a BPF program attached to
trace_contention_end() can similarly cause a deadlock:

  pgd_alloc()
    spin_lock(&pgd_lock)
      queued_spin_lock_slowpath()
        trace_contention_end()          <- pgd_lock is held
          tp_btf/contention_end prog
            bpf_iter_task_vma_next()
              lock_vma_under_rcu()
                vma_start_read()
                  mmdrop(other_mm)      <- last put takes pgd_lock again

Resolve the issue by having vma_start_read() use mmdrop_async() instead of
mmdrop() so the work is deferred to a work queue.

Make mmdrop_async() an internal mm function, defined in mm/internal.h, to
avoid abuse elsewhere (kernel/fork.c includes this header, so still retains
access).

Commit 0b16f8bed19c ("mm: change vma_start_read() to drop RCU lock on
failure") accounted for the fact that the RCU lock had to be dropped for
this operation, which is no longer applicable.

For the sake of a backported fix, retain this behaviour, however drop the
RCU lock last and remove the now irrelevant comment.

[akpm@linux-foundation.org: tweak comment, per Lorenzo]
  Link: https://lore.kernel.org/awXHR007d8MlhJUC@gremlin
[akpm@linux-foundation.org: comment fixup, per Suren]
  Link: https://lore.kernel.org/CAJuCfpEmFEX5iqLw_c94a97rVrC+xBWpKnO4rVpeDgkUfAPq7Q@mail.gmail.com
Link: https://patch.msgid.link/20261124-vma-read-lock-mmdrop-async-v1-1-257f99f551de@kernel.org
Link: https://lore.kernel.org/all/DN267JUKDRNS.2VMV07CQ58R4X@gmail.com/
Fixes: bee9ef4a40a2 ("bpf: switch task_vma iterator from mmap_lock to per-VMA locks")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Acked-by: Pedro Falcato <pfalcato@suse.de>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Benjamin Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Kees Cook <kees@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Jann Horn <jannh@google.com>
Cc: Puranjay Mohan <puranjay@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>
Cc: <stable@vger.kernel.org>

 kernel/fork.c  |   16 ----------------
 mm/internal.h  |    3 +++
 mm/mmap_lock.c |   25 ++++++++++++++++++++-----
 3 files changed, 23 insertions(+), 21 deletions(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index 77d6c8fc38c6..e9e52fa81c9d 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -744,22 +744,6 @@ void __mmdrop(struct mm_struct *mm)
 }
 EXPORT_SYMBOL_GPL(__mmdrop);
 
-static void mmdrop_async_fn(struct work_struct *work)
-{
-	struct mm_struct *mm;
-
-	mm = container_of(work, struct mm_struct, async_put_work);
-	__mmdrop(mm);
-}
-
-static void mmdrop_async(struct mm_struct *mm)
-{
-	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
-		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
-		schedule_work(&mm->async_put_work);
-	}
-}
-
 static inline void free_signal_struct(struct signal_struct *sig)
 {
 	taskstats_tgid_free(sig);
diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d7816b..7f360bb2b6ab 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -1692,4 +1692,7 @@ static inline bool can_spin_trylock(void)
 /* char-mem.c */
 bool file_is_dev_zero(const struct file *file);
 
+/* mmap_lock.c */
+void mmdrop_async(struct mm_struct *mm);
+
 #endif	/* __MM_INTERNAL_H */
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 834bbf86e004..9f2c66df0a89 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -300,17 +300,16 @@ static struct vm_area_struct *vma_start_read(struct mm_struct *mm,
 err_unstable:
 	/*
 	 * If vma got attached to another mm from under us, that mm is not
-	 * stable and can be freed in the narrow window after vma->vm_refcnt
+	 * stable and can be reused in the narrow window after vma->vm_refcnt
 	 * is dropped and before rcuwait_wake_up(mm) is called. Grab it before
 	 * releasing vma->vm_refcnt.
 	 */
-	other_mm = vma->vm_mm; /* use a copy as vma can be freed after we drop vm_refcnt */
+	other_mm = vma->vm_mm; /* use a copy as vma can be reused after we drop vm_refcnt */
 
-	/* __mmdrop() is a heavy operation, do it after dropping RCU lock. */
-	rcu_read_unlock();
 	mmgrab(other_mm);
 	vma_refcount_put(vma);
-	mmdrop(other_mm);
+	mmdrop_async(other_mm);
+	rcu_read_unlock();
 
 	return NULL;
 }
@@ -560,6 +559,22 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
 }
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 
+static void mmdrop_async_fn(struct work_struct *work)
+{
+	struct mm_struct *mm;
+
+	mm = container_of(work, struct mm_struct, async_put_work);
+	__mmdrop(mm);
+}
+
+void mmdrop_async(struct mm_struct *mm)
+{
+	if (unlikely(atomic_dec_and_test(&mm->mm_count))) {
+		INIT_WORK(&mm->async_put_work, mmdrop_async_fn);
+		schedule_work(&mm->async_put_work);
+	}
+}
+
 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>
 

