Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750084;
	b=HurCZB2r1TNUT1sFPOo472su9KwKGlqevBp8IhPOBx4ebCEvUm7Edc/ZFf58uqbAwFR1
	 qe+H3jCLU6Kr5EC0hKovg0AbrmydQmc0E30U2+BhRlMAc3OJAnV8PeqMO0uG010gdpnXX
	 hmLl+Tac0PHdTREj57f10cGT2FwDNA2ecif1EloSQf6cVUI+KCrQ+RMUhOy+mM5t40/1B
	 8SAEFVblaEggr7bJ89IYAldFC3lZqXgo/bc4cDWdjf1BQl6AZYfu9SruHvlbYxdgnuFo7
	 J+9APGNWClUd9t5O/yc+mhGfeetRhCLGZrnPOL7UMWV1rFgFFakM5cfdMe78ZQaxkQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cgVzwE1wiDwK437WUFr+PXeh0VlzKJgbZMywaspeGwE=;
	b=DbOB81CxiGXTXGTcSvgoyo22y06v2x6B9QAl/dCj/QVZ2Uq2PZNpouov4/e4QV+4B78d
	 ss1gJBvNSveKLmkvhOQ4gW+SAsDoxMFtYtejzsaHYJNX/ZbpQlCfGAF7Ek0f+dtT6gKBc
	 P/e22ghGZF+wCwlghTP49U72FxwfePyOwUpBW2nih7A+aF/EJ2M3PWdfZDE5eBEXRzeQZ
	 gnAFnpCIRIYFRuNnjmjq9T584BXUc7VS2HRaewEeWKLRcQLk/+kVVD06SsyGqHqjCJsE4
	 ypq0MUXFCXe4oFOKbJwVpH3gEyh6irWCnFRUozvoM4g9jajHS3JFyb4Sg7bKSkSO8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8aZl99c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FA4606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8aZl99c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95161F0092B;
	Tue,  8 Dec 2026 17:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750084;
	bh=cgVzwE1wiDwK437WUFr+PXeh0VlzKJgbZMywaspeGwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z8aZl99cWMIDDBlshJrcbDzfPmwn5z//o7O3KlVTugV5uPoZsLGaU6uUgCvZ4PK7Q
	 m9OlpZKjvz0A+1avV8SCf843nq+717aLuC6Q6Horx9JYCWHQXBPu1ZIyf1d80eVf9r
	 SJL4QFL/IkZJkUBfj6mOx41GUFD+drxzs/THq3tI52NrA8A5DM8aKOrvJR6cK4uy5c
	 HDQlU+8tG5ng5Mz06d3axz4kTEc1kzoSPJnu5oPl1JUnRgf3GRCUXSJjWy9yNtVVwv
	 JLZGffELpB+gUk9NIT+CxNBHoDAv168NbpnmzsLgtM38r3wcg/6A5yH8sI5ThxuZUI
	 kdd5HRuDLV5JQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	Christopher Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Youngjun Park <youngjun.park@lge.com>,
	ryncsn@gmail.com,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 3/3] mm: vmscan: allow writeout of swapcache folios without anon mappings
Date: Tue,  8 Dec 2026 12:14:37 -0500
Message-ID: <20261208171428.3083170-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208171428.3083170-1-sashal@kernel.org>
References: <2026120724-zips-flakily-7425@gregkh>
 <20261208171428.3083170-1-sashal@kernel.org>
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

From: Nhat Pham <nphamcs@gmail.com>

[ Upstream commit 4436e171b0a46e06c16b8eb7dcc9e7ff5436dcee ]

Patch series "mm: fix swapcache writeout and cluster table races", v2.

Reviews of vswap and v1 of this series found bugs in existing swap code.
Allow swapcache writeout without anon mappings, publish cluster tables
with the allocator locks held, and leave tableless clusters to the
allocator.

This patch (of 3):

Unfaulted zswap readahead folios can be dirty and in swapcache without
an anonymous mapping. pageout() rejects them before swap_writeout(),
so reclaim cannot write them out while their swap entries remain
referenced.

Allow swapcache folios through the filesystem folio check. They already
have swap entries and can use the existing swap writeout path. Anonymous
folios outside swapcache have no mapping and already return PAGE_KEEP.

Link: https://lore.kernel.org/20261110151407.789960-1-nphamcs@gmail.com
Link: https://patch.msgid.link/20261110151407.789960-2-nphamcs@gmail.com
Fixes: 84798514db50 ("mm: Remove swap_writepage() and shmem_writepage()")
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-181078@kernel.org/
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <ryncsn@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d67ca39cbb431..267c601fad84b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -688,7 +688,8 @@ static pageout_t pageout(struct folio *folio, struct address_space *mapping,
 	 */
 	if (folio_ref_count(folio) != 1 + folio_nr_pages(folio) || !mapping)
 		return PAGE_KEEP;
-	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
+	/* Anonymous folios outside swapcache returned PAGE_KEEP above. */
+	if (!shmem_mapping(mapping) && !folio_test_swapcache(folio))
 		return PAGE_ACTIVATE;
 	if (!folio_clear_dirty_for_io(folio))
 		return PAGE_CLEAN;
-- 
2.53.0

