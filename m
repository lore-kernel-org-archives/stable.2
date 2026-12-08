Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749823;
	b=ouaDBvyoypNy9EK8p3AcYeVxzf24nTepO9AHB49gLKtaCvfJueouxeOOdTVuBbTK7d2V
	 XVR6haUZdZ6uewF/+kPAc2aEbS8lBec60OXKRPE0Ml15k89nGeVwgt45BF+ZntkwpETcN
	 pjBsplf5q6xbnCxDH1/22WlyKzlJgOLuu+b3P4zYSPWpOjEU8K+knTipFdBJyPcf7Vtsh
	 JrTzmfln48x0ghXCjdybJg9XfdQg+c4juhSd3isKul+CePhJVzbX4MWM5DeJsE5AacvGE
	 xITGX7QkDSEkAz9XipCvQAxZG3WWil1vvIP5f5mHweVWlEuh39jHhiOuR98uZhcoOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749823;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9c7KbuRpj6iUrhE2YC6bDCqpnOI1P3H2fKTGFp1gAiA=;
	b=3rg8rC+hyzoql3ef4WBx4eeSSKkV2rC3bttp6I4hDCM1v9/PMYXds3Fyy32UlT9jg3Rd
	 fTd7Z4S3feO64/Bhf0eDIvTFgiAM75CRC7MubUHjhlMIsqQFBJevnwxudGhSJr9McmBaa
	 cbF4ln2Wp+/XVjdBs36388ohyQwguvqX6w7c6cmRBe1wj03AMZWjWgWh3C/KAo+m0klox
	 DUi5Vzj6Vp17tz7XokyKmipkvFFjhG8pmz6hFTdr7oOsk90HXk3NojXqH/v78usVpoTtS
	 yZEjfdETyfcED8AIpIhSGNFJeMmCBwoD+vhl2Z/WSbxtd+jjbFBTZb7kGFtcDWyeu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1k1VWmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F7F606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1k1VWmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192071F0092B;
	Tue,  8 Dec 2026 17:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749822;
	bh=9c7KbuRpj6iUrhE2YC6bDCqpnOI1P3H2fKTGFp1gAiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M1k1VWmgYJRDimVRAB9Z4HWSDOUU4p2XM12L0ze1QK84kytZYRF7ckeQRjR17Hl3m
	 7I1u4bTfoBdKB5WkHDRw+4YBhxTJNDXbNDATCBP41b/NiOCshKLLsFw7/y5PtccUIN
	 fTxwr+k5o0ckcD1k0JRTdFUldAhk26pLDCZJYkwKNdbrM0Q3bOJYrknSwXt4BqZ9SX
	 /bDMfhio1cM1nTCLZDSfmgsY1CJ5yIbAS5sMzP2IHcHUM37F8+12b+uFa/D0Rw5nIV
	 PH/T1Qth45wqfEUIF018gMs/bszS00SHA10hy7R5BT7ed7LI1jG2TBe6J80IAUu5Zk
	 A1uOqiujUdJag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Tue,  8 Dec 2026 12:10:20 -0500
Message-ID: <20261208170958.3048973-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120753-slacker-corner-e557@gregkh>
References: <2026120753-slacker-corner-e557@gregkh>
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
[ sashal: Adjusted shrink_folio_list() context to match TTU_SPLIT_HUGE_PMD and the older pageout(folio, mapping, &plug) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index da105247467e2..8ca81ccd08823 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1885,6 +1885,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				flags |= TTU_SPLIT_HUGE_PMD;
 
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
@@ -1941,12 +1947,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(folio, mapping, &plug)) {
 			case PAGE_KEEP:
 				goto keep_locked;
-- 
2.53.0

