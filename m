Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443542;
	b=2g2QvNZuj17urD9wmJLyfxoWiKaffpmLuTQEmpMxE6J3yAECcCmFJqb3h7bHAp15a1F/
	 MaQhSCEooipuh39adwFw6MdzbXJckzk+fYmIv51GfuFDdqihMKOLkPFHh8643R2aGfvOm
	 5nFvvSuCsJ8ykXOzCD4ykE9NWp4urDfDwTIg1xc4ejJBkhmiaBqcx4KUzM+cMWgP6NZUv
	 fReECjVxbr+o350hFkLh1KfZptOOYGRPZHI7NXswthruTGfg2eTbNRKyBSVV7BepSzIQr
	 Y6Djt+1mkwZ6ne7jKWUVlEAcsQNNHveDtrekFyY7woscVPIZ3RtBMJ7e+VXHYq4lBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443542;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RJjrAUQ+L2ooVkJuEoWNj6vV5Br2odmTDc+7UuDmkDw=;
	b=Lj4SljLs3EF5k0P28gsHxxjq2hsoU3UYwj/97jtCiN3RFF2ZQk1CBlMCWSJL2zSlsSyx
	 j9N/oHmtfeNpvz6XBiPpMQQgYN1gYoP1HADwl9eALly2pmbKhnRaI2dkPL363ZI+E5QFT
	 eQ0naCf1PRuJE72QRUKX7qrWoIML3b9CbTNLywm9o2mWaCrLL0/mesU2V/6powj8oHlBQ
	 wqUzXCJl4Ph47Q/dJbFZgzErlCRANcFsBNn6tlnF3fEoI4azn082sBoYJyxlk2LQ9lhIo
	 6E4ZKlk9o0vCtWeAkkPQ7HUX/6DscdMyBU5YFH08ArOL1JFwEv1ka/yOPisAcPB5Pgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mba4Wjzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE8F7606A321;
	Wed, 16 Dec 2026 17:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mba4Wjzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E6A1F00936;
	Wed, 16 Dec 2026 17:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443542;
	bh=RJjrAUQ+L2ooVkJuEoWNj6vV5Br2odmTDc+7UuDmkDw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Mba4Wjzld1tpVWhEJxYW2DE6DEaoBVZRiNgVhqNqTiJbL/cfMSPksKP25auJ08SQS
	 zgp/mQryErjLQN6iSd91LJPWGh7HHFh8UpgHLPgpzHI4qY9AxIxSrjFsGyCTAYTRkE
	 u4zEqPbnAhsglLr14ev1ZFYoUPsaluPuR3DZsrNIf56b7nUTNCcpEMvYeeuthlepYM
	 l30LjSBcqFBuOsIVVkK1pnhX+edPmPsP7U+/8NnWAL3RaKiZGGM1YDRLpxOm7/B71x
	 GRZz3g2iyXiStMMvl7Xk73EcmmtP+ekOZRiP0WiwnJ3rqLIiOK30smsMXBaPu7JMFy
	 Cv8bxYHARr/tw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Wed, 16 Dec 2026 17:52:03 +0000
Subject: [PATCH v2 1/4] mm/mlock: cap mlock_count at 1 for batched mlocks
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-some-more-ai-fixes-v2-1-547e9a8dd805@kernel.org>
References: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
In-Reply-To: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=7653; i=ljs@kernel.org;
 h=from:subject:message-id; bh=6tpqGnF1JQJgcsM/mc+PHnEvq8tfonjQgVtJzYrQukE=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp/sSDK14z76+tqLuJbYV9+69XwzJh0ospz8Wi7zs
 Yz3NOlfHaUsDGJcDLJiiizPv4jvDxIJm9d5wd8NZg4rE8gQBi5OAZhIuw3Db7aCDsOVSSuDkg+l
 TJYRC/29fZ7T80nT1XPZlutl6WzMS2D4H7ntyDujZ8qxk1ucnJJ/PVxw12G1h2Hs9bX9wS8+sRs
 mswIA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

