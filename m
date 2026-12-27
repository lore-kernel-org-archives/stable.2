Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359314;
	b=nB7NzFDDoekW5Kcon2FpkuDu5p+bPN9j0yCgzv3ii9DsvnLmKtuGI1U45aHwHzeWAu3n
	 HttJgV/Dfgt5M8BbGgtaLIc8hyFPR7pH+KEsUmE4ZQoSqcM+pmPTNZ1c/e//j1m1dLsfy
	 Z1T4hGfiVFTfP+nxyRjmFFo497TjGircHO5FNYvd6EDU7p5t5Up7rMzlFWK7Mig54/BGL
	 Xq+M3C3Mw/buv1R5NIspWnkyxim0BK37OSRGNRwHPcxHdvxnKAAbubnd6C5sIRhHk2flf
	 FA3AfTUbzRgdQMbDwREBEbmrDFPrGZ7yWiIwUmeJz21nHAye6IMGfsYTpA0I1SvvTVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=j13APwLPdceuaI7q2bgFVDoEjhgBQ3O0ocNT8pLui+E=;
	b=LTi4Y/hdMavgmdrlFgdTfW6jPjsDrgddu64/sojr/uygalLM+VegotFGpg+CV8Kkoy/u
	 T5FGnvqW6c5ARn95x1N1IUlDQ2WntGCJBQ6MCnQlcHYhrNZpCznWVyvPr2gwkscm25P5d
	 v/om6QJ3+I53bfNtFeV17lvOMdUfm+Lmh32ghDrh2B04HblaKBU82090KVNz1ah8oYged
	 Cy2TPtnKpw0ckgLESPbl2aHW4F2RCrscIzCqwqabnIKNQu//QqUZ+559a/eEIMReJCxDa
	 /N2QyzfqnYnKvt9KsRXWd/eXrSXjQgKZoF50oAe7lm9inWQ5na7mf5LFhF6vAFyxmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lzgWmUly;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AA2606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 08:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0AA2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lzgWmUly
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=j1
	3APwLPdceuaI7q2bgFVDoEjhgBQ3O0ocNT8pLui+E=; b=lzgWmUlygvfPFSQcsC
	0I34Sanj1InjOiayIAJM4p4ZLeHBr9OK3bVN5bxgMfdGcXTpeWf0xh3JOKBhs3tb
	xBFeAuqTXg/VyJ5EZ+8uOYo94q4VZHGOITMEc2Q7qsC+uADoVa8OxHm8lT6tGTw9
	/dFJKtLLVbyi/N1/8RVTOPW2I=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAnwJD1yDBrYL6zOA--.29750S2;
	Sun, 27 Dec 2026 16:14:46 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: protect active swapfiles from pin changes
Date: Sun, 27 Dec 2026 08:14:45 +0000
Message-Id: <20261227081445.3016526-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgAnwJD1yDBrYL6zOA--.29750S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WF4kGr43JFy5WF1DJry8uFg_yoWfZrWUpF
	15Jry5Kr4DJFyxWr93tFs8ur1SkFyxGF4UXrZ7C34vy3Z0qw1FgF1Fya4YvFy5JrWkJr1Y
	qw1jk34UCa1jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYuWdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RZWZGswyPZhRwAA3W

F2FS_IOC_SET_PIN_FILE() can currently change FI_PIN_FILE through a
read-only file descriptor and without owning the inode. It also permits
changing the flag on immutable and active swapfile inodes. Garbage
collection can clear FI_PIN_FILE after enough failed migrations, even
though the swap subsystem continues to use the original physical extents.

Require write access and inode ownership for the ioctl, and reject
immutable or active swapfile inodes while holding inode_lock. Mark the
inode as an active swapfile before check_swap_activate() records its
extents, after waiting for any in-flight GC operation to finish. Clear the
transient flag if activation fails and when swap extents are deactivated.

Make GC treat this flag and S_SWAPFILE as protected state. Skip active
swapfile data and remember its sections for the current GC pass, allowing
GC to move on to other victims without unpinning or repeatedly selecting
the swapfile's sections.

