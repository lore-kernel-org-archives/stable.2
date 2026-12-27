Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359313;
	b=Jpgxk51oZZVJ5wMwpPWmIbUa4waGTItrz8r92u4mPvAfj+QYnZ70kQAZrJZxNsOgFOdi
	 ovF595oM+qwg+hMasQS/32KSf9UMs8ZmHdoqavqKt6MyRUdEVYZaqBArlCgXqjhBijG4Y
	 kwKdcEE+hQ9WENwLXEhGE2reL+Y7kGvIurDd01GRlFY/oPdplatvWJ/+Hy+HCAEWE1bo7
	 4pMQtlXAssYQRh1WLqCmz2Xr/Q6y8N/RzpWG8bvXUx1JJlBDGamum++3vAdwkXBUI68pO
	 xR86yTBY4p4cqTaHH8S+nWjG1/NMWmXYlkhIXeyZYVAP8Z7ws1lIyLjeKoMKBkGf7HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359313;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=y+hQvZsnnulfH7whjOlqAYUE6R7D5IXNvuobd/S8iS8=;
	b=pi8tgt/LXAyoIb7ZruQ+Zk1l7bRrwXZgFE1kWbpybCxfMefSjk3RIsndryxOdLrH8HrU
	 ggVF/ayOCDCnl8jsIO3DpnLZl5Q30egx0n8T2tLutmamohaGK6bkLcClqtl3n9ZjROO0y
	 ItTeZeZBvEjeubrq+hqDbY5g4iKUO3kSFCABfw9NwAU0rCacxs9wZuPFMPhgzvzhThyX1
	 AuBNGsVQM4GooPfGSS4TrG06b14HIBbDQN/mmf0ljk1htrd/s5x6dRXwBEtV/0oeUPgCE
	 49afHA0etyPwAUqYNRjCDWiB/XTrAwVdWcdGVrrcDCK3qiySF4io/JhEhNu4rOKSH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L+Nyrpge;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4695B606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 08:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4695B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L+Nyrpge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=y+
	hQvZsnnulfH7whjOlqAYUE6R7D5IXNvuobd/S8iS8=; b=L+NyrpgeJ1jaWdwXTJ
	Ehtpam7PiXnmJfbFOsd6Mf1dd3Qlbny0X9017k9V+VuHYo6woccJJgLJ3TojSZjm
	+W7xw5ZPvnxhk5MsLWiMGbe27fiU8co7lvPuuEZfJOtlxYBA/OvCcHGKPhq8kyy+
	reYCPzuwiotm5IUfkFJvBHLz8=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD33xb0yDBr0cE0Sw--.12402S2;
	Sun, 27 Dec 2026 16:14:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: clear dirty file list after failed DATA_FLUSH remount
Date: Sun, 27 Dec 2026 08:14:44 +0000
Message-Id: <20261227081444.3016508-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD33xb0yDBr0cE0Sw--.12402S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr43WFyxtw1rGr4kXFyUGFg_yoW5Zw47pF
	9xuF1rKr4kGa4UWrnaqa15Zr9akFyUua1UKrZ3X3Z7tw4jvr1SgF95ta4UZr98GFWkXr1a
	qF4vk34xXFyUCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYZXrUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RVWZGswyPVhNwAA3m


A failed remount can temporarily enable DATA_FLUSH before validating the
new options. A concurrent write can then add a regular file to
inode_list[FILE_INODE]. If the remount fails, restore_opts restores the old
options, and f2fs_remove_dirty_inode() skips FILE_INODE removal when
DATA_FLUSH is disabled. The inode can later be evicted with dirty_list
still linked, leaving a stale list entry.

Clear the regular-file inode list when remount rollback restores a state
with DATA_FLUSH disabled. Remove the entries and clear FI_DIRTY_FILE while
holding inode_lock[FILE_INODE], the same lock used by dirty-inode addition
and eviction. Once the old options are restored, a concurrent dirty-folio
update sees DATA_FLUSH disabled under that lock and cannot add another
entry. Keep the normal no-DATA_FLUSH removal fast path, avoiding a shared
list-lock acquisition for each dirty folio.

Fixes: 10aa97c379cd ("f2fs: manipulate dirty file inodes when DATA_FLUSH is set")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/checkpoint.o and fs/f2fs/super.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/f2fs/checkpoint.c | 13 +++++++++++++
 fs/f2fs/f2fs.h       |  1 +
 fs/f2fs/super.c      |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 5c5b45d3c67bd..44375dbd5b08b 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -1340,6 +1340,19 @@ void f2fs_update_dirty_folio(struct inode *inode, struct folio *folio)
 	folio_set_f2fs_reference(folio);
 }
 
+void f2fs_clear_dirty_file_inodes(struct f2fs_sb_info *sbi)
+{
+	struct f2fs_inode_info *fi, *next;
+
+	spin_lock(&sbi->inode_lock[FILE_INODE]);
+	list_for_each_entry_safe(fi, next, &sbi->inode_list[FILE_INODE], dirty_list) {
+		list_del_init(&fi->dirty_list);
+		clear_inode_flag(&fi->vfs_inode, FI_DIRTY_FILE);
+		stat_dec_dirty_inode(sbi, FILE_INODE);
+	}
+	spin_unlock(&sbi->inode_lock[FILE_INODE]);
+}
+
 void f2fs_remove_dirty_inode(struct inode *inode)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 6941891d7cae4..be486c1cd2272 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4319,6 +4319,7 @@ void f2fs_remove_orphan_inode(struct f2fs_sb_info *sbi, nid_t ino);
 int f2fs_recover_orphan_inodes(struct f2fs_sb_info *sbi);
 int f2fs_get_valid_checkpoint(struct f2fs_sb_info *sbi);
 void f2fs_update_dirty_folio(struct inode *inode, struct folio *folio);
+void f2fs_clear_dirty_file_inodes(struct f2fs_sb_info *sbi);
 void f2fs_remove_dirty_inode(struct inode *inode);
 int f2fs_sync_dirty_inodes(struct f2fs_sb_info *sbi, enum inode_type type,
 								bool from_cp);
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc22..dc442205de1c8 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3157,6 +3157,8 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 #endif
 	sbi->mount_opt = org_mount_opt;
 	sb->s_flags = old_sb_flags;
+	if (!test_opt(sbi, DATA_FLUSH))
+		f2fs_clear_dirty_file_inodes(sbi);
 
 #ifdef CONFIG_QUOTA
 restore_holder:
-- 
2.47.1