mlock_folio() and munlock_folio() batch per-CPU, and nothing orders the
batches of two CPUs, so a batched mlock can run after the munlock which
pairs with it:

    CPU 0                          CPU 1
    =====                          =====
    fault in a locked VMA
      mlock_folio()                /* queued */
                                   zap the pte
                                     munlock_folio()
                                   mlock_folio_batch()
                                     __munlock_folio()
                                       clear PG_mlocked
                                   fault again
                                     mlock_folio()
                                   mlock_folio_batch()
                                     __mlock_folio()
                                       mlock_count = 1
    mlock_folio_batch()
      __mlock_folio()
        mlock_count++              /* 2, for one mapping */

The last munlock then leaves the folio mlocked and unevictable until it
is freed.

Go to some pains to avoid annoying races - don't let a batched mlock, or
a direct one that set PG_mlocked, add to a non-zero mlock_count, since a
racing batched mlock might have already counted it.

Also, to ensure further mappings are counted, mlock an already
unevictable folio directly rather than batching it, as well as any folio
whose batch would be drained immediately anyway.

Taking the lruvec lock for each folio mlocked directly is slow when many
processes mlock the same file, so don't take it to count another mlock
of an unevictable folio.

Such a folio is on no LRU list, and clearing PG_lru keeps everybody else
away from its mlock_count.

If a folio is mlocked but not yet unevictable, an earlier mlock of it is
probably still in the local batch, so drain that first so that both are
counted.

Fixes: 2fbb0c10d1e8 ("mm/munlock: mlock_page() munlock_page() batch by pagevec")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/mm/unevictable-lru.rst |  5 ++-
 mm/mlock.c                           | 81 ++++++++++++++++++++++++++++--------
 2 files changed, 67 insertions(+), 19 deletions(-)

diff --git a/Documentation/mm/unevictable-lru.rst b/Documentation/mm/unevictable-lru.rst
index 8d11fe6a0854..816bffd0bb17 100644
--- a/Documentation/mm/unevictable-lru.rst
+++ b/Documentation/mm/unevictable-lru.rst
@@ -321,8 +321,9 @@ mlock_folio() sets PG_mlocked immediately, then places the page on the CPU's
 mlock folio batch, to batch up the rest of the work to be done under lru_lock by
 __mlock_folio().  __mlock_folio() sets PG_unevictable, initializes mlock_count
 and moves the page to unevictable state ("the unevictable LRU", but with
-mlock_count in place of LRU threading).  Or if the page was already PG_lru
-and PG_unevictable and PG_mlocked, it simply increments the mlock_count.
+mlock_count in place of LRU threading).  If the page was already PG_unevictable,
+mlock_folio() skips the batch and increments mlock_count directly; a batched
+mlock which finds it so only raises an mlock_count of 0 to 1.
 
 But in practice that may not work ideally: the page may not yet be on an LRU, or
 it may have been temporarily isolated from LRU.  In such cases the mlock_count
diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..709253abbcb4 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -58,12 +58,37 @@ EXPORT_SYMBOL(can_do_mlock);
  * indicate the unevictable state.
  */
 
