Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355146;
	b=B4vRUheRvALkMZ50SWNV8TmTjVTES5jUJwferRYWSjV9A5/tb0LoJTb5M4zsi1Vd9KDt
	 gjvE4L9gp32pjAxIJCT1K+IRVRLa5glsZkkqrmGqqpE7IxRzLKrmE+Dd0x+6CempcHwdN
	 2zOsJntexKXoYVUBPBcLKUufEIhnoQcw7lurAtMhq4DfDK+soNB1m6aqIV/rORNQ3GCZp
	 kAyIZSs+GP2PEJX7qKncaBstIQE6rh7Vn/jnPFtMuCG2VOISZ07h51lIqJTHoISnu2N6m
	 +UkN/RVBL7IeNp8ZMYQXCvgLp9fGey9OWfeTSlHt1xPmMyezYD6AM/i+Okafd/+HMJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eWKir9s9eJIyZflc04DxQGADD3yVVCU3zHen7hwzkZ8=;
	b=225Pf3UAQrPxCkciViyQv1YLZuVb+WRyS+0AV/t80MRbWZazW7L7w0q1xx13tpnqqL7C
	 K0oAT+rI6b/NYAYf2O73xwge77NS6GhlLac3JwMu14WO5jtkrz582yibeCD5/VKkl3QR7
	 BRIax3tryCYGcl+xfsqjx2xQ0zOBrK/53mMrCegdicFt5Gq4V68WDhj3TgzJeJ50Zwrgj
	 a+7dX6fUGBduuEb9sjRYFzqQJH46Vo6SWYBkq545QsM8WSBoTH6Ajx03BURxLSzDSt9oK
	 TuV9gUy2KOFcL4NnmFgDdirBg6qhjF3DWVWKli1PT6tbdH+XM50hd7etWcEeINWlXCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXVcUPOo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FC5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXVcUPOo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB7C1F01564;
	Tue, 15 Dec 2026 17:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355146;
	bh=eWKir9s9eJIyZflc04DxQGADD3yVVCU3zHen7hwzkZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXVcUPOovveBzCet3LzYW1GHOBl7A0XzV4wjkWAeEPCogdlbktt+KjyF4Rvo3Nb1F
	 JR4gcPhBOW6ajKIXW8D9WPuBg0syEKuKli14kgvWDQ7KGThlzhhzX0AeDPVeg0x0jv
	 xTLm+j9e42bClMmg1nfRaWgdFem/SXVd1bbxP6u85oJBmC8Ltb++Vvy3l1qPOlRUfF
	 WkhyHCzCHdrEadHhnTE+kSh1AcdPD567vjAUgvZBC166B7lqIH3IARtd61D/tDxp3M
	 vkIE+nF8SWTuuP2minj93ZpjvnUHlG9UOaqmFnwFfE+pN3MC0CTy2g2ns4IDfj3y9s
	 JE1TQZql8Akkw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Kairui Song <kasong@tencent.com>,
	Baoquan He <bhe@redhat.com>,
	Barry Song <v-songbaohua@oppo.com>,
	Chis Li <chrisl@kernel.org>,
	"Huang, Ying" <ying.huang@linux.alibaba.com>,
	Hugh Dickens <hughd@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kalesh Singh <kaleshsingh@google.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Yosry Ahmed <yosryahmed@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/3] mm, swap: clean up plist removal and adding
Date: Tue, 15 Dec 2026 12:19:00 -0500
Message-ID: <20261215171849.850862-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171849.850862-1-sashal@kernel.org>
References: <2026121518-yoyo-editor-a88e@gregkh>
 <20261215171849.850862-1-sashal@kernel.org>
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

From: Kairui Song <kasong@tencent.com>

[ Upstream commit b228386cf237e659cdf5d8037a19db0b0a06f6b5 ]

When the swap device is full (inuse_pages == pages), it should be removed
from the allocation available plist.  If any slot is freed, the swap
device should be added back to the plist.  Additionally, during swapon or
swapoff, the swap device is forcefully added or removed.

Currently, the condition (inuse_pages == pages) is checked after every
counter update, then remove or add the device accordingly.  This is
serialized by si->lock.

