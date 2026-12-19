Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648037;
	b=KOn4ShhJPx/NzWPEbLCqji2nTIiFpt/kc6SHVI3UqJdOCoUsQYiH2OCI0gwTRb04ERIW
	 kXULcHtDuug8ckXwUrbue2kookFw14zqvXxl4cDYAh7677JIwRChRX/tFLKn6paAM4gCn
	 wMxJFp+mhj+zD6ZWPEw4eBD59ytejHpVhgiwOxxuj6PSaZcpuCGIn1xEcywojsNsvjdux
	 IPDM9FBMRMW4QLKeoTzvwMDzjJr8MuP86UObL6G2yCb0xiYsaRbusKi4oL1faC9PW0zuK
	 ILVIzWhUrN09CFEpr+xzSTQgkpkYoQqxEzhH3twCfgiS8FHpNjwFurb4d0qAqvk+peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648037;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CWDi1trnV5t0WCSJEvkkNAiYzCYy526b+CzPQ2VzqH8=;
	b=2dCIqSoYQXlfSYexbS5JlUuHEKyq0pmU3VOONcxT0r1LQNwHh+RTbHWzRg4tZMtFJMhO
	 yT+PRvbmSG8eKQFxUSWBTDXMkquXtxcK964G28QVBaxvTBRsDPtr5DvmDVRquAAaExsFq
	 YAnC1XNgWNSAabVTyLm/LlYi2jTp7c77HrKiLk/4XO9g7oYDX+GMZDebyS6VAwDb32mzY
	 vRR/66UqfHUFbrH9dona5RGEgdW3H9oBZ3XNHsdbxqFjU9XPbi7e4dsOJoZGxKN7Ume4h
	 8rDcwhPX6Lao6+ViTkJhKo3oa7SAiTLn0iMx2h3dAMRE5nI1x+Ff14M6gI5BdRUcVMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xaNE+gPi;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C08606A32D;
	Sat, 19 Dec 2026 02:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C08606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=xaNE+gPi
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797648032; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=CWDi1trnV5t0WCSJEvkkNAiYzCYy526b+CzPQ2VzqH8=;
	b=xaNE+gPi0A+nRONXCiRzxqAOA/1POjkVslvKZXYfK2HxBmE8w8lQTQhVxBkRrFemQ7FOsIbwEKbACT3w2orGNLztlfrW9EwWdCFF4nt0nnmgyjwLmfpeWGUj8XBN+HtLkYbD0+/ivvnG/6AVak625rvLh5GJJ4JHPwGe7NLSsS4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHfmCSp_1797648031;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfmCSp_1797648031 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 10:40:32 +0800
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
Subject: [PATCH] ocfs2: uncache and release quota block on extension error path
Date: Sat, 19 Dec 2026 10:40:24 +0800
Message-Id: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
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

ocfs2_extend_local_quota_file() marks the newly mapped quota block
uptodate in the inode metadata cache before it starts the journal
transaction.  When ocfs2_start_trans() or a later step fails, the error
path returns without uncaching the block and without advancing
oinfo->dqi_blocks.  The i_size growth has already been committed in its
own transaction, so the next quota allocation maps the same logical
block to the same physical block, and ocfs2_set_new_buffer_uptodate()
hits

  kernel BUG at fs/ocfs2/uptodate.c:509!
  BUG_ON(ocfs2_buffer_cached(ci, bh))

This is the same bug class that commit 737f34137844 ("ocfs2: uncache
inode which has failed entering the group") fixed in ocfs2_group_add();
the local quota paths never got the same treatment.  It triggers on a
clean mkfs.ocfs2 image with no on-disk corruption, so the mount-time
count validation in commit b10ef5d2c208 ("ocfs2: validate chunk and
block counts of the local quota file") does not cover it.

ocfs2_local_quota_add_chunk() has the same stale-cache problem: its
error path releases bh/dbh but never uncaches them, so a failure after
ocfs2_set_new_buffer_uptodate() but before dqi_blocks is advanced leaves
the blocks cached for the next attempt.

Uncache the block(s) on the error paths of both functions, mirroring
737f34137844.  In ocfs2_extend_local_quota_file() also start the
transaction before caching the block, initialize bh to NULL and brelse
it on the success path (it was leaked on every call).  In
ocfs2_local_quota_add_chunk() brelse dbh on success as well; only bh is
retained as the chunk header.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/ocfs2-devel/20261218074937.3364500-1-cucdylandeng@gmail.com/
Fixes: 0e7f387bf386 ("ocfs2: Initialize blocks allocated to local quota file")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/quota_local.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/quota_local.c b/fs/ocfs2/quota_local.c
index 5a241d465f46..18e3d0bc4241 100644
--- a/fs/ocfs2/quota_local.c
+++ b/fs/ocfs2/quota_local.c
@@ -1112,10 +1112,15 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
 	list_add_tail(&chunk->qc_chunk, &oinfo->dqi_chunk);
 	chunk->qc_headerbh = bh;
 	*offset = 0;
+	brelse(dbh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+	if (dbh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), dbh);
 	brelse(bh);
 	brelse(dbh);
 	kmem_cache_free(ocfs2_qf_chunk_cachep, chunk);
@@ -1135,7 +1140,7 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 	struct ocfs2_local_disk_chunk *dchunk;
 	int epb = ol_quota_entries_per_block(sb);
 	unsigned int chunk_blocks;
-	struct buffer_head *bh;
+	struct buffer_head *bh = NULL;
 	u64 p_blkno;
 	int status;
 	handle_t *handle;
@@ -1178,7 +1183,6 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		mlog_errno(status);
 		goto out;
 	}
-	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
 
 	/* Local quota info, chunk header and the new block we initialize */
 	handle = ocfs2_start_trans(OCFS2_SB(sb),
@@ -1189,6 +1193,8 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		mlog_errno(status);
 		goto out;
 	}
+	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
+
 	/* Zero created block */
 	status = ocfs2_journal_access_dq(handle, INODE_CACHE(lqinode), bh,
 				 OCFS2_JOURNAL_ACCESS_CREATE);
@@ -1230,10 +1236,15 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		goto out;
 	}
 	*offset = chunk_blocks * epb;
+	brelse(bh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh) {
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+		brelse(bh);
+	}
 	return ERR_PTR(status);
 }
 
-- 
2.39.3

