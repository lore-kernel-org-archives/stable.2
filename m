Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720304;
	b=G0t7WtIwGVHcHAQOhn6gYX9k5ENUoELCGFcF0yZ31VLhUmz2LC19VXzTkjPJwdsc1FUz
	 x35lZEM1Hg7I+r+ohv7k88H3h+2hc6SXqICmg0zrmcC2fiEzEPPMJRW4+J5kzJn65DHl8
	 GJ57/BYD40eJL0NizJanG3thzgCk9W8q0XUvIJmbTnEtcxDoRz8LBHpAfHnGd7zw22GiV
	 HRXPfi7/3b2FoihdXy+2Lqyvl5C6F4c56wo/WVMdQFEahpQJZsPV6YvnudZnm1X4d6sB0
	 gLjiupXlS92v1jNA5BZv2H0Ap3XRuzPZvyWIX4KgTblYO+B8sW/3dToh90j4skZ2Uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V0VFDbBlXkcTMkEo+dcGxYOw8J/3lJFhw9Nlh+fRaHY=;
	b=F1cww1miOxylwI6JzJUjTy9hMZC7hihvWnidIqch1EnuLccL//LeEaA5GwJM7Z11qt7g
	 xlDeVl8P87UWPiQN7u8DiJ+TXYajquZ5p6Y886+1i0KCH2PEFtteYsV5AQQ1yBvRnc54/
	 8MXVuqh6+49HI9KsiBdnPJfJyvoOp8HbqZCZ2Z90rS4seA7c1oegaRgQu/dxlbMCqLn3P
	 O5zCttIj9nkZU47OXu6n5VdOZx2Xg0N1BML3a216EQvILPFzQTBOq8SnTgDTvJvuEpJtQ
	 sTVhCWq0GL44VsG2s+4uvJydsCSiWEnNM0O4fuwzhq7XouDGopiVMKtTJwiHVJcqLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCgw644i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B296606A680;
	Tue,  8 Dec 2026 08:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZCgw644i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E7A1F0092B;
	Tue,  8 Dec 2026 08:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720304;
	bh=V0VFDbBlXkcTMkEo+dcGxYOw8J/3lJFhw9Nlh+fRaHY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZCgw644i4vH6tXb0ppmLoRXEIIXShFm8pn6KcBHM+f/le1Ui4kT9zmi3+pYLcXTGa
	 AhNb+LAxVAz58C00KQIW7Bl1ffTF2foWBbSVHHVERlhYD/CZsdO3OyxdTs1ybhxU3+
	 UjnRZBP5cBdpoiZeZ7xf4UX2icYAaOT2O80sIuOleWlUoDnMK1NqT76R9EcyDCaLtd
	 2hEUsAwzrOGjzZldb4z3rYh6NBMvw/xRSUCpm6cfGEcdvjpcnaxBWrmxKBkFkrHz/2
	 GAc3LD7x/PkncrW4bUHyeJzAYoDxHjQtg2UlxOxylQ65dH7l79m9wcuIUOcf/tObQA
	 o2SPxTPsksVaw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/6] f2fs: cache: fix to submit cached DATA bio when waiting writeback of meta cache
Date: Tue,  8 Dec 2026 08:58:17 +0000
Message-ID: <20261208085814.1779213-9-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208085814.1779213-7-chao@kernel.org>
References: <20261208085814.1779213-7-chao@kernel.org>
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

GC migrates data blocks of post-read and atomic files via meta cache
entries, and writes them w/ DATA bios in move_data_block(), however,
f2fs_cache_wait_writeback() only submits cached META bio for a meta
cache entry, so it may wait forever for a DATA bio which GC has not
submitted yet, e.g. an ABBA deadlock found by consistency test w/
atomic write workers and gc_urgent:

- lock A: writeback state (F2FS_BLOCK_WRITEBACK) of the meta cache
  entry of new block B, it's cleared only after the DATA bio cached by
  GC is submitted and completed
- lock B: lock of node cache entry N

GC thread                          atomic commit
- do_garbage_collect
 - gc_data_segment (phase 4)
  - move_data_block
   - f2fs_start_cache_writeback(B) (set WRITEBACK of B: lock A)
   - f2fs_submit_cache_write
   : B's DATA bio is cached, not
     submitted until the end of
     do_garbage_collect
                                   - f2fs_commit_atomic_write
                                    - __replace_atomic_write_block
                                     - f2fs_get_dnode_of_data
                                                     (lock N: lock B)
                                     - f2fs_truncate_data_blocks_range
                                      - f2fs_invalidate_blocks(B)
                                       - f2fs_truncate_meta_caches
                                        - f2fs_cache_wait_writeback
                                         - ..._wait_writeback_cond(META)
                                         : submits META bio only
                                          - wait_on_bit_io(WRITEBACK)
                                          (wait for lock A, held by GC)
  - is_alive (next block)
   - f2fs_get_node_cache(N)
   (wait for lock B, held by commit)

Then checkpoint, writeback and all syncs hang behind them.

Before commit 7a1cf2a76b71 ("f2fs: cache: use meta cache"), GC staged
such blocks in META_MAPPING folios, and f2fs_truncate_meta_inode_pages()
submitted cached DATA bio of meta inode before waiting on their
writeback, the conversion to f2fs_truncate_meta_caches() lost it.

Let's submit cached DATA bio as well in f2fs_cache_wait_writeback_cond()
when waiting writeback of a meta cache entry w/ META type.

Cc: stable@vger.kernel.org
Fixes: 7a1cf2a76b71 ("f2fs: cache: use meta cache")
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- no changes.
 fs/f2fs/cache.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/f2fs/cache.c b/fs/f2fs/cache.c
index 6cac7662fc1a..f22acf3e51ff 100644
--- a/fs/f2fs/cache.c
+++ b/fs/f2fs/cache.c
@@ -32,6 +32,12 @@ void f2fs_cache_wait_writeback_cond(struct f2fs_cached_block *entry,
 
 	/* submit cached bio */
 	f2fs_submit_merged_write_cache(entry->cache->sbi, entry, 0, type);
+	/*
+	 * GC writes meta cache entries w/ DATA bio in move_data_block(),
+	 * submit it as well, or we may wait for a bio cached by GC forever.
+	 */
+	if (type == META)
+		f2fs_submit_merged_write_cache(entry->cache->sbi, entry, 0, DATA);
 
 	wait_on_bit_io(&entry->state, F2FS_BLOCK_WRITEBACK,
 					TASK_UNINTERRUPTIBLE);
-- 
2.49.0

