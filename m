Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359358;
	b=S4yOsalDsLEYlVs0cAzGmpyPqx2C8OAJUa2nO+2SeDlisy57LwfWXSUYbBTGNnNGqr0G
	 nMCja6+FG62YbdFLpxgGepl6QzA185ZjptlEdD6FK5cuTdY/DdCt+A/BW9Zfbjtso5Vfq
	 sg7sGG62ODUtu8DwLVjv4eT+mGFdJsljT9WS3vUoSxSscLFrOpRRVzPmMmE0fYHjofvfE
	 jl+I5E8CD9wE7Tjhlb/o/XGLQiQrYfF4jq5dAXy1sqHkjlHOrDAPshTZ7i34Csn3osRbf
	 KJYndJl4Neg+0FKtGvzED95BN1+dWT/ssb6pSCB1FAWfmsIJfE57gtTiTq6Uft6XMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359358;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+B8KT+29+z0sqncktFxsMjOppdzjA2D9Re0fHS4SUqg=;
	b=y4glC3H/bWmgJUCOFcj7XSL+4jYoIkEjw8iSJIaLPYxiK9MClv5tLA0z/q7aWOAj4m+f
	 lOH1pDVPJrjOvD8eC0VuyzdRJKSOH0GHJk9+C0sj5mQA0J9sQ/Vex0TnElhNmA3F4RJrd
	 1KA5unXFCXQpqpDeBY8jamzz7QWVsduXkWnFJgUDpkQQ9ZHdyKbAVZ/ks6WZijmXm6Lc5
	 nsLmzkcM6OjqkEOf09lBvt+9Itlyx3FC5p+Bc5RP6CDU4gwKDsuE84k/IKKnibpvDcS03
	 kDZ7uWs5Ugevooh61GNvc6K7DyRvP0sQYyXp9Dvy8EF8cHejOuxPjUn+evcOhwRBb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eYt2ZCyt;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3075A606A31A;
	Sun, 27 Dec 2026 08:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3075A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eYt2ZCyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+B
	8KT+29+z0sqncktFxsMjOppdzjA2D9Re0fHS4SUqg=; b=eYt2ZCytJ0z7Kbi3iA
	nzqMUPMhcszb8kvab9c6szQV8GUifcx0dGVHbALeVfdBY0X98Lz7qkZ9i9TZPzC0
	Db0XFqNPRwHW6GDRiPcOK/bGEtXO6h0EhjS30XTUdoihGVwoUpSY5ijJ5AGKSqwy
	fCGwJH3c9btaOof5AiDURFKok=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnLzL4yDBrZPhiRg--.36936S2;
	Sun, 27 Dec 2026 16:14:48 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-doc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: honor norecovery for orphan cleanup
Date: Sun, 27 Dec 2026 08:14:48 +0000
Message-Id: <20261227081448.3016569-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDnLzL4yDBrZPhiRg--.36936S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GrykWw1xKrWfCrWrXFW8JFb_yoWxtryfpF
	n5AFsYqF18JF1UXan7tFn5Xry3tw18Aay7KrZ5C34fX34Yqrn5Xas2y3WrXFZ3tFWIv3W7
	ZF4vya47GFyUAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxTmhUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzxlXZWswyPl5SwAA38

The NORECOVERY option skips roll-forward recovery, but
f2fs_need_recovery() checks for orphan inodes first and f2fs_fill_super()
always cleans them up. On a read-only mount this can temporarily enable
writes, update orphan metadata, and allow the changes to be checkpointed
on unmount.

Honor NORECOVERY before quota recovery checks and skip orphan cleanup when
the option is set. Use the effective remount flags, reject a read-write
NORECOVERY remount before deferred superblock repair can write to disk,
and validate remount options before the read-only shortcut. Clarify the
difference between disable_roll_forward and norecovery in the mount
option documentation.

