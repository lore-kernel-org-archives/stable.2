Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649665;
	b=qul1K2KKrcHxxpQwnbiwgMJjGwkYcDf84gP3xe52xqJEZpNirSrxMyuDezUrObSpfUYx
	 n4tQybJ2EzHpQU3CluBxk8PBi80zt2phyBKIBa4aMqtexDx53vb5woqY7geW4JIR9cxzL
	 q5I/x+Y/vnzjHZIJ/XpkOHKnr6TK7C0sSfyMsF217Fqiq49xdcXCgVo5mSMyy87laC34A
	 t59/k5PIERg51wGWSU2DFNJDs1e9fh5uA+V9dVKADRyshk6d14602qNklqA3g4arEGCtm
	 NPtDCssEs/QDHvm3yFp2fAD2gMFPl7PVhlzKic7kFB2OVJkO4im3ZlB0Fxd9VXqC+lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649665;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NTpaNDBAqhaOXJP5XREffuKNTqKYBijAYVtCkansaNQ=;
	b=1VLIx44JQi7nwz0rW075Mad3QSdijs+xNpwVwPKYZCFUFnk1HZxgwGNU0Tzs+NDF/Paf
	 89VGbkTkD0YBD2wUesCxxSerc54+rT3VpkjHiVFZ+gYHmvhlo75teKONZiTLuNrVsxK1u
	 1BK7BOwTcRQ0HV5wdByOJBTXzIFkZA8dUi3In6Cgi5DAy7VyQ5NXebXmc0qCt0uuKQWUd
	 f2BSmf7Td2FL3NgPZs/IFMLo8/WePxyufPllmx/3nR4PN2FSDgvwbWvGFf/nFWCx6j+EZ
	 QSgxUwb50GMtEMiC2/ojBfIFmTTwfMxDPp/nH/hHtoN+RwUMiwT/zjGs7NIYRVKj1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3a8gEUw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B7A606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3a8gEUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1D021F0093B;
	Mon,  7 Dec 2026 13:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649665;
	bh=NTpaNDBAqhaOXJP5XREffuKNTqKYBijAYVtCkansaNQ=;
	h=Subject:To:Cc:From:Date;
	b=J3a8gEUwFP7oGz5HeOqKSnZkYKoYfu87hPT0kKhueGrKV/UxuovL9wHYhqdtNnKy7
	 BKFsjC8n6YXfPDj/af5CMbOqnWK8LiN1W5TpIqXA0A0m6zXdWnRAKKbXZEi+l+tpvs
	 HY47TcISIQDtsk+SrsGP1B9auevCVghHuK0wm5MY=
Subject: FAILED: patch "[PATCH] mm/vmscan: flush deferred writable TLB entries before" failed to apply to 6.1-stable tree
To: david@kernel.org,azpijr@gmail.com,hannes@cmpxchg.org,vbabka@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:20:53 +0900
Message-ID: <2026120753-slacker-corner-e557@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x ca13678be3c2a07a903210d92c1ad8f4a9bf1c66
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120753-slacker-corner-e557@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

