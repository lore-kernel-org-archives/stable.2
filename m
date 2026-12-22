Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945794;
	b=4FnpjDZ4nZIVBO64Hnvc2HxwFoUk9kOQte5zWIz2vHVsxPXRactA1zBfeVud9ZMel8Nm
	 EuaIXdLnMnggnmVy3EX5orf18RWOtntyAG9EAnQCymbkzjPdP+2MtLkIbF8JmdrExYchc
	 Y8akjwYc7oYUxIyky42zmLnmi9fwBmIaxRabCKOnCDdKvm3+t+5ls0w3y3DgrdCn1Wp4O
	 Ys9D3PYoinyuR0iakHQE28JLjXICiWTLqjoSGiogkCiOgu/vIBCCjh06PJa4ij5tmPvTr
	 sIJSQS8qSahGMEFXIvr1oM8h2JXkPiYTzK4BEXhhcXbsIyjlV4ZDb4G/edBkGvfNnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945794;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=3slYgpPjePH1OxBESHCcGswGl4oL11Y2ltufHyz4O1Y=;
	b=d+4InFeyhXspj9MgAAbIFeQlJeDfoM/Js4ORrrEX4URsVaeedOigoFvlW/3e3FlQYz5W
	 022Rm95xVH1tcZONEaY7uCUJN0YS6n65JgHpJSYiv2MrjFZug9MJN0fQJ0yNLX49slzXN
	 jB3lcKLNOzf1WwmSoQGHTkC1YEgAbMAFrkadmMBzQqaZBHOLEP3IE1u3D8Vl76RHLBnNo
	 HIJVj/zQJkVs6E2T33UwYJa94vU73eyqc/E5RR+u4MITTKL4GHCQlzSntElXkUOvSUWk3
	 Gmanoa1mkmH7mia/Yh7LBygKV+GfGbUpOtiknBUIwIVJpoV7bp434pgEs0ElBCmZ8Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=dk6TBXSV;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED033606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED033606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=dk6TBXSV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945793; x=1829481793;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3slYgpPjePH1OxBESHCcGswGl4oL11Y2ltufHyz4O1Y=;
  b=dk6TBXSVqd/yQpQsevzMR2OAk/tGbiQvX50hpyX8g7u8EKelSJR88Dk1
   zm9U4K1hTGlEUGtbkJN6qRi/cywkEOaIqml9eorlm8zBMKzQiV1f+yL+9
   vigTiGVjCj0L9eumBY29IrP527CcCvJj2aO20Uh9Es0CuHxhWSuDLOkX0
   WVQ8DD7BdmE8Cd9VTAhA6OTPzc4QiR3wTldTn39o18ktiJvmTFMNk/4IZ
   uZ/WNrVq8v3ChTzjW6nxW9o22UBk43v8ZdubULS+67kkUrRqMcdcF36dq
   rekMyhjDsGX9h8ZClCq/i5yNbS55qtIC1wNNy93J/ZM1LBIurig3YlK5T
   A==;
X-CSE-ConnectionGUID: VVA1B0RzTpaHWIvyBVLYKg==
X-CSE-MsgGUID: rJpyoLRhQFCI+NPlKG66rg==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37680696"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:23:07 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:3566]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id 25bc41e0-6be8-4a7d-9e87-0bb90b08370b; Tue, 22 Dec 2026 13:23:07 +0000 (UTC)
X-Farcaster-Flow-ID: 25bc41e0-6be8-4a7d-9e87-0bb90b08370b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:07 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:23:05 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, "Jose A. Perez
 de Azpillaga" <azpijr@gmail.com>, Pedro Falcato <pfalcato@suse.de>, "Bjoern
 Doebel" <doebel@amazon.de>
Subject: [PATCH 6.1.y 2/7] mm: limit pagecache folio refcount when splicing into pipes
Date: Tue, 22 Dec 2026 13:22:20 +0000
Message-ID: <20261222132225.1175764-3-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: "David Hildenbrand (Arm)" <david@kernel.org>

commit c6c9a4c1c9a1669693330205cb9d86fafd3cf235 upstream.

Similar to mapping pagecache folios into page tables, let's reject
additional references when splicing folios into a pipe if the refcount
is at its limit.

This will prevent more cases of possible folio refcount overflows with
large pagecache folios.

Introduce folio_get_checked() for checked reference acquisition when
the caller already holds a reference. It warns and fails on a non-positive
refcount and rejects additional references at the limit.

Add __folio_ref_count_over_limit() so folio_get_checked() can reuse the
refcount instead of having to read it a second time.

Use folio_get_checked() in splice_folio_into_pipe() and
fuse_ref_folio(), returning -EFAULT on failure, like we already do for
pipe-buffer duplication. Similarly, make try_get_page() use it instead.

Likely try_get_page() should be renamed (or removed) later, as it doesn't
match the folio_try_get() semantics and is confusing.

If we hit the limit after splicing some data, return the number of bytes
already spliced. Teach the callers to handle errors, and stop
filemap_splice_read() if we only spliced part of a folio, so we don't
skip ahead to the next folio: note that we wouldn't run into this
scenario before as we always spliced the requested range.

The check in try_get_page() also covers pipe-buffer duplication by tee()
and partial pipe-to-pipe splicing.

