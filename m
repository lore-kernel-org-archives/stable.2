Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022520;
	b=dZOhsc+DRedRNFSVcuPawJ5zV1tBRPXPSr6LTTuIyLQB+RtmiyNkfxRsyoQrehLq2eDF
	 0QthW6pn0baVcdH8Pye1kONG9nFFO4BebYCntyZrvshsbWFBmOdeRTgprtLAKP2ZkElBI
	 eUIdlhbmIutvySCcdnKpEEuQrrwJL0kQ1jnsyCYl5GfKObWKmy83IaGgto7PLUgYA4Ug4
	 mYXK5yhGRUWHm/d5WKPRHmi6wlwRv0ZGu7zBkOoF0zUti9Dv1yDOP31l1j/YOzeoRYLKk
	 t6KxXzz/TXRc+cZPLUI0Eyxp/kjjAE44bT7wmvCL2yJYA7TSypX5rx8Z/ynLSZyr4tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l7i7/mz+/7hMv8rfuCYCofEjLWmtKQsVt/Yd77l88zU=;
	b=Lr1pbl6bpQFFpwGzF9aSQmGUCfNwsAUQNYtRmxF9dNGwSOkrLUfkIEAVJvTNnISyFRQW
	 Fk6zpG1UKMtl4hU8KZkYr/uO/3Yz3lw/kv951Nj6lXt1ZOFyPDuoTPvCNT8PhRcidBqyb
	 KzFSwW3+dbMaOjjXiTOYI3VFIn/cXtRb6qhlWQUhZ1NyupFMhjA6bwfwfw+OH5qkck8fM
	 e0Yzl6oSEiBJsLaFMNSj5S8A/y08ifFbCdYo9uP1KjzT2ysPQNi/FRF2SFlMp6eTPhO7p
	 45n42IBF3BXl1nF+p8YA1L0KnLLe+2tJlBwZiiq0v/ATooYBHSwxEdCjWj+AjisdvNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS1d8aVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCA2606A6A1;
	Wed, 23 Dec 2026 10:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PS1d8aVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E270B1F000DB;
	Wed, 23 Dec 2026 10:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022520;
	bh=l7i7/mz+/7hMv8rfuCYCofEjLWmtKQsVt/Yd77l88zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PS1d8aVVXNSSkC5Go/BwAtgGDtgCygCX74nZwwj8HVwaPM2aJIyWWxoZlRSNBP+N9
	 BbNZM9wPbnPCTukvmRNA33jtgv+ML8l4zEHQcfHLkewNAAIMUyudVwL+d0Y7QWyeNI
	 u11fXSz0btETDsWuZykpFGuqIcrrcCxjHwTrBdMmerb1bsmU8pHyuWOO+r9wVERqYk
	 EYT+++YQPAvZVctPJeaMOfJnACYrlwg57Mt7gHy6we2lNxSa192D2IoPcsJy1lMdk7
	 bED9Pe+SfxyqsW6mAGvzy9c+wDL58aSHBVlrPNwINzZMFC/UDtznMNNlNKRbkEK6C1
	 rdXK0Auf8QjPg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH 5/6] f2fs: fix to avoid dropping dirty node cache on footer check failure
Date: Wed, 23 Dec 2026 18:41:40 +0800
Message-ID: <20261223104141.1472321-5-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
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

syzbot reported hung tasks in f2fs_issue_checkpoint():

  INFO: task f2fs_writeback-:1649 blocked for more than 60 seconds.
  Call Trace:
   <TASK>
   rwsem_down_write_slowpath+0x509/0x1820
   down_write+0x1ab/0x1e0
   f2fs_down_write_trace+0xaf/0x320
   f2fs_issue_checkpoint+0x393/0x5b0
   f2fs_balance_fs_bg+0x4c8/0xe10
   f2fs_write_node_caches+0xd1/0x360
   f2fs_cache_writeback_kthread+0x4c4/0x910
   </TASK>

This happens as follows:

Thread A (repro)                       Thread B (f2fs_writeback)
- open("./file1", O_CREAT)
 - f2fs_create
  - f2fs_new_inode_cache               (nid=10, dirty, uptodate, NEW_ADDR)
  - f2fs_mark_inode_dirty_sync         (set FI_DIRTY_INODE, in DIRTY_META)
- ioctl(".", FS_IOC_SETFLAGS)          (set FS_DIRSYNC_FL on parent dir)
- ftruncate(fd)
 - f2fs_setattr
  - __get_node_cache(nid=10)
   - read_node_cache                   (LOCKED_CACHE -> goto entry_hit)
   - f2fs_sanity_check_node_footer
    : injects FAULT_INCONSISTENT_FOOTER on dirty in-memory node cache
    : returns -EFSCORRUPTED -> goto out_err
   - f2fs_drop_cache_dirty             (clear uptodate & dirty on nid=10)
   : cp_error is NOT set; nid=10 still has NEW_ADDR and FI_DIRTY_INODE
- unlink("./file1")
 - f2fs_unlink
  - f2fs_sync_fs                       (IS_DIRSYNC(dir))
   - f2fs_issue_checkpoint             (lock gc_lock, cp_global_sem)
    - f2fs_write_checkpoint
     - block_operations
      : F2FS_DIRTY_IMETA > 0
      - f2fs_sync_inode_meta
       - f2fs_update_inode_cache
        - read_node_cache              (!uptodate, NEW_ADDR -> -ENOENT)
        : returns without clearing FI_DIRTY_INODE
      : loops forever on goto retry_flush_quotas while holding gc_lock
                                       - f2fs_cache_writeback_kthread
                                        - f2fs_write_node_caches
                                         - f2fs_balance_fs_bg
                                          - f2fs_issue_checkpoint
                                           (wait for gc_lock, hung!)

The same drop can also occur without fault injection if a corrupted image
cross-references a dirty node nid with a mismatched node_type on cache
hit, causing out_err to drop the innocent dirty node cache.

Fix this by:
- Skipping FAULT_INCONSISTENT_FOOTER injection on dirty node caches in
  f2fs_sanity_check_node_footer().
- Only clearing uptodate on clean entries at out_err in
  __get_node_cache(), instead of dropping a dirty node cache entry.

Reported-by: syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a7eea50810efde15b0a
Fixes: 1788971e0bfa ("f2fs: introduce FAULT_INCONSISTENT_FOOTER")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/node.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 49cb52b87b1a..79afc0f07101 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1581,7 +1581,8 @@ int f2fs_sanity_check_node_footer(struct f2fs_sb_info *sbi,
 	default:
 		break;
 	}
-	if (time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
+	if (!f2fs_cache_test_dirty(entry) &&
+	    time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
 		goto out_err;
 	return 0;
 out_err:
@@ -1643,7 +1644,8 @@ static struct f2fs_cached_block *__get_node_cache(struct f2fs_sb_info *sbi, pgof
 	if (!err)
 		return entry;
 out_err:
-	f2fs_drop_cache_dirty(entry);
+	if (!f2fs_cache_test_dirty(entry))
+		f2fs_cache_clear_uptodate(entry);
 out_put_err:
 	/* ENOENT comes from read_node_folio which is not an error. */
 	if (err != -ENOENT)
-- 
2.49.0

