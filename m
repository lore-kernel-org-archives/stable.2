Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511503;
	b=ICifrzWtVPuh9YIu/Yn0z1ZV9VARl0inliVHpHb53rQ7RJTYug8xUVlhqMw8ija9sZNO
	 WKYEJuq6UVhvjaso69Ip+3S/sE9eUZKrr2GocI+WMb1MDNvMZJ8hG/IgBYIezGcSKWyFs
	 NK+pJ48Z3Zvk2gr7Y4dFctqQpey+vWrH1rnzNQ1xrNc3T4FLLvumVLWib7vqeomFfRRMh
	 P2JkY6WsiuHO1HwksxnPkXYPtspq6m05+VCZFteQOkBkbNgiGtfd6ei9WRvlv/XQ18K1M
	 e1qwT9vT44ctk9htt7aO2z21O8aF2pLJh1d9QZMug82OaA4QrZxf5th6gh+uGucwpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511503;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dg5uZo07pN5UKGoXErqis66hkquHsj2qDx1OPdwMZFA=;
	b=zgXLSev+qQqD7Nw2aEnhw19xMnu5MlcxXL4ip8AXfzRmw4XPM9nCGEE6L7Xf0QGp6YuR
	 D1AX/agJbTj6FBDRz7rFwLCaZLU8f5Gxu7ax3Zqah7myVfja/v4iIonduNV8fCuPwp4Cv
	 BHeK/IttcggEitsRXzBV2poqPECnkKtByyKeo/nKToRb+6VoP7JhDfxxqoeCyefP8tgqa
	 uH4ItBQFE5uQEuN6qjAfGG5M0cXeVE3fx5Vluwc61L6QXKJuI9Ihxh0Tow4Y0ByqfbSQl
	 f5RHqaMGGs5h7hBdjl0Cvg5yzOjhklY3VC/LvD39Sl6213iWVOugQ53xQEw2ui2aGzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBx9ur1j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7116606A69B;
	Tue, 29 Dec 2026 02:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBx9ur1j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586B01F000DC;
	Tue, 29 Dec 2026 02:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511503;
	bh=dg5uZo07pN5UKGoXErqis66hkquHsj2qDx1OPdwMZFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBx9ur1j3n4UqzyeohOtjZEmEChQvFkuTXDZiYXwZ6bvFdM0Ivv2oyBnlevfhUjIZ
	 y6w3b43Uq2wBwCgvp71lUkk5RpxMos7eN2Y5tiQvWyJ8ie5g3MfjBqKLoXwAoVnhcN
	 wtmPFZ6Jnp0XfUZK7PRblY/gd90pd/77BBzFahUNIO49RXhuU8lMQI7MfPYgY6J2Pj
	 5EI+sbytPJabqr9ZL/ZUstBAUoI6z4uAvTL7Hh1KPnqgLc2ggjpd/5w296+tVhkiSu
	 Cv97FfUtiKvZnd2BNjj8GePkJfIhu9OmsvR3koZFEGOMEN0gUYAM/X7/ZshKIFS6Di
	 igslUCb90YgLw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 5/6] f2fs: fix to avoid dropping dirty node cache on footer check failure
Date: Tue, 29 Dec 2026 02:31:36 +0000
Message-ID: <20261229023131.2696015-11-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229023131.2696015-7-chao@kernel.org>
References: <20261229023131.2696015-7-chao@kernel.org>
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

An entry under writeback has a similar issue: it's clean, but if its
uptodate flag is cleared, next lookup will read it again, then
f2fs_bio_add_cache() resets entry->next_entry, which still links the entries
of the inflight write bio, so that writeback of the rest entries will never
be finished.

Fix this by:
- Skipping FAULT_INCONSISTENT_FOOTER injection on node caches which are dirty
  or under writeback in f2fs_sanity_check_node_footer().
- Only clearing uptodate on entries which are neither dirty nor under
  writeback at out_err in __get_node_cache(), instead of dropping a dirty
  node cache entry.

Reported-by: syzbot+8a7eea50810efde15b0a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8a7eea50810efde15b0a
Fixes: 1788971e0bfa ("f2fs: introduce FAULT_INCONSISTENT_FOOTER")
Fixes: 5b86eab84ac8 ("f2fs: fix to clear dirty flag on folio in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- handle node cache under writeback as well, add one more Fixes tag.

 fs/f2fs/node.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/node.c b/fs/f2fs/node.c
index 49cb52b87b1a..b00b5d6153ca 100644
--- a/fs/f2fs/node.c
+++ b/fs/f2fs/node.c
@@ -1581,7 +1581,9 @@ int f2fs_sanity_check_node_footer(struct f2fs_sb_info *sbi,
 	default:
 		break;
 	}
-	if (time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
+	if (!f2fs_cache_test_dirty(entry) &&
+	    !f2fs_cache_test_writeback(entry) &&
+	    time_to_inject(sbi, FAULT_INCONSISTENT_FOOTER))
 		goto out_err;
 	return 0;
 out_err:
@@ -1643,7 +1645,9 @@ static struct f2fs_cached_block *__get_node_cache(struct f2fs_sb_info *sbi, pgof
 	if (!err)
 		return entry;
 out_err:
-	f2fs_drop_cache_dirty(entry);
+	/* the entry can not be reread until it is persisted */
+	if (!f2fs_cache_test_dirty(entry) && !f2fs_cache_test_writeback(entry))
+		f2fs_cache_clear_uptodate(entry);
 out_put_err:
 	/* ENOENT comes from read_node_folio which is not an error. */
 	if (err != -ENOENT)
-- 
2.49.0

