Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749240;
	b=kyfvP5rEW06d3JpnRne2SvQBsR5RHbgQTxLHgof6mmWDhmrFUWViKmXRfK1XxzrKub4f
	 nlGKx+oXFg42m7KvJ+wz0+udkQzhN4AOdqkaHvjK2WWa6Ez9mBsbiKst8IgRkn1eWmMzS
	 YqbsYXhWf9lvtdOanlX3y7OR8L13R0TVOaaLfYGO4a+569Rg5tLxZt19C031CDimS3SvK
	 CUYa0W0GI0hQcE/huWlBC0IOBumtAxtCZvdY0Vdw/QeFtIxC9eYNEZ97/iYYKncKT8F7j
	 Yu3Yf4d423BzNJJuV+0hr2jsfc10ddY4u9saCYduZaoRduLKT5iVlRGIDU0hN2NLc9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=APyy9mk9UqTexPbTAPrStId++ysCy3v8OomT994XKAw=;
	b=FvAqPMnnDErPbTggnl3H1PvqmxF4ZGVuT/AyZW3sqmY+1lwQOy3ekWjdtumkdvEtEl4x
	 C0uK7txwKUmGcnZu91dzSqeYsjkytlp/Cjlgz1ct/Z5mBt+9NcrUN/tz3am25wDDsIS0/
	 JKnTDdtxvHab45NRKsF0Q685bOydYqDrcXqm57Ws2PQxpXG73jke1HB8sa6+/lDms0Uan
	 v7m+ZykIl4vU/CwITu9mzXBceG/ILCagGdJYcbKpJvjT+mwfV1gJo8B2vFQHZI+8yGIRt
	 CewH3pO+LSl49+FgHqNDCIAqF8/8YsOls4s31VbmC1KYuaGpkLq37Ak0S8hDCPt5FOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq5+2aFS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F8D606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq5+2aFS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D12DB1F0092B;
	Tue,  8 Dec 2026 17:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749239;
	bh=APyy9mk9UqTexPbTAPrStId++ysCy3v8OomT994XKAw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bq5+2aFScCMAdXBcfrgkzOs3V9qJLXLbtcdiZyX/MkiRIl4H/u0s5SsNfUBTJVtOQ
	 9e6h925rWcxyPR0QQMklbEy3OZMuGZe8VaE8Mqy6qW7z+yQPaiwwHS6hdS4pEJ3Tuo
	 4XmqCb2O+/6YLDal6pcXrkay+xoPL3LE2XBIsqpAummPsuzgXre9JERXuz/SXe2lLJ
	 dgI4yq7D8axfhenjZkkK3auiVWykZSJ2rCL9ck7cJuBu/BbRmz2yonCVUQxXdb92/t
	 UbEE+2tW5RVF+0Cddfep3JwAN7oLpS4fRiRX/Zq2suEkKmBDWURIuahDrbHPFMaLn4
	 5t1LVqi9HUntA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Tue,  8 Dec 2026 12:00:37 -0500
Message-ID: <20261208170019.3000553-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120751-lair-luminance-fca1@gregkh>
References: <2026120751-lair-luminance-fca1@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit ca13678be3c2a07a903210d92c1ad8f4a9bf1c66 ]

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
[ sashal: Adjusted the patch context to preserve the existing pageout(folio, mapping, &plug, folio_list) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 8556318ff721d..94dbd67d5ffe7 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1394,6 +1394,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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
@@ -1450,12 +1456,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(folio, mapping, &plug, folio_list)) {
 			case PAGE_KEEP:
 				goto keep_locked;
-- 
2.53.0

