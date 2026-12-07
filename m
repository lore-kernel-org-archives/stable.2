Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649595;
	b=xQhHD015EGw/hGXV0p6F0m7qggZJmoyyMRGaOMLQEbDgtk6gD0obPgEsLNq/hFPAcuuO
	 PPOJF99wZ+b2dr29AiOAKtlClOtslfrDaSoObSJScKp8oQV+UEpkSwP8sCkLsB9+4adqR
	 LvqvZoNKQ+CMCb/6hdPXV+DhwW2iW8zwmMbC1eL2LbXuDZt1cenDOdBl37vtFcrX+J6vX
	 5/vcnFB6FyK/CzzZ4vUT3zo2cljEEA5E/IWpiQfnf4vP2BbTze0jyQB6YgLXbDmkajyEo
	 OrA80tdLSOVELJMxC7vy8dQ9niDx7vLu9DLldCoKP1flIb5qwalSs7lon8vlUTluiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649595;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3KuS2FE3Vbe+voj3UzoWwHXLDEw1MRg3qN1OBTDMOa4=;
	b=FPfewd4i/WrReffYUWNxGkkbrOGNMqNbRQuQz5KV0HVbxWxxuXlvtVJmRaABPnQJVL+B
	 fbIDm7azZuQ6yDbLn2REfu++17yteFD2uNAu9qgAGF4Dm8ZHOAVIdHquaVNgr4l/uVghm
	 2KP4vS/5m0SVzlVyh9k2t2jm0YRYN+6cQ9O79iFRCxN4m+ESEu+IqYrpz7f8IpHT3UdJF
	 dP8BM1GYRydAJNIrbcgpdxmCvOtW3fyuZZw+XqY95VPkAc7EnIh1JvGU8l1z3SzmHqfRB
	 11He6g1k5CxtKgZaBcpUXp0HwHYKBpgu2UsnNGimao0O0jpOocrOxZeWrQaZbhDwAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xVyp81ZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2E8606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xVyp81ZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C80E91F00936;
	Mon,  7 Dec 2026 13:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649595;
	bh=3KuS2FE3Vbe+voj3UzoWwHXLDEw1MRg3qN1OBTDMOa4=;
	h=Subject:To:Cc:From:Date;
	b=xVyp81ZYO+Ph60ejnsoHEbLUv/+EHJ+NY8QJ486nuZEVrN1qFS+vpTD/jbZv3dvKr
	 fe1zHROvu9ZuUpAMa9UvFOsv6ybuSPmlYKZkQG9j0s2FqsV5x6Evi9BZ2XjY0TBgEg
	 MaxvqOfssWGHNlbiCQxP5M2SrJx2ncHRPVHbTRLU=
Subject: FAILED: patch "[PATCH] mm/mglru: fix a no-op lru_gen_clear_refs() call in" failed to apply to 6.18-stable tree
To: zhuhui@kylinos.cn,akpm@linux-foundation.org,baohua@kernel.org,david@kernel.org,kasong@tencent.com,liam@infradead.org,ljs@kernel.org,mhocko@suse.com,rppt@kernel.org,stable@vger.kernel.org,surenb@google.com,vbabka@kernel.org,yuzhao@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:19:45 +0900
Message-ID: <2026120745-travesty-captivate-73f9@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 448293c44d86abaff45d6f6919e6056ad97eaa31
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120745-travesty-captivate-73f9@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 448293c44d86abaff45d6f6919e6056ad97eaa31 Mon Sep 17 00:00:00 2001
From: Hui Zhu <zhuhui@kylinos.cn>
Date: Mon, 9 Nov 2026 10:16:11 +0800
Subject: [PATCH] mm/mglru: fix a no-op lru_gen_clear_refs() call in
 lru_lazyfree()

lru_lazyfree() calls lru_gen_clear_refs() after lruvec_del_folio(), but
lru_gen_del_folio() has already cleared LRU_GEN_MASK, so folio_lru_gen()
returns -1 and lru_gen_clear_refs() exits at its "gen < 0" check without
clearing the refs or PG_workingset.

A MADV_FREE folio therefore keeps the state it had before madvise(2),
even though madvise_free_pte_range() has already cleared the accessed and
dirty bits of its PTEs.  lru_gen_folio_seq() places it one generation
younger, and PG_workingset puts it in the last tier, so sort_folio()
promotes and protects it instead of evicting it and charges it to
lrugen->protected[], which read_ctrl_pos() uses to balance anon against
file reclaim.  __folio_inc_gen() clears the refs but not PG_workingset,
so this repeats every time the folio reaches the oldest generation.  If
the folio is redirtied first, ttu_anon_lazyfree_folio() keeps it and
lru_gen_eviction() packs the stale state into the shadow entry, so a
later refault is promoted to the youngest generation.

Call lru_gen_clear_refs() while the folio is still on the generation
list, as deactivate_file_folio() and folio_deactivate() already do.  Its
return value only says whether the folio is in the oldest generation,
which lru_lazyfree() does not need because it re-adds the folio below.
Keep folio_clear_referenced() unconditional: the classic LRU needs it,
and it also covers the folios that lru_gen_clear_refs() skips.

Link: https://patch.msgid.link/20261109021611.22247-1-hui.zhu@linux.dev
Fixes: cc8ec7be78ff ("mm/mglru: optimize deactivation")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: <stable@vger.kernel.org>

 mm/folio.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/folio.c b/mm/folio.c
index 38046a40a9db..7a3394e7c5dc 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -623,12 +623,10 @@ static void lru_lazyfree(struct lruvec *lruvec, struct folio *folio)
 	    folio_test_swapcache(folio) || folio_test_unevictable(folio))
 		return;
 
+	lru_gen_clear_refs(folio);
 	lruvec_del_folio(lruvec, folio);
 	folio_clear_active(folio);
-	if (lru_gen_enabled())
-		lru_gen_clear_refs(folio);
-	else
-		folio_clear_referenced(folio);
+	folio_clear_referenced(folio);
 	/*
 	 * Lazyfree folios are clean anonymous folios.  They have
 	 * the swapbacked flag cleared, to distinguish them from normal