Note that we deliberately will not fall back to the slow path of copying
the folio, particularly as the folio might have an invalid refcount. If
it is ever really required, we can revisit.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-2-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ Backport to 6.1.y: based on the linux-6.12.y backport of this
  commit; predates the 6.5 folio-splice rework, so the pipe-buffer
  reference moves out of push_page() into a checked folio_get_checked()
  at the copy_page_to_iter_pipe() call site (a refusal returns 0,
  filemap_read() turns it into -EFAULT) and fuse_ref_page() ports the
  upstream fuse_ref_folio() hunk via try_get_page(); the filemap/shmem
  hunks have no counterpart. A refusal reaches userspace as -EAGAIN
  instead of -EFAULT, because generic_file_splice_read() converts an
  -EFAULT from the read_iter into -EAGAIN on this tree; callers that
  retry on -EAGAIN will not make progress on a folio at the limit. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 fs/fuse/dev.c      |  4 +++-
 include/linux/mm.h | 49 ++++++++++++++++++++++++++++++++++++++--------
 lib/iov_iter.c     |  5 ++++-
 3 files changed, 48 insertions(+), 10 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index 41e697d4c8036..40a85bdfd1c48 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -890,7 +890,9 @@ static int fuse_ref_page(struct fuse_copy_state *cs, struct page *page,
 	if (cs->nr_segs >= cs->pipe->max_usage)
 		return -EIO;
 
-	get_page(page);
+	if (!try_get_page(page))
+		return -EFAULT;
+
 	err = unlock_request(cs->req);
 	if (err) {
 		put_page(page);
diff --git a/include/linux/mm.h b/include/linux/mm.h
index c38fd6ef0eaa9..9f843fda6a664 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1137,8 +1137,9 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
 		unsigned int ref_count);
 
 /**
- * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * __folio_ref_count_over_limit - Check whether to refuse more folio references.
  * @folio: The folio.
+ * @ref_count: The sampled folio reference count.
  *
  * Check before adding page table mappings or other significant refcount users
  * to pagecache folios (!hugetlb), either before acquiring references or
@@ -1152,15 +1153,27 @@ bool folio_ref_count_over_limit_slowpath(const struct folio *folio,
  *
  * Return: True if the caller should refuse the operation, false otherwise.
  */
-static inline bool folio_ref_count_over_limit(const struct folio *folio)
+static inline bool __folio_ref_count_over_limit(const struct folio *folio,
+		unsigned int ref_count)
 {
-	const unsigned int ref_count = folio_ref_count(folio);
-
 	if (likely(ref_count < FOLIO_REF_COUNT_LIMIT))
 		return false;
 	return folio_ref_count_over_limit_slowpath(folio, ref_count);
 }
 
+/**
+ * folio_ref_count_over_limit - Check whether to refuse more folio references.
+ * @folio: The folio.
+ *
+ * See __folio_ref_count_over_limit().
+ *
+ * Return: True if the caller should refuse the operation, false otherwise.
+ */
+static inline bool folio_ref_count_over_limit(const struct folio *folio)
+{
+	return __folio_ref_count_over_limit(folio, folio_ref_count(folio));
+}
+
 #define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
 
 /**
@@ -1184,15 +1197,35 @@ static inline void get_page(struct page *page)
 
 bool __must_check try_grab_page(struct page *page, unsigned int flags);
 
-static inline __must_check bool try_get_page(struct page *page)
+/**
+ * folio_get_checked - Try to acquire a reference to a live folio.
+ * @folio: The folio.
+ *
+ * The caller must already hold a reference to @folio. Warn and fail on a
+ * non-positive refcount, and refuse additional references at the limit.
+ *
+ * Use folio_try_get() for speculative reference acquisition where the
+ * refcount can legitimately be zero.
+ *
+ * Return: True if the refcount was incremented, false otherwise.
+ */
+static inline __must_check bool folio_get_checked(struct folio *folio)
 {
-	page = compound_head(page);
-	if (WARN_ON_ONCE(page_ref_count(page) <= 0))
+	const int ref_count = folio_ref_count(folio);
+
+	if (WARN_ON_ONCE(ref_count <= 0))
+		return false;
+	if (unlikely(__folio_ref_count_over_limit(folio, ref_count)))
 		return false;
-	page_ref_inc(page);
+	folio_ref_inc(folio);
 	return true;
 }
 
+static inline __must_check bool try_get_page(struct page *page)
+{
+	return folio_get_checked(page_folio(page));
+}
+
 /**
  * folio_put - Decrement the reference count on a folio.
  * @folio: The folio.
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 885cfbd6ef70d..cf5935de88284 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -259,7 +259,6 @@ static void push_page(struct pipe_inode_info *pipe, struct page *page,
 		.offset = offset,
 		.len = size
 	};
-	get_page(page);
 }
 
 static inline int last_offset(const struct pipe_buffer *buf)
@@ -329,6 +328,10 @@ static size_t copy_page_to_iter_pipe(struct page *page, size_t offset, size_t by
 	if (pipe_full(pipe->head, pipe->tail, pipe->max_usage))
 		return 0;
 
+	/* The pipe buffer's reference: checked, refuses at the folio limit. */
+	if (!folio_get_checked(page_folio(page)))
+		return 0;
+
 	push_page(pipe, page, offset, bytes);
 	i->last_offset = -(offset + bytes);
 	i->head = head;
-- 
2.50.1

