Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649662;
	b=DciOWlMqJtlEebAJOeBQUfZLKR5EMI21j12aqCBMmzDpaLpYj5wDZBu9CIcYHT5OTd6B
	 I0Wo8Qoae/NkH0DTFs6TmrDbD3y5ZQ9t8Wst3BvG5tEg4iH4p3PMMDyJUmWQtBU3pXeOv
	 7N7zTtF9X+yI7nQBibzCdRYr6yvL2oc8v7ngAMDUxXx2FrcqVQYIp/Knc4SUzl7th1BzR
	 tmvcUWtn5KbdwBe0TFhCJOFaZGa7phyOcqUjnI7BPNasfEJX77P0v22W5ZdmFUb2zEewc
	 tFArW9zilEKUHW4GDgcj63yRObok8VPzUBgVmG4zCw6gGr/RPdizGMRL61Ugg7V+sVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649662;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2JZuFevjftHnI2z/XrQLjH2fBYI2/+1S5hSuZkrz9Ws=;
	b=GiHPMk/hsy7H1gsYuh1kYl1ILCKuO6F95MkkAreq/qODAuVzl8BGvHmEtIrdDSOhP13k
	 XowvQEpQj1B0D6ExWb4yhRnTzFS/oD8BI3Mevrlx+tgPoEs6CNXclfWovuz81+kFq33IO
	 XnNPO8I4cnHtR05Dp6JMtO+JGV1yljg/uqZWATv0GmaEYJmrHeSnYEvZJFyVSb39tN+vZ
	 3RpWjMbPImtMPxxUx7EDY0f5Ux9rlKMCuE5YqihhPmbsu16Ci6oEnFyZ3mDGtx/2abpBe
	 hnUQ6YI0s+4o/XMLLRtm3PgOEI/coxwnVdG9VZJoOFrLlYnUGlLg7X1SKupECAEjG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfgZ6B0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C0D606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WfgZ6B0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0EE1F00936;
	Mon,  7 Dec 2026 13:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649662;
	bh=2JZuFevjftHnI2z/XrQLjH2fBYI2/+1S5hSuZkrz9Ws=;
	h=Subject:To:Cc:From:Date;
	b=WfgZ6B0q+pjSbwsHcR36b60WoEcjYiAwpgf85T5cz5KuOanvFvBnBye1F+lkpU4W3
	 +Ekvk78LTLiCSA4e5HubjMKPpsVfuAwbLpGEdesGKsgz43YsmQR2mqmZcRaSP0fj9A
	 PlZdCUmeKItV7D14UOjm/lZyCftyrRMwk9hZMh5E=
Subject: FAILED: patch "[PATCH] mm/vmscan: flush deferred writable TLB entries before" failed to apply to 6.12-stable tree
To: david@kernel.org,azpijr@gmail.com,hannes@cmpxchg.org,vbabka@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:20:52 +0900
Message-ID: <2026120752-divisibly-cola-a41f@gregkh>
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
git cherry-pick -x ca13678be3c2a07a903210d92c1ad8f4a9bf1c66
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120752-divisibly-cola-a41f@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From ca13678be3c2a07a903210d92c1ad8f4a9bf1c66 Mon Sep 17 00:00:00 2001
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 18 Nov 2026 10:20:37 +0100
Subject: [PATCH] mm/vmscan: flush deferred writable TLB entries before
 unlocking the folio

try_to_unmap() with TTU_BATCH_FLUSH transfers the PTE dirty bit to the
folio and defers the TLB flush.

Reclaim must flush the TLB before unlocking the folio, otherwise stale
writable TLB entries might be left behind temporarily: writeback started
by other mechanisms (e.g., fsync) will not find any mappings in
folio_mkclean(), so it will neither write-protect nor flush anything.

A write through a stale TLB entry after the folio was cleaned gets lost
once the folio is reclaimed.

However, reclaim currently does not flush the TLB if the now-dirty folio
does not get written back (e.g., gets activated or kept instead). Fix it
by flushing right after try_to_unmap() if the folio is dirty, which makes
the existing flush before pageout() unnecessary.

For dirty page-cache folios that reclaim activates, we will now flush the
TLB immediately after unmapping them instead of batching the flush, which
is the right thing to do. Performance-wise, it shouldn't really matter
much, because folios with dirty PTEs are usually young and reclaim won't
even try to unmap them.

Fixes: d950c9477d51 ("mm: defer flush of writable TLB entries")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261118-file_folio_flush-v1-2-e9e739ed14e0@kernel.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6a1af9b92349..053f8e437bdd 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1455,6 +1455,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				flags |= TTU_SYNC;
 
 			try_to_unmap(folio, flags);
+			/*
+			 * Flush deferred writable TLB entries before we could
+			 * drop the folio lock and others could start writeback.
+			 */
+			if (folio_test_dirty(folio))
+				try_to_unmap_flush_dirty();
 			if (folio_mapped(folio)) {
 				stat->nr_unmap_fail += nr_pages;
 				if (!was_swapbacked &&
@@ -1496,12 +1502,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(&ctx, mapping, folio, folio_list)) {
 			case PAGE_KEEP:
 				goto keep_locked;

