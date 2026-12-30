Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621853;
	b=tisFImkvAGmUuhaq2DFLf7a3tKm6k9OZS9SdI9BzDM/DWyQY/VaHQinOgD2eHoWiRwme
	 hJa1ZcKNGcXbduYWxP47/XkeSJstgYYqfsg+SQJaIPlXgAD0YgPGMr+7WdzKWT2CGjaj5
	 1fantaWTzGddfAhVBZ1ih1whAvWULZbkVgWj4jHKBQZMPy99owFwR4mA8fxHZqJmBno6s
	 plr01KRbhdFbajhGYOLzucyZVM8YCjc+2smTS3FFLxBk9NK3wSSF1KN5rRLV6ItyY2eWx
	 RXtgEXrt2xGtypUxNBgGovghvljY4a9qM80OA5mtc3sEUCpCNRsFufgAciYbeEgACkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BaHPEFoUuyuffAlBL73R9Pm6xVwIVxSHdVxzSGVgO+I=;
	b=F6rfj1UPwZ9Ouo9pchjvbSinpojgz99U9XqT/MBVJZHrT9TetJc568P/JNAePasnTAhs
	 ezH/8kuEVRL7c6Mkojtvz+khKwWUgk06BKEd2bnsJ3NnHGNjEi6hRLB6CRofNbcGjxyfz
	 ixL6K40HaPDiiTqrcDkOZ9qn7XuK497yySNnUW8A27B3QRi2MsWBUU6Sore2A/JHQLwv7
	 dTph+LE+E8jAAHv7sxF+4uvbDKTbPUcoqbyJ4+XQC1Jt9RfVnqSqGT+yKd2/lzXMR3wLz
	 SatojQi0EY4bd1gurzD7JpZKjQOdFP6qSZkrqRwnOOIhnfFFFWKOZ3V+TW9yrPW3VhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAE8pOhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E43606A682;
	Wed, 30 Dec 2026 09:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAE8pOhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0EF1F000D9;
	Wed, 30 Dec 2026 09:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621853;
	bh=BaHPEFoUuyuffAlBL73R9Pm6xVwIVxSHdVxzSGVgO+I=;
	h=From:To:Cc:Subject:Date;
	b=cAE8pOhu2rPU0PcgzRxLWZ/P/h+XHAR7tcF+VwrtVOzdGNA8952aRWAaJS+fgneFQ
	 7cjkTh8NO7BkG9yBNMmIU0Yw484ZdUJcvwTetzSy1fYGUyU1knTOyx9rV7PYkmtWGM
	 j5o08KXhahVAwQIVwxUaZJghDEZhy5k8myTEUTqwTPagIfC9fOxJ4QOL90ZgjO4opm
	 lUih/mH9VP90pw2dUGcmo1kyr5QlBNrRMOcRaiHgTu4TVNs+1Hk2RN9S9nM5GGdVeJ
	 x449cJ9u+Om/p1k+jGuledFDOkz99v8lrlCGAwOflOcqiLJG3TpIv2x9Vy9GKY0cCQ
	 gIoouORcG0Eyw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: truncate cached xattr node in f2fs_recover_xattr_data()
Date: Wed, 30 Dec 2026 09:10:45 +0000
Message-ID: <20261230091044.3116306-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

From: Chao Yu <chao@kernel.org>

During roll-forward recovery, f2fs_recover_xattr_data() invalidates
prev_xnid by setting its NAT block address to NULL_ADDR, but never
drops its cached node entry from NODE_CACHE(sbi) or clears
i_xattr_nid.

If the same inode has multiple fsynced xattr node blocks to recover
after sudden power-off, the first f2fs_recover_xattr_data() call
allocates X1 and marks its node cache dirty, and the second call sets
NAT[X1] to NULL_ADDR while leaving the dirty entry in NODE_CACHE(sbi):

  - f2fs_recover_fsync_data
   - recover_data
    - do_recover_data            (xattr dnode #1)
     - f2fs_recover_xattr_data
      - f2fs_new_node_cache      (alloc X1, i_xattr_nid = X1)
      - f2fs_mark_cache_dirty    (X1 dirty in NODE_CACHE)
    - do_recover_data            (xattr dnode #2, same inode)
     - f2fs_recover_xattr_data   (prev_xnid = X1)
      - set_node_addr            (NAT[X1] = NULL_ADDR)
      : X1 stays dirty in NODE_CACHE
   - f2fs_write_checkpoint
    - block_operations
     - f2fs_writeback_node_caches
      - __write_node_cache(X1)   (sees ni.blk_addr == NULL_ADDR)

Drop the old xattr node cache entry with f2fs_truncate_node_caches()
and clear i_xattr_nid via f2fs_i_xnid_write(inode, 0) after
invalidating its NAT entry, matching f2fs_recover_inline_xattr().

Cc: stable@vger.kernel.org
Fixes: d260081ccf37 ("f2fs: change recovery policy of xattr node block")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index d49ea1fbb326..3559244ce2f8 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -2909,6 +2909,9 @@ int f2fs_recover_xattr_data(struct inode *inode, struct f2fs_cached_block *entry
 	f2fs_invalidate_blocks(sbi, ni.blk_addr, 1);
 	dec_valid_node_count(sbi, inode, false);
 	set_node_addr(sbi, &ni, NULL_ADDR, false);
+	/* drop the cached xattr node, which may be dirty */
+	f2fs_truncate_node_caches(sbi, prev_xnid, 1);
+	f2fs_i_xnid_write(inode, 0);
 
 recover_xnid:
 	/* 2: update xattr nid in inode */
-- 
2.49.0