-static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
+/*
+ * It is always safe to raise an mlock_count of 0 to 1.
+ *
+ * Otherwise a batched mlock may run after its own munlock, so undercount
+ * rather than double-count.
+ */
+static void mlock_count_inc(struct folio *folio, bool maybe_counted)
+{
+	if (!folio->mlock_count)
+		folio->mlock_count = 1;
+	else if (!maybe_counted)
+		folio->mlock_count++;
+}
+
+static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec,
+				    bool maybe_counted)
 {
 	/* There is nothing more we can do while it's off LRU */
 	if (!folio_test_clear_lru(folio))
 		return lruvec;
 
+	/*
+	 * An unevictable folio is on no LRU list, and having cleared PG_lru
+	 * nobody else can touch its mlock_count, so the lruvec lock is not
+	 * needed to count another mlock.
+	 */
+	if (folio_test_unevictable(folio) && folio_test_mlocked(folio)) {
+		mlock_count_inc(folio, maybe_counted);
+		goto out;
+	}
+
 	lruvec = folio_lruvec_relock_irq(folio, lruvec);
 
 	if (unlikely(folio_evictable(folio))) {
@@ -83,18 +108,17 @@ static struct lruvec *__mlock_folio(struct folio *folio, struct lruvec *lruvec)
 		goto out;
 	}
 
-	if (folio_test_unevictable(folio)) {
-		if (folio_test_mlocked(folio))
-			folio->mlock_count++;
-		goto out;
+	if (!folio_test_unevictable(folio)) {
+		lruvec_del_folio(lruvec, folio);
+		folio_clear_active(folio);
+		folio_set_unevictable(folio);
+		folio->mlock_count = !!folio_test_mlocked(folio);
+		lruvec_add_folio(lruvec, folio);
+		__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
+	} else if (folio_test_mlocked(folio)) {
+		mlock_count_inc(folio, maybe_counted);
 	}
 
-	lruvec_del_folio(lruvec, folio);
-	folio_clear_active(folio);
-	folio_set_unevictable(folio);
-	folio->mlock_count = !!folio_test_mlocked(folio);
-	lruvec_add_folio(lruvec, folio);
-	__count_vm_events(UNEVICTABLE_PGCULLED, folio_nr_pages(folio));
 out:
 	folio_set_lru(folio);
 	return lruvec;
@@ -197,7 +221,7 @@ static void mlock_folio_batch(struct folio_batch *fbatch)
 		fbatch->folios[i] = folio;
 
 		if (mlock & LRU_FOLIO)
-			lruvec = __mlock_folio(folio, lruvec);
+			lruvec = __mlock_folio(folio, lruvec, true);
 		else if (mlock & NEW_FOLIO)
 			lruvec = __mlock_new_folio(folio, lruvec);
 		else
@@ -235,6 +259,15 @@ bool need_mlock_drain(int cpu)
 	return folio_batch_count(&per_cpu(mlock_fbatch.fbatch, cpu));
 }
 
+/* Can this mlock wait in the per-CPU batch? */
+static bool mlock_may_batch(struct folio *folio)
+{
+	if (folio_test_unevictable(folio))
+		return false;
+
+	return folio_may_be_lru_cached(folio) && !lru_cache_disabled();
+}
+
 /**
  * mlock_folio - mlock a folio already on (or temporarily off) LRU
  * @folio: folio to be mlocked.
@@ -242,21 +275,35 @@ bool need_mlock_drain(int cpu)
 void mlock_folio(struct folio *folio)
 {
 	struct folio_batch *fbatch;
+	bool first;
 
 	local_lock(&mlock_fbatch.lock);
 	fbatch = this_cpu_ptr(&mlock_fbatch.fbatch);
 
-	if (!folio_test_set_mlocked(folio)) {
+	first = !folio_test_set_mlocked(folio);
+	if (first) {
 		int nr_pages = folio_nr_pages(folio);
 
 		zone_stat_mod_folio(folio, NR_MLOCK, nr_pages);
 		__count_vm_events(UNEVICTABLE_PGMLOCKED, nr_pages);
+	} else if (!folio_test_unevictable(folio) && folio_batch_count(fbatch)) {
+		/*
+		 * Count an earlier, still batched, mlock first so that this
+		 * one isn't lost.
+		 */
+		mlock_folio_batch(fbatch);
 	}
 
-	folio_get(folio);
-	if (!folio_batch_add(fbatch, mlock_lru(folio)) ||
-	    !folio_may_be_lru_cached(folio) || lru_cache_disabled())
-		mlock_folio_batch(fbatch);
+	if (mlock_may_batch(folio)) {
+		folio_get(folio);
+		if (!folio_batch_add(fbatch, mlock_lru(folio)))
+			mlock_folio_batch(fbatch);
+	} else {
+		struct lruvec *lruvec = __mlock_folio(folio, NULL, first);
+
+		if (lruvec)
+			lruvec_unlock_irq(lruvec);
+	}
 	local_unlock(&mlock_fbatch.lock);
 }
 

-- 
2.56.1