This commit decouples it from the protection of si->lock and reworked
plist removal and adding, making it possible to get rid of the hard
dependency on si->lock in allocation path in later commits.

To achieve this, simply using another lock is not an optimal approach, as
the overhead is observable for a hot counter, and may cause complex
locking issues.  Thus, this commit manages to make it a lock-free atomic
operation, by embedding the plist state into the second highest bit of the
atomic counter.

Simply making the counter an atomic will not work, if the update and plist
status check are not performed atomically, we may miss an addition or
removal.  With the embedded info we can update the counter and check the
plist status with single atomic operations, and avoid any extra overheads:

If the counter is full (inuse_pages == pages) and the off-list bit is
unset, we attempt to remove it from the plist.  If the counter is not full
(inuse_pages != pages) and the off-list bit is set, we attempt to add it
to the plist.  Removing, adding and bit update is serialized with a lock,
which is a cold path.  Ordinary counter updates will be lock-free.

Link: https://lkml.kernel.org/r/20250113175732.48099-7-ryncsn@gmail.com
Signed-off-by: Kairui Song <kasong@tencent.com>
Cc: Baoquan He <bhe@redhat.com>
Cc: Barry Song <v-songbaohua@oppo.com>
Cc: Chis Li <chrisl@kernel.org>
Cc: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: Hugh Dickens <hughd@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Kalesh Singh <kaleshsingh@google.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Yosry Ahmed <yosryahmed@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Keep the device lock for usage updates and plist transitions.  The
allocator still tracks the first and last free slots, so there is no
need to encode plist membership in the usage counter.

Use swap_usage_in_pages() for lockless reads.  Widen the result of
READ_ONCE() to unsigned long before converting the page count to KiB
so that large usage values survive the shift in swap_show().

Set up the device under the existing locks before enable_swap_info()
exposes it to the allocator.  Initialize clusters for rotational swap
as well, since the slot locking code already assumes they exist.

