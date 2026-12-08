Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749384;
	b=EjB7FA2SY3auveV5HJWLm81r1/a+3roKXO4v/8Vyg6cxSyelDs2PshMfrbYEaSAxV6wh
	 PtREAljgxsr/H+nRVpl54j5pB0rcbJe1qCnymbxVeJU7sMHT4M+NXClW8gaCncVZm3L+R
	 5l9nFGyOVmSwtJWJj8APRkLBiN8ED0XdJXfJJGChGNlu2zj4N+jukazf6XysnhfKQtVpB
	 xaLxseqhOvb9WKGjk8VuhTpVf5550EXf62nFRPCnMbEThaylcPdYOLbX4QGBYUj9ITPx1
	 M5ibGYDZpHwWCvmSNdT5BbqhAeJOJr9Mtiihd9tGfH7fqq06MEo4NbvAyZFvwuz2rOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8pDS2Kfcz7rB+tZaApMuBs54rE5ZHTePMCooQew8fEs=;
	b=SS3of+YRfutAM+VQsO4Z1J7dJ7e4mNt0RVk2gX1AC4w5FIb0lR8ZMjkbjJdMqUOfo/c5
	 6TMtg+tOaYpvIENF/cWNOPKlhdYTp/TTlb0/ccX9nMwJXYzLfkSXFo/+SvV1yEmRnGADg
	 E/rHPd6XPId2IIxg+z+sMCiax+nDwa0m/jUAzN/qb540AI/RTHuv2B/orYB/6Vbl7YreF
	 6NDdSgoUyG1uLH2ofK8qCVYoNm//XPUqFlemqxVinTxWopzYgV7qHbTElIQ/jiLvDwR2H
	 RXexxYiT4ue1Lcia1u9b3kEsr6MraImSOgJfUbxZ/LsR0ccOmV/0mKqHR9QBel2Eczw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pth8VcJE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C23F606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pth8VcJE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF6D1F0092B;
	Tue,  8 Dec 2026 17:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749383;
	bh=8pDS2Kfcz7rB+tZaApMuBs54rE5ZHTePMCooQew8fEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pth8VcJEyGLLhdFcrI+KLlsQbsNOXdRrrByUTFEz7/4Kn77+eWHiKiSC6qHK8v1R9
	 ESpEz2nBU6enU6YAWhwWAgf8jC4WmlB0RSqKZ3g8yTWv6VZD95uMR868ahlRdi3wpj
	 XEp3GQLGcdcLi8jE7efo3huZDTc2ogZoo6XwKLEgHuQBhyuDfOe7ztcemifoNCs7ai
	 lhJf31n6aTcvoD8WcltilVC8kEnxCQ1ZwHWQiN94+fcpzRvjQpglDJ4OMfJs0bKit0
	 XlBzjgw2QYDlB5YAvJ4oXbZ2NFLFPAEDBerVfV43vNSKT622GlRMBlxMRbo6c3YwVl
	 Bfft9NfDNB8FA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Tue,  8 Dec 2026 12:03:01 -0500
Message-ID: <20261208170241.3006097-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120752-divisibly-cola-a41f@gregkh>
References: <2026120752-divisibly-cola-a41f@gregkh>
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
[ sashal: Adjusted the hunk context to match the existing pageout(folio, mapping, &plug, folio_list) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index b248dcb883697..52c5d7b743f55 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1324,6 +1324,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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
@@ -1380,12 +1386,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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

