Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749442;
	b=rSaLFpnl8lJjQBI/l/bl5GEX/yxi3g5OvMty5Frj8B8uk5f+wrfO29RRhRM7l0ntfk+e
	 lVg4ua1OiYKwjDIEoNzNeAE1lO41MKS9fAZpSeuFtVL2sgP+iwGG29nGM+AWclZEArrBP
	 DT3dkU4Qpgqj2APjTBeXXDUBcWZBsnqbOJkFplNhJqZj+Tihz3nWl2PcTNM/icPW9lzsY
	 avITUBdTCTWOntMpWZvGcF6NW70LPv5dArnPDi5jb+78xAJVlV+Kg/F6Bc7wG0hK1pdSC
	 ij8jZC2jSnVcHjQDDugg2IrrPYkLLhQBofbwzwTm7ETDIwUti7kNbwd1KfPK3ebEN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rFq+1XbUPNbYMTKRXDOZP/V3zw8V58+UbwSLfVQfl8c=;
	b=j6z78RqT+1XFFLibOWlG9ExSmDqVRi18yp5EMUYUDj2vbYAelfxaGawtKbT+jx56W7+U
	 tMamWX0PEBkzpTS2qtgDVgps+EozFfCjGaL/y8ZZWuqzM+SkeSXUzARy544OBPZzL7q3/
	 QOdgHp15cpnbvo0+IEEPenysKtz9+f7WZ8QbV8pe79Jpu+fXJsn9ty1l1PkjAvW5XJesV
	 mvUCMACbaRjEptOwXnfPkgCa3mQdf6anytZs22cFJ0la+xApMUSXtnSCq1rdX57xkKaq4
	 q3v7ivkLZqc5PuQAqM4XThjcsX2vBrD5KlBLRYAVe5rPBG2b7PQfvrm/Q50tIekYDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbi+l1Yn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B700B606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbi+l1Yn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99DE01F00A11;
	Tue,  8 Dec 2026 17:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749442;
	bh=rFq+1XbUPNbYMTKRXDOZP/V3zw8V58+UbwSLfVQfl8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fbi+l1YnKp+Cg7HmhmBHmUxJRDQg9JVvJacHVSXrt3DcEQlYT6FWgN1UirgdP/6PD
	 3QrTWkfBu0iUS58X/pQxwuHLht4z0myLCAKDXiYBudlZf/R1SMcrMJnHpBXz9A5JZU
	 nvJvx4+jqG6AcUwwzv8/yOJhIXrq1K9DfYkh+PGEObpJTcr5apBCkYEcrEIUKWpdgK
	 8hnA+8L70pVLjOTOjk5v6RYwuv5Nzxun5tbDxDXyFuLLS8sxLcnrkIGpFi4Lb1+lKA
	 NlFYIGsLSvzIXbqAN5ZIbDA/CUBHstm1f0KCwLoGDq7rJ3Bdeh7wGlKDwUqJg18yB5
	 cWbQx3i7iq4VA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shivank Garg <shivankg@amd.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Huang Ying <ying.huang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>,
	SJ Park <sj@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alistair Popple <apopple@nvidia.com>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Rakie Kim <rakie.kim@sk.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/3] mm/migrate: use migrate_info field instead of private
Date: Tue,  8 Dec 2026 12:03:55 -0500
Message-ID: <20261208170348.2899704-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208170348.2899704-1-sashal@kernel.org>
References: <2026120755-swiftness-backside-93e4@gregkh>
 <20261208170348.2899704-1-sashal@kernel.org>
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

From: Shivank Garg <shivankg@amd.com>

[ Upstream commit 3dd5a633a0941eb818d4647e1f904252ca028dc6 ]

Add an unsigned long migrate_info member to the struct folio union and use
it to store migration state (anon_vma pointer and FOLIO_WAS_* markers)
instead of using folio->private.  While at it, switch to bitwise OR.

No functional change.

[rdunlap@infradead.org: add missing kernel-doc for @migrate_info]
  Link: https://lore.kernel.org/20260717022146.1290242-1-rdunlap@infradead.org
Link: https://lore.kernel.org/20260701-migrate-cleanups-prep-v2-3-d9e8f17130b1@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Jonathan Cameron <jic23@kernel.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Huang Ying <ying.huang@linux.alibaba.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: SJ Park <sj@kernel.org>
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Rakie Kim <rakie.kim@sk.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 51fdc28d3465 ("mm/migrate: allocate destination folios before locking a batch")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mm_types.h |  3 +++
 mm/migrate.c             | 14 +++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 74ecc8f04d295..b1363515427fb 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -343,6 +343,8 @@ typedef unsigned short mm_id_t;
  *    dax_associate_entry.
  * @private: Filesystem per-folio data (see folio_attach_private()).
  * @swap: Used for swp_entry_t if folio_test_swapcache().
+ * @migrate_info: Stores migration state (anon_vma pointer and
+ *    FOLIO_WAS_* markers).
  * @_mapcount: Do not access this member directly.  Use folio_mapcount() to
  *    find out how many times this folio is mapped by userspace.
  * @_refcount: Do not access this member directly.  Use folio_ref_count()
@@ -402,6 +404,7 @@ struct folio {
 			union {
 				void *private;
 				swp_entry_t swap;
+				unsigned long migrate_info;
 			};
 			atomic_t _mapcount;
 			atomic_t _refcount;
diff --git a/mm/migrate.c b/mm/migrate.c
index 609346f2aac9e..1718060f38c73 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1145,7 +1145,7 @@ static int move_to_new_folio(struct folio *dst, struct folio *src,
 }
 
 /*
- * To record some information during migration, we use unused private
+ * To record some information during migration, we use the migrate_info
  * field of struct folio of the newly allocated destination folio.
  * This is safe because nobody is using it except us.
  */
@@ -1158,17 +1158,17 @@ enum {
 static void __migrate_folio_record(struct folio *dst,
 		int old_folio_state, struct anon_vma *anon_vma)
 {
-	dst->private = (void *)anon_vma + old_folio_state;
+	dst->migrate_info = (unsigned long)anon_vma | old_folio_state;
 }
 
 static void __migrate_folio_extract(struct folio *dst,
 		int *old_folio_state, struct anon_vma **anon_vmap)
 {
-	unsigned long private = (unsigned long)dst->private;
+	unsigned long info = dst->migrate_info;
 
-	*anon_vmap = (struct anon_vma *)(private & ~FOLIO_OLD_STATES);
-	*old_folio_state = private & FOLIO_OLD_STATES;
-	dst->private = NULL;
+	*anon_vmap = (struct anon_vma *)(info & ~FOLIO_OLD_STATES);
+	*old_folio_state = info & FOLIO_OLD_STATES;
+	dst->migrate_info = 0;
 }
 
 /* Restore the source folio to the original state upon failure */
@@ -1232,7 +1232,7 @@ static int migrate_folio_unmap(new_folio_t get_new_folio,
 		return -ENOMEM;
 	*dstp = dst;
 
-	dst->private = NULL;
+	dst->migrate_info = 0;
 
 	if (!folio_trylock(src)) {
 		if (mode == MIGRATE_ASYNC)
-- 
2.53.0