Stable-dep-of: 190936e7a5da ("mm/swapfile: really fix integer overflow in swap_show() and swapon()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/swap.h |  2 +-
 mm/swapfile.c        | 51 ++++++++++++++++++++++----------------------
 2 files changed, 26 insertions(+), 27 deletions(-)

diff --git a/include/linux/swap.h b/include/linux/swap.h
index 545fe5a2ad75a..4a6faf38bc79c 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -297,7 +297,7 @@ struct swap_info_struct {
 	unsigned int	max;		/* extent of the swap_map */
 	unsigned char *swap_map;	/* vmalloc'ed array of usage counts */
 	unsigned long *zeromap;		/* kvmalloc'ed bitmap to track zero pages */
-	struct swap_cluster_info *cluster_info; /* cluster info. Only for SSD */
+	struct swap_cluster_info *cluster_info;
 	struct list_head free_clusters; /* free clusters list */
 	struct list_head full_clusters; /* full clusters list */
 	struct list_head nonfull_clusters[SWAP_NR_ORDERS];
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 3ba26b71bb92b..1c3fff549fffd 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -128,6 +128,8 @@ static inline unsigned char swap_count(unsigned char ent)
 	return ent & ~SWAP_HAS_CACHE;	/* may include COUNT_CONTINUED flag */
 }
 
+#define swap_usage_in_pages(si) ((unsigned long)READ_ONCE((si)->inuse_pages))
+
 /* Reclaim the swap entry anyway if possible */
 #define TTRS_ANYWAY		0x1
 /*
@@ -2359,7 +2361,7 @@ static int try_to_unuse(unsigned int type)
 	swp_entry_t entry;
 	unsigned int i;
 
-	if (!READ_ONCE(si->inuse_pages))
+	if (!swap_usage_in_pages(si))
 		goto success;
 
 retry:
@@ -2372,7 +2374,7 @@ static int try_to_unuse(unsigned int type)
 
 	spin_lock(&mmlist_lock);
 	p = &init_mm.mmlist;
-	while (READ_ONCE(si->inuse_pages) &&
+	while (swap_usage_in_pages(si) &&
 	       !signal_pending(current) &&
 	       (p = p->next) != &init_mm.mmlist) {
 
@@ -2400,7 +2402,7 @@ static int try_to_unuse(unsigned int type)
 	mmput(prev_mm);
 
 	i = 0;
-	while (READ_ONCE(si->inuse_pages) &&
+	while (swap_usage_in_pages(si) &&
 	       !signal_pending(current) &&
 	       (i = find_next_to_unuse(si, i)) != 0) {
 
@@ -2435,7 +2437,7 @@ static int try_to_unuse(unsigned int type)
 	 * folio_alloc_swap(), temporarily hiding that swap.  It's easy
 	 * and robust (though cpu-intensive) just to keep retrying.
 	 */
-	if (READ_ONCE(si->inuse_pages)) {
+	if (swap_usage_in_pages(si)) {
 		if (!signal_pending(current))
 			goto retry;
 		return -ERESTARTSYS;
@@ -2663,19 +2665,8 @@ static void _enable_swap_info(struct swap_info_struct *si)
 		add_to_avail_list(si);
 }
 
-static void enable_swap_info(struct swap_info_struct *si, int prio,
-				unsigned char *swap_map,
-				struct swap_cluster_info *cluster_info,
-				unsigned long *zeromap)
+static void enable_swap_info(struct swap_info_struct *si)
 {
-	spin_lock(&swap_lock);
-	spin_lock(&si->lock);
-	setup_swap_info(si, prio, swap_map, cluster_info, zeromap);
-	spin_unlock(&si->lock);
-	spin_unlock(&swap_lock);
-	/*
-	 * Finished initializing swap device, now it's safe to reference it.
-	 */
 	percpu_ref_resurrect(&si->users);
 	spin_lock(&swap_lock);
 	spin_lock(&si->lock);
@@ -2959,7 +2950,7 @@ static int swap_show(struct seq_file *swap, void *v)
 	}
 
 	bytes = K(si->pages);
-	inuse = K(READ_ONCE(si->inuse_pages));
+	inuse = K(swap_usage_in_pages(si));
 
 	file = si->swap_file;
 	len = seq_file_path(swap, file, " \t\n\\");
@@ -3470,18 +3461,18 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 
 	if (si->bdev && bdev_nonrot(si->bdev)) {
 		si->flags |= SWP_SOLIDSTATE;
-
-		cluster_info = setup_clusters(si, swap_header, maxpages);
-		if (IS_ERR(cluster_info)) {
-			error = PTR_ERR(cluster_info);
-			cluster_info = NULL;
-			goto bad_swap_unlock_inode;
-		}
 	} else {
 		atomic_inc(&nr_rotate_swap);
 		inced_nr_rotate_swap = true;
 	}
 
+	cluster_info = setup_clusters(si, swap_header, maxpages);
+	if (IS_ERR(cluster_info)) {
+		error = PTR_ERR(cluster_info);
+		cluster_info = NULL;
+		goto bad_swap_unlock_inode;
+	}
+
 	if ((swap_flags & SWAP_FLAG_DISCARD) &&
 	    si->bdev && bdev_max_discard_sectors(si->bdev)) {
 		/*
@@ -3537,7 +3528,15 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	if (swap_flags & SWAP_FLAG_PREFER)
 		prio =
 		  (swap_flags & SWAP_FLAG_PRIO_MASK) >> SWAP_FLAG_PRIO_SHIFT;
-	enable_swap_info(si, prio, swap_map, cluster_info, zeromap);
+
+	spin_lock(&swap_lock);
+	spin_lock(&si->lock);
+	setup_swap_info(si, prio, swap_map, cluster_info, zeromap);
+	spin_unlock(&si->lock);
+	spin_unlock(&swap_lock);
+
+	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
+	enable_swap_info(si);
 
 	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
 		K(si->pages), name->name, si->prio, nr_extents,
@@ -3600,7 +3599,7 @@ void si_swapinfo(struct sysinfo *val)
 		struct swap_info_struct *si = swap_info[type];
 
 		if ((si->flags & SWP_USED) && !(si->flags & SWP_WRITEOK))
-			nr_to_be_unused += READ_ONCE(si->inuse_pages);
+			nr_to_be_unused += swap_usage_in_pages(si);
 	}
 	val->freeswap = atomic_long_read(&nr_swap_pages) + nr_to_be_unused;
 	val->totalswap = total_swap_pages + nr_to_be_unused;
-- 
2.53.0

