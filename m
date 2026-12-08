Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749642;
	b=kgfNslDv7lyG2o5oechfsi18HjJ0aAnwOvAQ+VN0CCSmvBYoXHmlI2IEiMlpPPt/3uIl
	 7XMJbOpzpMG69SrTrasoR73QE202BLW4KNan17/ZuA0fsAuwuarZdsrsrhvj+p/X1TDrZ
	 kBMwkXoOuEEm1QZ3y+UNxru72rP0NU2kK3tpqFibPMPk5/+0UxVURGLmIeyxFbPe85ezq
	 JrGPCTBKNjRbUoMc1lxia+0jUxyAYxJI2tnB/r6UwWoz8/jc6ogvk1GXs7/U88UydHNWY
	 JU5c7r9zGGjGNp/mvb3W2hg3kUWLYAmarGFmxafySJ32hC8S5QvBsra3Jk1zOw/9/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gr84W4i4w0dHfC+uaPAiST+cdHyoIwfq/08bPEpR+J4=;
	b=H7PKdgizGKHBYF+d0XaAnL5MPtPTnQHYnRyzHpNOYb2PafY1jeye5ypGLiRTIoQ3BQSq
	 4TdlswMu4SJ8BMsRL06EJINbhthB9TUGG3Nb/wKhN7R+gAbv3TUFU5+/1duL/VL5DeQVh
	 Z1jTU6zwXPpLDIYVx0nu8c83U+h3rtq2G740CGys4LlxZNmY6l6MJ3/Z47C2IjHZc3jnW
	 0w+EK0z4OO64nFPPe3VIql16NtuW1UeReBdZLgNzOT4vgZSoIvMKqlgQkjVGhocc9z8N5
	 yK6QT4o7WMZkuVU6DCp/M9V3AMus+RFri/OobKOQGmMIvT0Tul7/oZm7zIJ3iV68OJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eQR4/kGT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C139606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQR4/kGT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 644DE1F0092B;
	Tue,  8 Dec 2026 17:07:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749642;
	bh=Gr84W4i4w0dHfC+uaPAiST+cdHyoIwfq/08bPEpR+J4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQR4/kGTAUV5nQE+m/PpnfbKDCBCutziL86Gnz6xGYhSAyoWcgBcARcAHXKCL91z7
	 37zidjSm6TsfqbW3AU5xD/qs8IBqk9lmOlawEwxQIsogOBoZ/pbhdT477uGgE3Dc2g
	 ZR49+vgeBvMC9UgXEh3s1xPObvJTUhYvq0YQevlzzfWAokBbDvDu5wAIPY1WUKEgnB
	 6Ohf0miSud820xKF0DRcK8TD7Uz+S/s1flVH1A1k273HEtsqcp5fUXVtbBEgFjcVlh
	 i0Qx+SkPIvEDSnwtkE8UBapU756ToFmJwmWk0QnzM6+uVKK2AQ2FQ/XggrDHZV2fGX
	 stfkje48fKE5Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Tue,  8 Dec 2026 12:07:20 -0500
Message-ID: <20261208170635.3011910-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120753-handstand-submersed-2890@gregkh>
References: <2026120753-handstand-submersed-2890@gregkh>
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
[ sashal: Adjusted the deletion context to match the existing pageout(folio, mapping, &plug) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d099623bd3ceb..8c22e8d0b0ebb 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1958,6 +1958,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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
@@ -2014,12 +2020,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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