Fixes: 1ad71a27124c ("f2fs: add an ioctl to disable GC for specific file")
Fixes: 4969c06a0d83 ("f2fs: support swap file w/ DIO")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o, fs/f2fs/data.o, fs/f2fs/gc.o,
	and fs/f2fs/segment.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/f2fs/data.c    |   11 ++++++++++-
 fs/f2fs/f2fs.h    |    6 ++++++
 fs/f2fs/file.c    |   19 +++++++++++++++++++
 fs/f2fs/gc.c      |   28 +++++++++++++++++++++++++---
 fs/f2fs/segment.c |    5 +++++
 fs/f2fs/segment.h |    1 +
 6 files changed, 66 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 7c5aa95b7da85..2aebe5bb499dd 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4610,6 +4610,7 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 				sector_t *span)
 {
 	struct inode *inode = file_inode(file);
+	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	int ret;
 
@@ -4637,9 +4638,16 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 
 	f2fs_precache_extents(inode);
 
+	/* Let any in-flight GC finish before marking the inode as a swapfile. */
+	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
+	set_inode_flag(inode, FI_SWAPFILE);
+	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+
 	ret = check_swap_activate(sis, file, span);
-	if (ret < 0)
+	if (ret < 0) {
+		clear_inode_flag(inode, FI_SWAPFILE);
 		return ret;
+	}
 
 	stat_inc_swapfile_inode(inode);
 	set_inode_flag(inode, FI_PIN_FILE);
@@ -4653,6 +4661,7 @@ static void f2fs_swap_deactivate(struct file *file)
 
 	stat_dec_swapfile_inode(inode);
 	clear_inode_flag(inode, FI_PIN_FILE);
+	clear_inode_flag(inode, FI_SWAPFILE);
 }
 #else
 static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 6941891d7cae4..897e439fc47dd 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -926,6 +926,7 @@ enum {
 	FI_EXTRA_ATTR,		/* indicate file has extra attribute */
 	FI_PROJ_INHERIT,	/* indicate file inherits projectid */
 	FI_PIN_FILE,		/* indicate file should not be gced */
+	FI_SWAPFILE,		/* protect an inode while swap extents are active */
 	FI_VERITY_IN_PROGRESS,	/* building fs-verity Merkle tree */
 	FI_COMPRESSED_FILE,	/* indicate file's data can be compressed */
 	FI_COMPRESS_CORRUPT,	/* indicate compressed cluster is corrupted */
@@ -3530,6 +3531,11 @@ static inline int is_inode_flag_set(struct inode *inode, int flag)
 	return test_bit(flag, F2FS_I(inode)->flags);
 }
 
