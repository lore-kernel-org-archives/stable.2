Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687614;
	b=JCnMOHDs41V2ii3HLtU4niDaENWvwX96Mx38H0T5q//q0W1KdctJgyakg/AnAwozalte
	 VCfGsG4/6bkCzUYmS78HEqc6lMPbXLCVWEurmY1HRgbxWszSJgb/M6RYiNfk/5pj7UJzj
	 XVRwMZsU/UFPcxK/ImECWEvzoCf2AKXV8vWoIfkwnvxxQWqzHjlhuKP16CSfcFe94fZ44
	 6I+2FypE16JPmyrjERsMkaCFjah4WXuNNSmIRWlzGT7q3pG8A0KHpLlpMz05wXP4B/0Ow
	 JBquQNfzuLPz3xK5Uh4RruDKRUhtaODX4+4aCDkhnw1Zz5g+s+aT5PE0/P71anPXeOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687614;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fFL9coz4NTDHVXw9JOfMdDe0/3FYpmV1m0JSrzBMsOU=;
	b=PIEpjBMhn+vACkIlWGQ1EptRN55yUm/vuUCevGg04Fins9GNx8lkou7tCsD+BPsY7pbO
	 FoktTisoBWzsiolh7mQrK4jRzjav36JpebZUr5+2cx+3kEtk0DZ0MJZWHdY8g/FK8G/Pl
	 Bq+9PU6shUN7Uk3t5vAn74m/GaPxFLP42Ks9hwoB2T96hnjK/FggwO6az8q6KzQBxWWKM
	 LXSkCv/J9fqE7WUgHgnmPAGG9qmJYgeAMk729JEN/ISuc8wQJLlY71O3WoQgMkhAk+uXO
	 LSaO2N8LiptfQx4YpEig8SE+lzdqWoVY7cwcLUjqxKSeXevgoAIT3503H+p0RnaoepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MHGBKPus;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57105606A32F;
	Sat, 19 Dec 2026 13:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57105606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MHGBKPus
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797687603; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=fFL9coz4NTDHVXw9JOfMdDe0/3FYpmV1m0JSrzBMsOU=;
	b=MHGBKPusWNCTSh5swaZNDMeIeMQfLbcKRVuv3BPGVC5YlpjWit+ZcuAi/7WEQh+XJCm68zXeTzq0gjlE+EsbdC7WfBQ8EeliUtVYHJgTSFagxAAajTalvYMATSoalltHquGcaST6HeB/zTao6jX0Aiogx+K6GyFJyl2/OpR1pbs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHgrFvR_1797687602;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHgrFvR_1797687602 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 21:40:03 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Yifan Deng <cucdylandeng@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: reserve extend credits in ocfs2_add_refcount_flag()
Date: Sat, 19 Dec 2026 21:39:50 +0800
Message-Id: <20261219133950.2368714-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

ocfs2_add_refcount_flag() reserves metadata blocks for a data extent tree
split via ocfs2_extend_meta_needed(data_et->et_root_el), but starts the
transaction with only credits = 1 plus the refcount-tree credits from
ocfs2_calc_refcount_meta_credits().  It never adds
ocfs2_calc_extend_credits() for data_et itself.

ocfs2_mark_extent_refcounted() can split data_et and grow the tree
(ocfs2_grow_tree() -> ocfs2_shift_tree_depth() / ocfs2_add_branch()).
When the extent list is full, dirtying the root, the edge blocks, the new
extent block and the suballocator bitmap consumes more credits than were
reserved, so jbd2_journal_dirty_metadata() hits
WARN_ON_ONCE(jbd2_handle_buffer_credits(handle) <= 0), returns -ENOSPC and
aborts the journal, forcing the filesystem read-only:

  WARNING: fs/jbd2/transaction.c:1598 at jbd2_journal_dirty_metadata
  ocfs2_journal_dirty (fs/ocfs2/journal.c:846)
  ocfs2_grow_tree (fs/ocfs2/alloc.c:1476)
  ocfs2_split_and_insert (fs/ocfs2/alloc.c:4990)
  ocfs2_split_extent (fs/ocfs2/alloc.c:5172)
  ocfs2_change_extent_flag (fs/ocfs2/alloc.c:5269)
  ocfs2_add_refcount_flag (fs/ocfs2/refcounttree.c:3753)
  ocfs2_reflink_remap_extent (fs/ocfs2/refcounttree.c:4613)
  ocfs2_remap_file_range (fs/ocfs2/file.c:2788)
  vfs_copy_file_range (fs/read_write.c:1581)

This is reachable on a clean refcount-enabled volume with no fault
injection: a file whose inode extent list is full, reflinked in a way
that splits an extent.

Initialize credits with ocfs2_calc_extend_credits(sb, data_et->et_root_el)
instead of 1.  That already accounts for the root_el / dinode update plus
the suballocator and extent-block updates, matching what
ocfs2_lock_refcount_allocators() does for ocfs2_add_refcounted_extent().

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261219061426.3847801-1-cucdylandeng@gmail.com/
Fixes: 110a045aca62 ("ocfs2: Add normal functions for reflink a normal file's extents.")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/refcounttree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 44a191f7e352..9aab4de178b3 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3768,12 +3768,13 @@ int ocfs2_add_refcount_flag(struct inode *inode,
 {
 	int ret;
 	handle_t *handle;
-	int credits = 1, ref_blocks = 0;
+	int credits = 0, ref_blocks = 0;
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 	struct ocfs2_alloc_context *meta_ac = NULL;
 
 	/* We need to be able to handle at least an extent tree split. */
 	ref_blocks = ocfs2_extend_meta_needed(data_et->et_root_el);
+	credits = ocfs2_calc_extend_credits(inode->i_sb, data_et->et_root_el);
 
 	ret = ocfs2_calc_refcount_meta_credits(inode->i_sb,
 					       ref_ci, ref_root_bh,
-- 
2.39.3

