Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751018;
	b=E6tntqs0QDduxBcPXplGccqciAlJ+lamAehVgilDtoI7VtT86fYDyYsqYcwlIlPEVs44
	 PiB6GJdQHDkFhwV5Is3cwVvFGNNQyJSl75S/4LgG1cKI/D5v8riuuTR2WVaKtrqi1tPRa
	 TX3shpMnTWJt7N8I5JnEivkNf3r2Xz+2fT7W3/eXmTAr1EWRZyn/gSMJL1XgHi1/eREq/
	 qQhN1QTkF4HaAp+Bqj6cVRoqzp6wEpMxHCHYehtewsJ1tEOGdyVf78Q8w+xnkChXZrhod
	 Er4njtebisPXIvay5/w61sIKfXjRgr/EKPHiPADWSDzWj1lmWm8/GvilGvpjtqbQxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=j9o8o4yH1X1e46wBk4WLHtAxhzFcR4Lba3Y6HNDUn/g=;
	b=l48STJlKaJIlSw789KgXPyCmWl9UKGUK98kzQFI0ZhwpBehR3h5dKJkBcSr/K/q9xKNW
	 vF9DiRgDgfR2EE1cEenyZRPYiRrnAdfjy7n4jzp/M7+IPRcrEwEUFL5nCP48negN/AZUw
	 7VSmKUGwdAWmT8LQdRNGh4d2nyW3xzUxgu8h0K48kcx7xDVAGvucJqnvXHSlIEHmfDmxE
	 wGYxUtOytZrUe9sLSN/MFXqnzjj7I79mqbQjGr80GzcpnpDqyajeR7x39NzKF7PuDNtiO
	 JFhcU9uTFN+ZmoXV3i6Pz9EBL5AWVt4P6IsO4Q5isP8+9BEsn7sdu7Fb+lGMGSU2OnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyOuGzgZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E2D606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:30:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyOuGzgZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966571F00A04;
	Tue,  8 Dec 2026 17:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751017;
	bh=j9o8o4yH1X1e46wBk4WLHtAxhzFcR4Lba3Y6HNDUn/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HyOuGzgZAFfsdcvfFeVontsjePkdIPacKfNzJ3k/bQu0Rh0YhdPRFF3jqH8SgMgNE
	 0mJgi6BXmlAunEmEp4rkGqyVCCLXAKAPB8PmlSfqo1V2WkMQh8VIXR8nMEzAqXDoP6
	 KjAVZq3raaBhlJZlMRPzuqP4i+nzU1fADFLi+jc9jOmkqLTdQ/ts5g6ZdZMj9qqRmK
	 WKMOpwpZNaPg5d5XfQ/VqdfuJK429Ba32WwcUkRNJSGt6DdGU5owOJQW0KiIyD/FhQ
	 BWrlxP3JntVuvdBO1prYfcWQRKQ+Nn4M42xVYVwMug9pnIcTQenKGywUoysLfLIohZ
	 NlEu9LEDVnHpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/migrate_device: fix use-after-free of the anon rmap
Date: Tue,  8 Dec 2026 12:30:15 -0500
Message-ID: <20261208172957.3186788-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120744-rebuilt-unknown-3aa2@gregkh>
References: <2026120744-rebuilt-unknown-3aa2@gregkh>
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

From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>

[ Upstream commit 11990871862e699dd41f16a77cd5bcefe33883db ]

A munmap() of anonymous memory can result in a use-after-free of the
anonymous rmap if a concurrent device memory migration occurs and the
migration runs without the mmap_lock held.

This can occur for a long-term pin of device-coherent memory, or a driver
evicting its device memory by PFN.

Consider:

    eviction                        munmap()
    ========                        ========
    migrate_device_range()
      migrate_device_unmap()
        try_to_migrate()
                                    zap the migration entry
                                    unlink_anon_vmas()
                                      last VMA: free the anon_vma
    migrate_device_finalize()
      remove_migration_ptes()
        /* locks and walks the freed anon_vma */

If munmap() runs before try_to_migrate() instead, the folio is no longer
mapped and gets no migration entry. The walk still runs, and follows the
stale folio->mapping to the freed anon_vma.

Resolve this by pinning the anon rmap of each folio which possesses one in
migrate_device_range(), migrate_device_pfns() and
migrate_device_coherent_folio() before its PTEs are replaced, and
unpinning it once the walk is done.

A folio which is no longer mapped cannot be pinned and has no migration
entries to remove, so skip it rather than migrating it.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: e778406b40db ("mm/migrate_device.c: add migrate_device_range()")
Cc: stable@vger.kernel.org
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-9-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Inlined the anon rmap pin and unpin helpers in the page-based migration paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 7376074f2e1e3..dc4acf1bb40c7 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -153,6 +153,7 @@ static inline int migrate_misplaced_page(struct page *page,
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index cd7248a2c8c23..37c817399fdff 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -430,6 +430,8 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(folio));
 
 		src_pfns[i] = 0;
 		folio_unlock(folio);
@@ -861,6 +863,8 @@ void migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(src));
 		folio_unlock(src);
 		folio_put(src);
 
@@ -928,6 +932,16 @@ int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 		}
 
 		src_pfns[i] = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+		/* Keep the anon_vma alive until remove_migration_ptes(). */
+		if (PageAnon(page) && !PageKsm(page)) {
+			if (!folio_get_anon_vma(page_folio(page))) {
+				unlock_page(page);
+				put_page(page);
+				src_pfns[i] = 0;
+				continue;
+			}
+			src_pfns[i] |= MIGRATE_PFN_ANON_RMAP;
+		}
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -950,6 +964,14 @@ int migrate_device_coherent_page(struct page *page)
 
 	lock_page(page);
 	src_pfn = migrate_pfn(page_to_pfn(page)) | MIGRATE_PFN_MIGRATE;
+	if (PageAnon(page) && !PageKsm(page)) {
+		if (!folio_get_anon_vma(page_folio(page))) {
+			unlock_page(page);
+			put_page(page);
+			return -EBUSY;
+		}
+		src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0