Fixes: 2d834bf9ac8e ("f2fs: support norecovery mount option")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/super.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 Documentation/filesystems/f2fs.rst |    8 ++-
 fs/f2fs/super.c                    |   97 +++++++++++++++++++-----------------
 2 files changed, 57 insertions(+), 48 deletions(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 55798421f2c45..fb333a342de0b 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -123,9 +123,11 @@ gc_merge		 When background_gc is on, this option can be enabled to
 			 GC operation when GC is triggered from a process with limited
 			 I/O and CPU resources.
 nogc_merge		 Disable GC merge feature.
-disable_roll_forward	 Disable the roll-forward recovery routine
-norecovery		 Disable the roll-forward recovery routine, mounted read-
-			 only (i.e., -o ro,disable_roll_forward)
+disable_roll_forward	 Disable roll-forward recovery. Orphan inode cleanup
+			 is still performed and may update filesystem metadata.
+norecovery		 Disable roll-forward and orphan inode recovery. Must be
+			 mounted read-only; pending recovery data is left on disk.
+			 A norecovery mount cannot be remounted read-write.
 discard/nodiscard	 Enable/disable real-time discard in f2fs, if discard is
 			 enabled, f2fs will issue discard/TRIM commands when a
 			 segment is cleaned.
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 1071059f2cc22..344c86153e2b0 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1506,9 +1506,12 @@ static int f2fs_check_opt_consistency(struct fs_context *fc,
 {
 	struct f2fs_fs_context *ctx = fc->fs_private;
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
+	unsigned int sb_flags = (sb->s_flags & ~fc->sb_flags_mask) |
+				 (fc->sb_flags & fc->sb_flags_mask);
 	int err;
 
-	if (ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) && !f2fs_readonly(sb))
+	if ((ctx_test_opt(ctx, F2FS_MOUNT_NORECOVERY) ||
+	     test_opt(sbi, NORECOVERY)) && !(sb_flags & SB_RDONLY))
 		return -EINVAL;
 
 	if (f2fs_hw_should_discard(sbi) &&
@@ -2839,7 +2842,8 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 	struct f2fs_sb_info *sbi = F2FS_SB(sb);
 	struct f2fs_mount_info org_mount_opt;
 	unsigned long old_sb_flags;
-	unsigned int flags = fc->sb_flags;
+	unsigned int flags = (sb->s_flags & ~fc->sb_flags_mask) |
+			      (fc->sb_flags & fc->sb_flags_mask);
 	int err;
 	bool need_restart_gc = false, need_stop_gc = false;
 	bool need_restart_wb = false, need_stop_wb = false;
@@ -2886,6 +2890,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 	}
 #endif
 
+	default_options(sbi, true);
+
+	err = f2fs_check_opt_consistency(fc, sb);
+	if (err)
+		goto restore_opts;
+
 	/* recover superblocks we couldn't write due to previous RO mount */
 	if (!(flags & SB_RDONLY) && is_sbi_flag_set(sbi, SBI_NEED_SB_WRITE)) {
 		err = f2fs_commit_super(sbi, false);
@@ -2895,50 +2905,12 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 			clear_sbi_flag(sbi, SBI_NEED_SB_WRITE);
 	}
 
-	default_options(sbi, true);
-
-	err = f2fs_check_opt_consistency(fc, sb);
-	if (err)
-		goto restore_opts;
-
 	f2fs_apply_options(fc, sb);
 
 	err = f2fs_sanity_check_options(sbi, true);
 	if (err)
 		goto restore_opts;
 
-	/* flush outstanding errors before changing fs state */
-	flush_work(&sbi->s_error_work);
-
-	/*
-	 * Previous and new state of filesystem is RO,
-	 * so skip checking GC and FLUSH_MERGE conditions.
-	 */
-	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
-		goto skip;
-
-	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
-		err = -EROFS;
-		goto restore_opts;
-	}
-
-#ifdef CONFIG_QUOTA
-	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
-		err = dquot_suspend(sb, -1);
-		if (err < 0)
-			goto restore_opts;
-	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
-		/* dquot_resume needs RW */
-		sb->s_flags &= ~SB_RDONLY;
-		if (sb_any_quota_suspended(sb)) {
-			dquot_resume(sb, -1);
-		} else if (f2fs_sb_has_quota_ino(sbi)) {
-			err = f2fs_enable_quotas(sb);
-			if (err)
-				goto restore_opts;
-		}
-	}
-#endif
 	/* disallow enable atgc dynamically */
 	if (no_atgc == !!test_opt(sbi, ATGC)) {
 		err = -EINVAL;
@@ -2983,6 +2955,38 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 		goto restore_opts;
 	}
 
+	/* flush outstanding errors before changing fs state */
+	flush_work(&sbi->s_error_work);
+
+	/*
+	 * Previous and new state of filesystem is RO,
+	 * so skip checking GC and FLUSH_MERGE conditions.
+	 */
+	if (f2fs_readonly(sb) && (flags & SB_RDONLY))
+		goto skip;
+
+	if (f2fs_dev_is_readonly(sbi) && !(flags & SB_RDONLY)) {
+		err = -EROFS;
+		goto restore_opts;
+	}
+
+#ifdef CONFIG_QUOTA
+	if (!f2fs_readonly(sb) && (flags & SB_RDONLY)) {
+		err = dquot_suspend(sb, -1);
+		if (err < 0)
+			goto restore_opts;
+	} else if (f2fs_readonly(sb) && !(flags & SB_RDONLY)) {
+		/* dquot_resume needs RW */
+		sb->s_flags &= ~SB_RDONLY;
+		if (sb_any_quota_suspended(sb)) {
+			dquot_resume(sb, -1);
+		} else if (f2fs_sb_has_quota_ino(sbi)) {
+			err = f2fs_enable_quotas(sb);
+			if (err)
+				goto restore_opts;
+		}
+	}
+#endif
 	/*
 	 * We stop the GC thread if FS is mounted as RO
 	 * or if background_gc = off is passed in mount
@@ -3173,14 +3177,14 @@ static void f2fs_shutdown(struct super_block *sb)
 #ifdef CONFIG_QUOTA
 static bool f2fs_need_recovery(struct f2fs_sb_info *sbi)
 {
+	if (test_opt(sbi, NORECOVERY))
+		return false;
 	/* need to recovery orphan */
 	if (is_set_ckpt_flags(sbi, CP_ORPHAN_PRESENT_FLAG))
 		return true;
 	/* need to recovery data */
 	if (test_opt(sbi, DISABLE_ROLL_FORWARD))
 		return false;
-	if (test_opt(sbi, NORECOVERY))
-		return false;
 	return !is_set_ckpt_flags(sbi, CP_UMOUNT_FLAG);
 }
 
@@ -5502,9 +5506,12 @@ static int f2fs_fill_super(struct super_block *sb, struct fs_context *fc)
 	quota_enabled = f2fs_recover_quota_begin(sbi);
 #endif
 	/* if there are any orphan inodes, free them */
-	err = f2fs_recover_orphan_inodes(sbi);
-	if (err)
-		goto free_meta;
+	err = 0;
+	if (!test_opt(sbi, NORECOVERY)) {
+		err = f2fs_recover_orphan_inodes(sbi);
+		if (err)
+			goto free_meta;
+	}
 
 	if (unlikely(is_set_ckpt_flags(sbi, CP_DISABLED_FLAG))) {
 		skip_recovery = true;