+static inline bool f2fs_is_swapfile(struct inode *inode)
+{
+	return IS_SWAPFILE(inode) || is_inode_flag_set(inode, FI_SWAPFILE);
+}
+
 static inline void clear_inode_flag(struct inode *inode, int flag)
 {
 	clear_bit(flag, F2FS_I(inode)->flags);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..0a2119f7df794 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3628,6 +3628,8 @@ int f2fs_pin_file_control(struct inode *inode, bool inc)
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 
+	if (f2fs_is_swapfile(inode))
+		return -EBUSY;
 	if (IS_DEVICE_ALIASING(inode))
 		return -EINVAL;
 
@@ -3648,10 +3650,14 @@ int f2fs_pin_file_control(struct inode *inode, bool inc)
 static int f2fs_ioc_set_pin_file(struct file *filp, unsigned long arg)
 {
 	struct inode *inode = file_inode(filp);
+	const struct mnt_idmap *idmap = file_mnt_idmap(filp);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	__u32 pin;
 	int ret = 0;
 
+	if (!(filp->f_mode & FMODE_WRITE))
+		return -EBADF;
+
 	if (get_user(pin, (__u32 __user *)arg))
 		return -EFAULT;
 
@@ -3670,6 +3676,19 @@ static int f2fs_ioc_set_pin_file(struct file *filp, unsigned long arg)
 
 	inode_lock(inode);
 
+	if (!inode_owner_or_capable(idmap, inode)) {
+		ret = -EACCES;
+		goto out;
+	}
+	if (f2fs_is_swapfile(inode)) {
+		ret = -EBUSY;
+		goto out;
+	}
+	if (IS_IMMUTABLE(inode)) {
+		ret = -EPERM;
+		goto out;
+	}
+
 	if (f2fs_is_atomic_file(inode)) {
 		ret = -EINVAL;
 		goto out;
diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 5b948c92f9813..75f591e7b4f55 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -731,9 +731,17 @@ static bool f2fs_pinned_section_exists(struct dirty_seglist_info *dirty_i)
 static bool f2fs_section_is_pinned(struct dirty_seglist_info *dirty_i,
 						unsigned int secno)
 {
-	return dirty_i->enable_pin_section &&
-		f2fs_pinned_section_exists(dirty_i) &&
-		test_bit(secno, dirty_i->pinned_secmap);
+	return test_bit(secno, dirty_i->swap_secmap) ||
+		(dirty_i->enable_pin_section &&
+		 f2fs_pinned_section_exists(dirty_i) &&
+		 test_bit(secno, dirty_i->pinned_secmap));
+}
+
+static void f2fs_unpin_swap_sections(struct f2fs_sb_info *sbi)
+{
+	unsigned int bitmap_size = f2fs_bitmap_size(MAIN_SECS(sbi));
+
+	memset(DIRTY_I(sbi)->swap_secmap, 0, bitmap_size);
 }
 
 static void f2fs_unpin_all_sections(struct f2fs_sb_info *sbi, bool enable)
@@ -750,6 +758,12 @@ static void f2fs_unpin_all_sections(struct f2fs_sb_info *sbi, bool enable)
 static int f2fs_gc_pinned_control(struct inode *inode, int gc_type,
 							unsigned int segno)
 {
+	if (f2fs_is_swapfile(inode)) {
+		unsigned int secno = GET_SEC_FROM_SEG(F2FS_I_SB(inode), segno);
+
+		set_bit(secno, DIRTY_I(F2FS_I_SB(inode))->swap_secmap);
+		return -EBUSY;
+	}
 	if (!f2fs_is_pinned_file(inode))
 		return 0;
 	if (gc_type != FG_GC)
@@ -1674,6 +1688,10 @@ static int gc_data_segment(struct f2fs_sb_info *sbi, struct f2fs_summary *sum,
 			}
 
 			err = f2fs_gc_pinned_control(inode, gc_type, segno);
+			if (err == -EBUSY) {
+				iput(inode);
+				continue;
+			}
 			if (err == -EAGAIN) {
 				iput(inode);
 				return submitted;
@@ -1981,6 +1999,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 	unsigned int skipped_round = 0, round = 0;
 	unsigned int upper_secs;
 
+	f2fs_unpin_swap_sections(sbi);
 	trace_f2fs_gc_begin(sbi->sb, gc_type, gc_control->no_bg_gc,
 				gc_control->nr_free_secs,
 				get_nr_caches(sbi, F2FS_DIRTY_NODES),
@@ -2107,6 +2126,7 @@ int f2fs_gc(struct f2fs_sb_info *sbi, struct f2fs_gc_control *gc_control)
 
 	if (gc_type == FG_GC)
 		f2fs_unpin_all_sections(sbi, true);
+	f2fs_unpin_swap_sections(sbi);
 
 	trace_f2fs_gc_end(sbi->sb, ret, total_freed, total_sec_freed,
 				get_nr_caches(sbi, F2FS_DIRTY_NODES),
@@ -2200,8 +2220,10 @@ int f2fs_gc_range(struct f2fs_sb_info *sbi,
 		if (is_cursec(sbi, GET_SEC_FROM_SEG(sbi, segno)))
 			goto next;
 
+		f2fs_unpin_swap_sections(sbi);
 		do_garbage_collect(sbi, segno, &gc_list, FG_GC, true, false);
 		put_gc_inode(&gc_list);
+		f2fs_unpin_swap_sections(sbi);
 
 		/* reset all pinned status during fggc */
 		f2fs_unpin_all_sections(sbi, true);
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 43f4007157666..a1ece5c222cb3 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -5391,6 +5391,10 @@ static int init_victim_secmap(struct f2fs_sb_info *sbi)
 	if (!dirty_i->pinned_secmap)
 		return -ENOMEM;
 
+	dirty_i->swap_secmap = f2fs_kvzalloc(sbi, bitmap_size, GFP_KERNEL);
+	if (!dirty_i->swap_secmap)
+		return -ENOMEM;
+
 	dirty_i->pinned_secmap_cnt = 0;
 	dirty_i->enable_pin_section = true;
 	return 0;
@@ -5964,6 +5968,7 @@ static void destroy_victim_secmap(struct f2fs_sb_info *sbi)
 {
 	struct dirty_seglist_info *dirty_i = DIRTY_I(sbi);
 
+	kvfree(dirty_i->swap_secmap);
 	kvfree(dirty_i->pinned_secmap);
 	kvfree(dirty_i->victim_secmap);
 }
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 918bc4452ad09..ebc720fce0cc7 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -276,6 +276,7 @@ struct dirty_seglist_info {
 	int nr_dirty[NR_DIRTY_TYPE];		/* # of dirty segments */
 	unsigned long *victim_secmap;		/* background GC victims */
 	unsigned long *pinned_secmap;		/* pinned victims from foreground GC */
+	unsigned long *swap_secmap;		/* sections with active swapfile data */
 	unsigned int pinned_secmap_cnt;		/* count of victims which has pinned data */
 	bool enable_pin_section;		/* enable pinning section */
 };

